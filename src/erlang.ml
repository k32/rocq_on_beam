open Extraction_plugin
open Pp
open CErrors
open Util
open Names
open Table
open Miniml
open Mlutil
open Common
open Erlang_ast
open Erlang_util

(* Format constructor name for debugging *)
let mlconstr_name = function
  | MLcons (_, _, _) -> "MLcons"
  | MLtuple _ -> "MLtuple"
  | MLuint _ -> "MLuint"
  | MLfloat _ -> "MLfloat"
  | MLletin (_, _, _) -> "MLletin"
  | MLapp (_, _) -> "MLapp"
  | MLcase (_, _, _) -> "MLcase"
  | MLrel _ -> "MLrel"
  | MLglob _ -> "MLglob"
  | MLfix  (_, _, _) -> "MLfix"
  | MLlam (_, _) -> "MLlam"
  | MLexn _ -> "MLexn"
  | MLdummy _ -> "MLdummy"
  | MLaxiom _ -> "MLaxiom"
  | MLmagic _ -> "MLmagic"
  | MLstring _ -> "MLstring"
  | MLparray (_, _) -> "MLparray"

(* A map used to look up the arity of local functions: variables bound
   by a lambda, a let-in or a constructor pattern.  The MiniML is
   untyped, so the arity comes from the ML type where there is one (the
   arguments of the top-level definition, the fields of a constructor),
   and from the syntax otherwise (a lambda, a fixpoint, a global).  A
   variable without an entry is applied as Rocq's extraction wrote the
   application: to all of its arguments. *)
type loc_arity = int EVarMap.t

(* What is known about a function without a recorded arity, which is
   applied as Rocq wrote the application: the number of arguments it is
   applied to, or the fact that the variable is bound to the result of
   such an application. *)
type untyped_app =
  | Applied of int
  | Result

(** Translation of terms to Erlang AST format *)

(* Context used during translation of top-level functions *)
type ctx = {
    table : Table.t;
    (* Local lambda arities *)
    local_arity : loc_arity ref;
    (* Applications of local functions without an arity *)
    untyped_apps : untyped_app EVarMap.t ref;
    (* Function that is being extracted: *)
    this_function : global;
    (* Counter used to add prefix to the new variables.
       It is mutable as to make all variables unique,
       regadless of the AST traversal method.
       This is critical to avoid unintended variable capture in the extracted Erlang,
       because Erlang scoping rules are weird. *)
    var_ctr : int ref;
    (* Variables in the scope, for resolving de Brujin indices. Innermost first *)
    scope : var list;
  }

let panic {this_function = f} what =
  CErrors.user_err Pp.(str "In " ++ GlobRef.print f.glob ++ str ": " ++ what)

let badconstr ctx constr =
  panic ctx (str "Invalid args are passed to constructor " ++ constr ++
               str ". Invalid Extract Inductive.")

(* Resolve a de Brujin index into a variable name *)
let lookup_var ctx idx =
  let idx = idx - 1 in (* de Brujin indices in MiniML are 1-based *)
  match List.nth_opt ctx.scope idx with
  | Some v ->
     v
  | None ->
     panic ctx (str "de Brujin index overflow: " ++ int idx ++
                  str " in scope " ++ prlist_with_sep spc pr_var ctx.scope)

let mlvar_to_name = function
  | Dummy ->
     ""
  | Id i | Tmp i ->
     let str = Id.to_string i in
     if String.for_all Char.Ascii.is_alphanum str then
       str
     else
       ""

(* A reference to an Erlang function from a custom extraction string:
   [m:f/a] for a remote function, [f/a] for a local one (resolved in
   the generated module). *)
type erl_fun_ref =
  | ErlGlobal of string * string * int
  | ErlLocal of string * int

let parse_erl_mfa ctx s =
  (* FIXME: handle atom escaping when splitting by : *)
  let panic () = panic ctx (str s ++ str " is not a valid Erlang f/a or m:f/a") in
  match String.split_last ~sep:"/" s with
  | Some (mf, a) ->
     begin match int_of_string_opt a with
     | Some a ->
        begin match String.split_first ~sep:":" mf with
        | Some (m, f) -> ErlGlobal (m, f, a)
        | None -> ErlLocal (mf, a)
        end
     | None ->
        panic ()
     end
  | None ->
     panic ()

let ctx_fresh_id {var_ctr = ctr} =
  let fresh = !ctr in
  ctr := fresh + 1;
  fresh

let bif_plus = ECallG (Atom "erlang", Atom "+", 2)

let bif_mul = ECallG (Atom "erlang", Atom "*", 2)

let bif_negate = ECallG (Atom "erlang", Atom "-", 1)

(* Add arity of a function bound to a local variable to the local context *)
let push_loc_arity ctx var arity =
  let l = ctx.local_arity in
  match EVarMap.find_opt var !l, arity with
  | Some a, b when a != b ->
     panic ctx @@ str "Mismatched arity of local variable " ++ pr_var var ++ pr_comma () ++
                    int a ++ str " != " ++ int b
  | _, _ ->
     l := EVarMap.add var arity !l

let maybe_push_loc_arity ctx bound_to arity =
  match bound_to with
  | Some v -> push_loc_arity ctx v arity
  | None -> ()

let push_untyped_var ctx var kind =
  ctx.untyped_apps := EVarMap.add var kind !(ctx.untyped_apps)

(* Iterate over nested lambdas, adding variables into the context.
   Return the updated context, list of variables in the Erlang AST format (outermost first)
   and the body of the innermost lambda *)
let push_lams ctx ast =
  let rec go ctx vars = function
    | MLlam (id, ast) ->
       let fresh = ctx_fresh_id ctx in
       let evar = Var (mlvar_to_name id, fresh) in
       let ctx = {ctx with scope = evar :: ctx.scope} in
       go ctx (evar :: vars) ast
    | ast ->
       vars, ctx, ast in
  let vars, ctx, ast = go ctx [] ast in
  ctx, List.rev vars, ast

(* Add a new variable into the context *)
let push_var id ctx =
  let fresh = ctx_fresh_id ctx in
  let evar = Var (mlvar_to_name id, fresh) in
  evar, {ctx with scope = evar :: ctx.scope}

(* Make a temporary variable without adding it to the context -
   regular code cannot and should not reference it *)
let tmp_var ctx name =
  let fresh = ctx_fresh_id ctx in
  Var (name, fresh)

(* Can the term be called directly? *)
let is_regular_callee = function
  | MLglob _ | MLrel _ | MLlam (_, _) | MLfix (_, _, _) | MLmagic _ ->
     (* TODO: MLlam and MLfix can be eliminated from here *)
     true
  | _ ->
     false

let rec push_vars ctx vars =
  let rec go ctx acc = function
    | [] ->
       (acc, ctx)
    | v :: l ->
       let ev, ctx = push_var v ctx in
       go ctx (ev :: acc) l in
  let evars, ctx = go ctx [] vars in
  List.rev evars, ctx

let push_n_vars name n ctx =
  let name = Id (Id.of_string name) in
  let rec ids n = if n > 0 then name :: ids (n - 1)
                  else [] in
  push_vars ctx (ids n)

let label_of_global (r : global) : Id.t =
  match r.glob with
  | GlobRef.ConstructRef ((mind, idx), i) -> (
      let mib = Environ.lookup_mind mind (Global.env ()) in
      try
        let ind = mib.Declarations.mind_packets.(idx) in
        ind.Declarations.mind_consnames.(i - 1)
      with _ -> Table.label_of_r r)
  | _ ->
     Table.label_of_r r

let global_name (r : global) =
  let s = Id.to_string (label_of_global r) in
  match InfvInst.encode r.inst with
  | None -> s
  | Some code -> s ^ "_" ^ code

(* Format type for debugging *)
let rec pp_type = function
  | Tarr (a, b) -> surround (pp_type a ++ str " -> " ++ pp_type b)
  | Tglob (gl, l) -> str (global_name gl) ++ surround (prlist_with_sep pr_comma pp_type l)
  | Tvar i -> str "_" ++ int i
  | Tvar' i -> str "_@" ++ int i
  | Tmeta _ -> str "`Tmeta"
  | Tdummy _ -> str "`Tdummy"
  | Tunknown -> str "`Tunknown"
  | Taxiom -> str "`Taxiom"

let mind_of_global {table = table} r =
  match r.glob with
  | GlobRef.IndRef (kn, _) | GlobRef.ConstructRef ((kn, _), _) ->
     begin match Global.lookup_mind kn with
     | exception _ ->
        None
     | mib ->
        lookup_ind table kn r.inst mib
     end
  | _ ->
     None

let tglob_expand table = function
  | {glob = ConstRef cr; inst} ->
     lookup_typedef table cr inst @@ Environ.lookup_constant cr (Global.env ())
  | {glob = IndRef (kn, _); inst} ->
     begin match Global.lookup_mind kn with
     | exception _ ->
        None
     | mib ->
        begin match lookup_ind table kn inst mib with
        | Some ind when ind.ind_kind = Singleton ->
           Some (List.hd ind.ind_packets.(0).ip_types.(0))
        | _ ->
           None
        end
     end
  | _ ->
     None

(* [type_arity] computes the arity of an ML type: the number of leading
   arrows.  A logical argument ([Tdummy]) is a real argument in the
   MiniML: it is bound by the callee and passed as [MLdummy] by the
   caller, so it is counted like any other one. *)
let type_arity (table : Table.t) tp =
  let rec n = function
    | Tmeta {contents = Some t} ->
       n t
    | Tarr (_, t) ->
       1 + n t
    | _ ->
       0 in
  n (type_expand (tglob_expand table) tp)

(* Types of the arguments of the constructor [r] of the inductive type
   [typ] that the MiniML binds: the parameters substituted, the implicit
   and the logical arguments removed. *)
let constructor_field_types ctx typ ind r =
  let typs = match typ with Tglob (_, l) -> l | _ -> [] in
  match r.glob with
  | GlobRef.ConstructRef ((_, i), j) ->
     let implicits = implicits_of_global r in
     let generic = ind.ind_packets.(i).ip_types.(j - 1) in
     let filter i t = match type_to_sign (tglob_expand ctx.table) t with
       | Keep ->
          (* Filter out implicit arguments of the constructor: *)
          not @@ Int.Set.mem (i + 1) implicits
       | Kill _ ->
          (* Logical argument - dropped by the Miniml *)
          false in
     let generic = List.filteri filter generic in
     Some (List.map (Mlutil.type_subst_list typs) generic)
  | _ ->
     None

let branch_var_types ctx tp ind pat =
  match pat with
  | Pusual r | Pcons (r, _) -> constructor_field_types ctx tp ind r
  | Prel 1 -> Some [ tp ]
  | Pwild -> Some []
  | Ptuple _ | Prel _ -> None

(* Calculate arities of variables bound by a case branch and add them
   to the context. *)
let push_constr_arities ctx tp ind evars pat =
  match branch_var_types ctx tp ind pat with
  | Some tps ->
     let rec go tt vv =
       match tt, vv with
       | [], [] ->
          ()
       | t :: tt, v :: vv ->
          push_loc_arity ctx v @@ type_arity ctx.table t;
          go tt vv
       | _, _ ->
          panic ctx (str "Variable-type mismatch: " ++
                       prlist_with_sep pr_comma pr_var evars ++
                       str ";" ++ spc () ++ prlist_with_sep pr_comma pp_type tps)
     in go tps evars
  | None ->
     ()

let force_export qualid =
  match Smartlocate.global_with_alias qualid with
  | ConstRef const ->
     ForceExport.add (Constant.canonical const)
  | _ ->
     CErrors.user_err (str "Only constants can be force-exported")

(** We treat #[local] definitions as non-exported. *)
let is_exported {glob = gl} =
  match gl with
  | GlobRef.ConstRef c ->
     if Declare.is_local_constant c then
       ForceExport.mem @@ Constant.canonical c
     else
       true
  | _ ->
     (* Should not happen, but err on the safe side *)
     true

let check_exported gl =
  if is_exported gl then
    ()
  else
    let gl = str (Id.to_string (label_of_global gl)) in
    CErrors.user_err (str "Remote call to a non-exported function " ++ gl ++ fnl () ++
                        str "Fix using 'Erlang Export " ++ gl ++ str "'")

(** Derive arity of a term according to its structure *)
let term_arity ast =
  let rec go acc = function
    | MLlam (_, ast) -> go (acc + 1) ast
    | _ -> acc in
  go 0 ast

(* The arity of a global is the number of leading arrows of its ML type:
   Rocq's extraction passes exactly that many arguments at a saturated
   call, logical ones included.  The body may have fewer lambdas (an
   eta-contracted body, [MLexn] for a custom fixpoint); [decl_to_erlang]
   re-expands it to that arity.  It can't have more. *)
let push_arity gl ast tp (gctx : gctx) =
  let table = State.get_table gctx.state in
  let arity = type_arity table tp in
  let n = term_arity ast in
  if n > arity then
    CErrors.user_err Pp.(str "In " ++ GlobRef.print gl.glob ++
                         str ": the definition has " ++ int n ++
                         str " arguments but its type has " ++ int arity ++
                         str " arrows: " ++ surround (pp_type tp));
  Arity.push (Table.repr_of_r gl) arity;
  gctx

(** Get cached arity of a global definition *)
let gl_arity ctx gl =
  match Arity.lookup (Table.repr_of_r gl) with
  | Some a ->
     a
  | None ->
     panic ctx (str "Reference to an unknown top-level function " ++
                  str (global_name gl))

let loc_arity' ctx var =
  EVarMap.find_opt var !(ctx.local_arity)

(* A function without a recorded arity (a parameter of a nested lambda,
   of a local fixpoint) is applied as Rocq wrote the application.  That
   is sound only if the application is saturated, which the MiniML
   doesn't record.  Two symptoms of a partial application are visible
   though: the function is applied to a different number of arguments
   elsewhere, or a result of such an application is used as a function
   again. *)
let untyped_app ctx var nargs =
  let why =
    str "A function without type information can only be applied to all " ++
    str "its arguments: a partial application of " ++ pr_var var ++
    str " has no Erlang arity" in
  match EVarMap.find_opt var !(ctx.untyped_apps) with
  | None ->
     push_untyped_var ctx var (Applied nargs)
  | Some (Applied n) when n = nargs ->
     ()
  | Some Result ->
     panic ctx (pr_var var ++ str " is the result of applying a function " ++
                str "without type information, and is applied again.  " ++ why)
  | Some (Applied n) ->
     panic ctx (pr_var var ++ str " is applied to " ++ int nargs ++
                str " argument(s) here, and to " ++ int n ++
                str " elsewhere.  " ++ why)

let is_local {this_function = this} gl =
  let m = Table.modpath_of_r gl in
  if ModPath.equal (Table.modpath_of_r this) m then
    None
  else
    Some m

type 'a fold_arith_ret =
  | Alit of Z.t           (* Constructor is a literal integer *)
  | Aplus of Z.t * 'a     (* Constructor is literal integer + AST (call or variable) *)
  | Areg                  (* None of the above *)

let is'0 gl = is_custom gl && find_custom gl = "'0"

let is'1 gl = is_custom gl && find_custom gl = "'+1"

let is'pos gl = is_custom gl && find_custom gl = "'>0"

let is'neg gl = is_custom gl && find_custom gl = "'<0"

let is'xI gl = is_custom gl && find_custom gl = "'xI"
let is'xO gl = is_custom gl && find_custom gl = "'xO"
let is'xH gl = is_custom gl && find_custom gl = "'xH"

let rec tr_nat_constr n = function
  | MLcons (_, gl, []) when is'0 gl ->
     Alit n
  | MLcons (_, gl, [a]) when is'1 gl ->
     tr_nat_constr (Z.succ n) a
  | a ->
     Aplus (n, a)

(* [tr_pos_constr_opt] folds a positive built from constructors only,
   as in [xI (xO xH)]. *)
let rec tr_pos_constr_opt ctx = function
  | MLcons (_, gl, []) when is'xH gl ->
     Some Z.one
  | MLcons (_, gl, [a]) when is'xO gl ->
     Option.map (fun z -> Z.shift_left z 1) (tr_pos_constr_opt ctx a)
  | MLcons (_, gl, [a]) when is'xI gl ->
     Option.map (fun z -> Z.succ (Z.shift_left z 1)) (tr_pos_constr_opt ctx a)
  | _ ->
     None

let tr_pos_constr ctx ast =
  match tr_pos_constr_opt ctx ast with
  | Some z -> z
  | None -> panic ctx (str "Only positive literals are supported")

let constr_type ctx = function
  | MLcons (_, gl, _) as ast when is'0 gl || is'1 gl ->
     tr_nat_constr Z.zero ast
  | MLcons (_, gl, _) as ast when is'xH gl || is'xO gl || is'xI gl ->
     (match tr_pos_constr_opt ctx ast with
      | Some z -> Alit z
      | None -> Areg)
  | MLcons (_, gl, [ast]) when is'pos gl ->
     (match tr_pos_constr_opt ctx ast with
      | Some z -> Alit z
      | None -> Areg)
  | MLcons (_, gl, [ast]) when is'neg gl ->
     (match tr_pos_constr_opt ctx ast with
      | Some z -> Alit (Z.neg z)
      | None -> Areg)
  | _ ->
     Areg

let branch_type ctx evars pat =
  match pat, evars with
  (* nat *)
  | Pusual gl, []         when is'0 gl ->
     Alit Z.zero
  | Pusual gl, _          when is'1 gl ->
     Aplus (Z.one, Prel 1)
  | _, _ ->
     Areg

(* How to extract a constructor tag *)
type constr_tag_t =
  | CTLit of e_literal (* Constructor tag is a literal *)
  | CTErase            (* Constructor tag is erased - term is extracted as a bare tuple *)
  | CTNil              (* [] *)
  | CTCons             (* [ | ] *)

let tr_constr_tag ctx gl =
  if is_custom gl then
    let cust = find_custom gl in
    if cust = "'erase" then
      CTErase
    else if cust = "'nil" then
      CTNil
    else if cust = "'cons" then
      CTCons
    else
      CTLit (EAtom (Atom cust))
  else
    CTLit (EAtom (Atom (Id.to_string (label_of_global gl))))

(* Translate a match pattern.
   [evars] is a list of Erlang variables bound by the original top level branch *)
let rec tr_pattern ctx evars = function
  | Pcons (gl, args) ->
     tr_cons_destr ctx evars gl args
  | Pusual gl ->
     tr_cons_destr ctx evars gl evars
  | Ptuple elems ->
     EPTuple (List.map (tr_pattern ctx evars) elems)
  | Prel idx ->
     EPVar (lookup_var ctx idx)
  | Pwild ->
     EPWildcard

and tr_cons_destr ctx evars gl args =
  let tag = tr_constr_tag ctx gl in
  begin match tag, args with
  | CTErase, [] ->
     EPTuple []
  | CTErase, _ ->
     EPTuple (List.map (tr_pattern ctx evars) args)
  | CTNil, [] ->
     EPLit ENil
  | CTNil, _ ->
     badconstr ctx @@ str "[]"
  | CTCons, [a; b] ->
     EPCons (tr_pattern ctx evars a, tr_pattern ctx evars b)
  | CTCons, _ ->
     badconstr ctx @@ str "[ | ]"
  | CTLit tag, [] ->
     EPLit tag
  | CTLit tag, _ ->
     EPTuple (EPLit tag :: List.map (tr_pattern ctx evars) args)
  end

(* A Rocq wrapper only wraps a function value: a reference or a partial
   application of one. *)
let is_function_value = function
  | MLglob _ | MLrel _ | MLfix _ | MLmagic _ | MLapp _ ->
     true
  | _ ->
     false

(* Add [n] anonymous variables to the context, like the [Dummy] binders
   in [push_lams].  Outermost first. *)
let push_n_anon n ctx =
  let rec go i vars ctx =
    if i = 0 then
      List.rev vars, ctx
    else
      let v = tmp_var ctx "" in
      go (i - 1) (v :: vars) {ctx with scope = v :: ctx.scope} in
  go n [] ctx

let rec is_dummy = function
  | MLdummy _ ->
     true
  | MLmagic e ->
     is_dummy e
  | _ ->
     false

let is_untyped ctx = function
  | MLrel idx ->
     begin match loc_arity' ctx (lookup_var ctx idx) with
      | Some _ ->
         false
      | None ->
         true
     end
  | _ ->
     false

(* For a strict curried target language Rocq's extraction expunges the
   logical arguments of a definition ([fun _ x -> e] becomes [fun x -> e])
   and, wherever the result is used at a type that still has the logical
   arrow, wraps it back: [fun _ -> f], [fun x _ -> f x].  In OCaml the
   wrapper is a curried function: applied to the dummy and then to the
   arguments of [f].  In a language with fixed arities it is a function
   of arity 1 returning [f], and a call with the arguments of [f] can't
   go through it.

   A lambda whose body is a (possibly partial) application of a function
   value of known arity takes its own parameters and then the arguments
   the body leaves to apply.  For a wrapper this gives

     fun _ -> f       ~>  fun(_W, X1, ..., Xn) -> f(X1, ..., Xn)
     fun x _ -> f x   ~>  fun(_X, _W, Y1, ..., Yr) -> f(_X, Y1, ..., Yr)

   which is the arrow count of the lambda's type, as for any other
   function.  The logical argument stays a real argument on both sides.

   A Rocq wrapper only wraps a function value: a reference or a partial
   application of one; its body is never a lambda. *)
let rec arity ctx k = function
  | MLglob gl ->
     Some (gl_arity ctx gl)
  | MLrel idx ->
     (* The body is under the [k] wrapper's binders: skip them. *)
     loc_arity' ctx @@ lookup_var ctx (idx - k)
  | MLlam _ as lam ->
     Some (term_arity lam)
  | MLfix (i, _, defs) ->
     Some (term_arity defs.(i))
  | MLmagic e ->
     arity ctx k e
  | MLapp (callee, args) ->
     (* A partial application: what is left to apply. *)
     Option.map (fun n -> n - List.length args) (arity ctx k callee)
  | _ ->
     None

let rec ml_to_erlang ctx bound_to = function
  | MLcons (tp, gl, args) as ast ->
     tr_cons ctx bound_to ast tp gl args
  | MLtuple elems ->
     ETuple (List.map (ml_to_erlang ctx None) elems)
  | MLuint int ->
     ELit (EInt (Z.of_int64 (Uint63.to_int64 int)))
  | MLfloat netyx ->
     ELit (EFloat netyx)
  | MLletin (ident, val_ast, in_ast) ->
     let v, ctx' = push_var ident ctx in
     let value = ml_to_erlang ctx (Some v) val_ast in
     ELet (v, value, ml_to_erlang ctx' None in_ast)
  | MLapp (callee, args) ->
     tr_app ctx bound_to callee args
  | MLcase (_, scrutinee, branches) when is_custom_match branches ->
     tr_custom_match ctx bound_to scrutinee branches
  | MLcase (tp, scrutinee, branches) ->
     tr_case ctx bound_to tp scrutinee branches
  | MLrel idx ->
     tr_var ctx bound_to idx
  | MLglob gl ->
     tr_global ctx bound_to gl
  | MLfix (i, ids, defs) ->
     fst (tr_fix ctx bound_to i ids defs [])
  | MLlam (_, _) as lam ->
     fst (tr_lam ctx bound_to lam)
  | MLexn str ->
     tr_exception str
  | MLdummy kill_reason ->
     tr_kill_reason kill_reason
  | MLaxiom axiom ->
     (* Other languages translate this as a runtime exception. We
        probably don't want that *)
     panic ctx @@ str "AXIOM TO BE REALIZED " ++ str axiom
  | MLmagic ast ->
     (* Type coersion, e.g. [Object.magic] in OCaml. This is NOP in Erlang *)
     ml_to_erlang ctx None ast
  | MLstring pstr ->
     ELit (EBinary (String.to_bytes (Pstring.to_string pstr)))
  | MLparray (asts, _) ->
     (* Array is translated into a tuple: *)
     ETuple (List.map (ml_to_erlang ctx None) (Array.to_list asts))

and tr_cons ctx bound_to ast tp gl args =
  match constr_type ctx ast with
  | Alit n ->
     ELit (EInt n)
  | Aplus (n, ast) ->
     let east = ml_to_erlang ctx None ast in
     EApply (bif_plus, [east; ELit (EInt n)])
  | Areg ->
     if is'xH gl || is'xO gl || is'xI gl then
       tr_pos_constr_ast ctx ast
     else if is'pos gl then
       (* Zpos p is the integer p itself. *)
       begin match args with
        | [a] -> tr_pos_constr_ast ctx a
        | _ -> badconstr ctx @@ str "Zpos"
       end
     else if is'neg gl then
       (* Zneg p is -p. *)
       begin match args with
        | [a] -> EApply (bif_negate, [tr_pos_constr_ast ctx a])
        | _ -> badconstr ctx @@ str "Zneg"
       end
     else
       tr_regular_cons ctx tp gl args

and tr_var ctx bound_to idx =
  let var = lookup_var ctx idx in
  begin match loc_arity' ctx var with
  | Some a -> maybe_push_loc_arity ctx bound_to a
  | None -> ()
  end;
  EVar var

(* A positive built by applying the constructors to computed values
   translates to arithmetic: [xO p = 2*p], [xI p = 2*p+1].  This makes
   the bodies of the stdlib positive functions extractable (they are
   dropped from the output unless referenced, but still translated). *)
and tr_pos_constr_ast ctx = function
  | MLcons (_, gl, []) when is'xH gl ->
     ELit (EInt Z.one)
  | MLcons (_, gl, [a]) when is'xO gl ->
     EApply (bif_mul, [tr_pos_constr_ast ctx a; ELit (EInt (Z.of_int 2))])
  | MLcons (_, gl, [a]) when is'xI gl ->
     EApply (bif_plus,
             [EApply (bif_mul, [tr_pos_constr_ast ctx a; ELit (EInt (Z.of_int 2))]);
              ELit (EInt Z.one)])
  | a ->
     ml_to_erlang ctx None a

and tr_custom_match ctx bound_to scrutinee branches =
  if not (is_regular_match branches) then
    panic ctx @@ str "General pattern in string_match."
  else
    let mkfun (vars, _, ast) =
      let vars, ctx = push_vars ctx vars in
      EFun (vars, ml_to_erlang ctx None ast)
    in
    let funs = branches |> Array.to_list |> List.map mkfun in
    let custom_match = find_custom_match branches in
    let args = List.append funs [ml_to_erlang ctx None scrutinee] in
    EApply (ECallRaw custom_match, args)

and tr_case ctx bound_to tp scrutinee branches =
  match tp with
  | Tglob (tp_gl, _) ->
     begin match mind_of_global ctx tp_gl with
     | Some mind ->
        let branches = branches |>
                         Array.map (tr_branch ctx bound_to tp mind) |>
                         Array.to_list in
        ECase (ml_to_erlang ctx None scrutinee,
               branches)
     | None ->
        panic ctx @@ str "Match on unknown inductive " ++ str (Id.to_string (label_of_global tp_gl))
     end
  | _ ->
     panic ctx @@ str "Unsupported match on " ++ pp_type tp

and tr_fix ctx bound_to i ids defs args =
  if Array.length ids = 1 && i = 0 then
    (* Arities of the arguments the fixpoint is applied to, resolved in
       the scope outside the fixpoint. *)
    let arg_arities = List.map (arity ctx 0) args in
    (* Add function itself into the scope - that requires shifting the
       de Brujin indices: *)
    let id, ctx = push_var (Id (Id.of_string "fix")) ctx in
    let ctx = {ctx with scope = id :: ctx.scope } in
    let ast = ast_lift 1 defs.(0) in
    (* Compute and add arity of the fixpoint into the context: *)
    let ctx, vars, ast = push_lams ctx ast in
    let arity = List.length vars in
    (* A fixpoint applied to its arguments on the spot, as a top-level
       one re-expanded by [decl_to_erlang] is, has parameters of the
       same arities as those arguments. *)
    (match List.map2 (fun v a -> v, a) vars arg_arities with
     | exception _ ->
        ()
     | pairs ->
        List.iter (fun (v, a) ->
            match a with
            | Some a ->
               push_loc_arity ctx v a
            | None ->
               ()) pairs);
    push_loc_arity ctx id arity;
    (* Create the body: *)
    let ast = ml_to_erlang ctx None ast in
    (* Now add it to the arity lookup: *)
    maybe_push_loc_arity ctx bound_to arity;
    EFix (id, vars, ast), arity
  else
    panic ctx (str "Mutual local fixpoints are not supported")

and tr_lam ctx bound_to ast =
  (* The parameters of the lambda chain and the body under them. *)
  let ctx, vars, e = push_lams ctx ast in
  let lam_arity = List.length vars in
  match e with
  | e when is_function_value e ->
     (* The body is a function value, possibly partially applied: as a
        function of the arrow count of its type, the lambda takes its
        own parameters and then the remaining arguments of the body. *)
     begin match arity ctx 0 e with
      | Some r when r > 0 ->
         let xs, ctx = push_n_anon r ctx in
         (* [xs] is [X1] ... [Xr], i.e. [MLrel r] ... [MLrel 1]. *)
         let args = List.init r (fun i -> MLrel (r - i)) in
         let body = ml_to_erlang ctx None (MLapp (ast_lift r e, args)) in
         maybe_push_loc_arity ctx bound_to (lam_arity + r);
         EFun (vars @ xs, body), lam_arity + r
      | _ ->
         (* Nothing left to apply, or the arity of the body is unknown:
            an ordinary lambda. *)
         tr_lam_binders ctx bound_to vars e lam_arity
     end
  | _ ->
     tr_lam_binders ctx bound_to vars e lam_arity

and tr_lam_binders ctx bound_to vars e arity =
  maybe_push_loc_arity ctx bound_to arity;
  EFun (vars, ml_to_erlang ctx None e), arity

and tr_global ctx bound_to gl =
  let a = gl_arity ctx gl in
  maybe_push_loc_arity ctx bound_to a;
  (* TODO: distinguish global / local fun references - this is
     semantically important in Erlang, as it affects hot code swap.
     Possibly introduce a pseudo-BIF? *)
  if is_custom gl then begin
      (* A custom constant in value position. Marker strings for the
         boolean operators have a closure representation; everything
         else must be an m:f/a reference. *)
      match find_custom gl with
      | "'andalso" | "'orelse" ->
         let op = match find_custom gl with
           | "'orelse" -> EOrElse
           | _ -> EAndAlso in
         let a = tmp_var ctx "a" and b = tmp_var ctx "b" in
         EFun ([a; b], EApply (op, [EVar a; EVar b]))
      | s ->
         (match parse_erl_mfa ctx s with
          | ErlGlobal (m, f, a) -> ELit (EFunRefG (Atom m, Atom f, a))
          | ErlLocal (f, a) -> ELit (EFunRefL (Atom f, a)))
    end else
    let f = global_name gl in
    match is_local ctx gl with
    | Some m when a > 0 ->
       check_exported gl;
       ELit (EFunRefG (Atom (ModPath.to_string m), Atom f, a))
    | None when a > 0 ->
       ELit (EFunRefL (Atom f, a))
    | Some m ->
       check_exported gl;
       EApply (ECallG (Atom (ModPath.to_string m), Atom f, a), [])
    | None ->
       EApply (ECallL (Atom f, a), [])

and tr_branch ctx bound_to tp ind (vars, pat, ast) =
  let evars, ctx = push_vars ctx vars in
  let _, var_indices = List.fold_left_map (fun i _ -> i - 1, Prel i) (List.length vars) vars in
  push_constr_arities ctx tp ind evars pat;
  let east = ml_to_erlang ctx bound_to ast in
  match branch_type ctx var_indices pat with
  | Alit n ->
     ERegBranch (EPLit (EInt n), east)
  | Aplus (n, Prel 1) when not (ast_occurs 1 ast) ->
     ESBranch (tmp_var ctx "S", None, east)
  | Aplus (n, pat) ->
     ESBranch (tmp_var ctx "S", Some (tr_pattern ctx var_indices pat), east)
  | Areg ->
     ERegBranch (tr_pattern ctx var_indices pat, east)

and tr_callee ctx args = function
  | MLglob gl when is_custom gl ->
     let str = find_custom gl in
     if str = "'orelse" then
       EOrElse, 2
     else if str = "'andalso" then
       EAndAlso, 2
     else
       begin match parse_erl_mfa ctx str with
       | ErlGlobal (m, f, arity) ->
          ECallG (Atom m, Atom f, arity), arity
       | ErlLocal (f, arity) ->
          ECallL (Atom f, arity), arity
       end
  | MLglob gl ->
     let arity = gl_arity ctx gl in
     begin match is_local ctx gl with
     | None ->
        let t = (Atom (global_name gl), arity) in
        (ECallL t, arity)
     | Some m ->
        let t = (Atom (ModPath.to_string m),
                 Atom (global_name gl),
                 arity) in
        check_exported gl;
        ECallG t, arity
     end
  | MLrel var ->
     let evar = lookup_var ctx var in
     let arity =
       match loc_arity' ctx evar with
       | Some a ->
          a
       | None ->
          untyped_app ctx evar (List.length args);
          List.length args in
     (ECallV evar, arity)
  | MLlam (_, _) as lam ->
     let lam, arity = tr_lam ctx None lam in
     ECallExpr lam, arity
  | MLfix (i, ids, defs) ->
     let fix, arity = tr_fix ctx None i ids defs args in
     ECallExpr fix, arity
  | MLmagic ast ->
     tr_callee ctx args ast
  | ast ->
     panic ctx (str "Unsupported type of callee " ++ str (mlconstr_name ast))

and tr_app ctx bound_to callee args =
  match callee with
  | _ when is_dummy callee ->
     (* Unreachable branch. Rocq's extraction fills a branch that
        can't be reached with an application of a dummy (OCaml prints
        it as [Obj.magic __ x]): the [O] case of a [cons] in a
        dependent eliminator, e.g. An expression that never returns
        translates it faithfully. *)
     tr_exception "unreachable - dummy callee"
  | MLapp (callee, args') ->
     (* Rocq's simplification leaves no nested application, but the
        re-expansion of a top-level definition in [decl_to_erlang] and
        the flattening of a lambda in [tr_lam] do.  When the inner call
        is saturated, its result is a value that the outer arguments
        apply to; otherwise the application goes on as one call. *)
     let saturated =
       match arity ctx 0 callee with
       | Some a ->
          Int.equal a (List.length args')
       | None ->
          (* A function without type information is translated as
             saturated (see [loc_arity]): its result is not a
             function. *)
          begin match callee with
           | MLrel idx ->
              untyped_app ctx (lookup_var ctx idx) (List.length args')
           | _ ->
              ()
          end;
          true in
     if saturated then
       EApply (ECallExpr (tr_app ctx None callee args'),
               List.map (ml_to_erlang ctx None) args)
     else
       tr_app ctx bound_to callee (List.append args' args)
  | MLletin (id, e1, e2) ->
     (* Push the arguments under the let, so that the callee of the
        application stays a direct call (cf. [simpl_app] in mlutil). *)
     let ast = MLletin (id, e1, MLapp (e2, List.map (ast_lift 1) args)) in
     ml_to_erlang ctx None ast
  | MLcase (typ, e, br) ->
     (* Similarly, push the arguments under the case *)
     let tr_branch (vars, pat, ast) =
       let ast = MLapp (ast, List.map (ast_lift (List.length vars)) args) in
       vars, pat, ast in
     let ast = MLcase (typ, e, Array.map tr_branch br) in
     ml_to_erlang ctx None ast
  | _ when not (is_regular_callee callee) ->
     (* Handle non-trivial cases by introducing a temporary variable *)
     let tmp = Tmp (Id.of_string (mlconstr_name callee)) in
     let args = List.map (ast_lift 1) args in
     let ast = MLletin (tmp, callee, MLapp ((MLrel 1), args)) in
     ml_to_erlang ctx bound_to ast
  | _ ->
     (* The variable this application is bound to holds the result of
        applying a function without type information. *)
     begin match bound_to with
     | Some v when is_untyped ctx callee ->
        push_untyped_var ctx v Result
     | _ ->
        ()
     end;
     let callee, arity = tr_callee ctx args callee in
     let eargs = List.map (ml_to_erlang ctx None) args in
     let delta = arity - List.length args in
     if delta = 0 then
       EApply (callee, eargs)
     else if delta > 0 then
       (* η-abstraction *)
       let vars, _ = push_n_vars "eta" delta ctx in
       let evars = List.map (fun i -> EVar i) vars in
       maybe_push_loc_arity ctx bound_to delta;
       EFun (vars, EApply (callee, List.append eargs evars))
     else
       panic ctx @@ str "over-application of functions is not supported"
       (* Over-application: Rocq's simplification writes [(f a) b] as
          [f a b] for a curried target language. The function is
          called with its own arguments, the remaining ones apply to
          its result. Theoretically, this can be nested, which is when
          things get hairy, so we plainly refuse to translate that. *)

and tr_regular_cons ctx tp gl args =
  begin match mind_of_global ctx gl with
  | Some mind ->
     check_constructor ctx gl mind args tp
  | None ->
     panic ctx @@ str "Constructor of unknown inductive type " ++ pp_type tp
  end;
  let tag = tr_constr_tag ctx gl in
  match tag, args with
  | CTErase, [] ->
     ETuple []
  | CTErase, _ ->
     ETuple (List.map (ml_to_erlang ctx None) args)
  | CTNil, [] ->
     ELit ENil
  | CTNil, _ ->
     badconstr ctx @@ str "[]"
  | CTCons, [a; b] ->
     ECons (ml_to_erlang ctx None a, ml_to_erlang ctx None b)
  | CTCons, _ ->
     badconstr ctx @@ str "[ | ]"
  | CTLit tag, [] ->
     ELit tag
  | CTLit tag, _ ->
     ETuple (ELit tag :: List.map (ml_to_erlang ctx None) args)

and check_constructor ctx gl ind args tp =
  match constructor_field_types ctx tp ind gl with
  | Some tps when List.length tps = List.length args ->
     List.iter2 (check_constr_arg ctx ind) args tps
  | _ ->
     (* TODO: support partial application of constructors *)
     panic ctx @@ str "Unsupported constructor application of type " ++ pp_type tp

and check_constr_arg ctx mind arg t =
  (* A field of a function type can only hold a function: an argument
     that is an application of a function without type information is
     then a partial application. *)
  let not_local_fun idx = lookup_var ctx idx |> loc_arity' ctx |> Option.is_empty in
  match arg with
  | MLapp (MLrel idx, _) when not_local_fun idx && type_arity ctx.table t > 0 ->
     panic ctx (str "The result of applying " ++ pr_var (lookup_var ctx idx) ++
                  str ", a function without type information, is stored in a " ++
                  str "field of a function type: the application is partial.  " ++
                  str "A partial application of such a function has no Erlang arity")
  | _ ->
     ()

and tr_exception str =
  let callee = ECallG ((Atom "erlang"), (Atom "error"), 1) in
  let arg = ELit (EBinary (String.to_bytes str)) in
  EApply (callee, [arg])

and tr_kill_reason = function
  | Ktype ->
     e_atom_literal "~ROCQ_TYPE"
  | Kprop ->
     e_atom_literal "~ROCQ_PROP"
  | Kimplicit (gl, i) ->
     ETuple [e_atom_literal "~ROCQ_IMPLICIT";
             e_string_literal (Id.to_string (label_of_global gl));
             ELit (EInt (Z.of_int i))]

(** Extraction of top-level definitions *)

let push_args_arity ctx vars tp =
  let rec go vv tps = match vv, tps with
    | [], _ -> ()
    | v :: vv, Tarr (t, tps) ->
       (* Feedback.msg_warning @@ str "AAA " ++ pr_var v ++ spc () ++ pp_type t; *)
       push_loc_arity ctx v @@ type_arity ctx.table t;
       go vv tps
    | vars, tp ->
       panic ctx @@ str "Mismatch between the definition's type and args: " ++
                      prlist_with_sep pr_comma pr_var vars ++ str ": " ++
                      pp_type tp in
  go vars tp

let decl_to_erlang table gl ast tp =
  let name = label_of_global gl in
  let ctx = { table;
              local_arity = ref EVarMap.empty;
              untyped_apps = ref EVarMap.empty;
              this_function = gl;
              var_ctr = ref 0;
              scope = []
            } in
  let ctx, vars, ast = push_lams ctx ast in
  push_args_arity ctx vars @@ type_expand (tglob_expand table) tp;
  (* The simplifier eta-contracts bodies such as [fun x y -> add x y]
     into [add]; and custom fixpoint groups arrive as [MLexn "UNUSED"].
     The declared arity (from the ML type) is still 2, so we re-expand:
     the definition becomes an arity-N function applying the body to
     its arguments.  The application is built at the MiniML level, so
     that the callee of the body is translated as a direct call rather
     than a function value applied on the spot. *)
  let delta = max 0 (type_arity table tp - List.length vars) in
  let ctx, vars2, ast =
    if delta = 0 then
      ctx, [], ast
    else
      let vars2, ctx = push_n_vars "eta" delta ctx in
      (* [vars2] is outermost first, i.e. [MLrel delta] ... [MLrel 1]. *)
      let args = List.init delta (fun i -> MLrel (delta - i)) in
      ctx, vars2, MLapp (ast_lift delta ast, args)
  in
  { name = Atom (Id.to_string name);
    args = vars @ vars2;
    ast = ml_to_erlang ctx None ast;
    ml_type = string_of_ppcmds @@ h (pp_type tp)
  }

let tr_top_fun mod_path gl ast tp (gctx : gctx) =
  if is_custom gl
  then
    gctx
  else
    let east = decl_to_erlang (State.get_table gctx.state) gl ast tp in
    push_defn mod_path (is_exported gl) east gctx

let tr_decl gctx mod_path = function
  | Dind _ ->
     CErrors.user_err (str "Extraction of inductives is not supported")
  | Dtype _ ->
     CErrors.user_err (str "Extraction of types is not supported")
  | Dterm (gl, ast, tp) ->
     let gctx = push_arity gl ast tp gctx in
     tr_top_fun mod_path gl ast tp gctx
  | Dfix (gls, asts, tps) ->
     let f i gl = push_arity gl asts.(i) tps.(i) in
     let gctx = fold_lefti f gctx gls in
     let f i gl = tr_top_fun mod_path gl asts.(i) tps.(i) in
     fold_lefti f gctx gls

let pp_decl state mldecl =
  let gctx = new_gctx state in
  let mod_path = MPfile DirPath.empty in
  let gctx = tr_decl gctx mod_path mldecl in
  match ModPath.Map.find_opt mod_path gctx.modules with
  | Some {locals = fns} ->
     pr_toplevels fns
  | None ->
     (* Nothing printable, e.g. the declaration is fully custom-extracted. *)
     mt ()

(** Extraction of modules *)

let rec tr_struct1 mod_path (ctx : gctx) = function
  | _, SEdecl d ->
     begin match d with
     | Dterm (_, _, _) ->
        tr_decl ctx mod_path d
     | Dfix (_, _, _) ->
        tr_decl ctx mod_path d
     | _ ->
        ctx
     end
  | _, SEmodule {ml_mod_expr = MEstruct (mod_path, m)} ->
     let f i gctx = tr_struct1 mod_path i gctx in
     List.fold_left f ctx m
  | _, _ ->
     ctx

let pp_struct state stcts =
  let ctx = new_gctx state in
  let f ctx (mod_path, mstructs) = List.fold_left (tr_struct1 mod_path) ctx mstructs in
  let ctx = List.fold_left f ctx stcts in
  let pr_mod _ m acc = pr_module m ++ fnl () ++ fnl () ++ acc in
  fold_modules pr_mod (mt ()) ctx

(** Language definition *)

let file_naming state mp = file_of_modfile (State.get_table state) mp

let keywords =
  List.fold_right
    (fun s -> Id.Set.add (Id.of_string s))
    [
      "after"; "and"; "andalso"; "band"; "begin"; "bnot"; "bor";
      "bsl"; "bsr"; "bxor"; "case"; "catch"; "cond"; "div"; "else";
      "end"; "fun"; "if"; "let"; "maybe"; "not"; "of"; "or";
      "orelse"; "receive"; "rem"; "try"; "when"; "xor";
    ]
    Id.Set.empty

let preamble table mod_name comment used_modules usf = mt ()

let id_of_filename f =
  try Id.of_string f
  with CErrors.UserError _ ->
    CErrors.user_err (str "Extraction: provided filename is not a valid identifier: " ++ quote (qstring f))

let erlang_descr =
  {
    keywords;
    file_suffix = ".gluerl";
    file_naming = file_naming;
    preamble;
    pp_struct;
    sig_suffix = None;
    sig_preamble = (fun _ _ _ _ _ -> mt ());
    pp_sig = (fun _ _ -> mt ());
    pp_decl;
    unquote = (fun s -> s);
    upper_types = false;
    char_type = Some "binary()";
    string_type = Some "binary()";
    modular = true;
    id_of_filename = id_of_filename;
  }

let () = register_language (External "Erlang") erlang_descr
