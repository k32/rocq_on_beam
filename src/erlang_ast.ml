open Extraction_plugin
open Names
open Libnames
open Pp

type atom = Atom of string

type var = Var of string * int

type e_local = atom * int

type e_global = atom * atom * int

type e_literal =
  | EInt of Z.t
  | EFloat of Float64.t
  | EBinary of bytes
  | EFunRefL of e_local
  | EFunRefG of e_global
  | EAtom of atom
  | ENil

and e_pattern =
  | EPWildcard
  | EPLit of e_literal
  | EPVar of var
  | EPCons of e_pattern * e_pattern
  | EPTuple of e_pattern list
  | EPMap of (e_pattern * e_pattern) list

and e_callee =
  | ECallL of e_local
  | ECallG of e_global
  | ECallV of var
  | ECallExpr of e_ast
  | ECallRaw of string (* Extract Inductive with string_match *)
  | EOrElse
  | EAndAlso

and e_branch =
  | ERegBranch of (e_pattern * e_ast)
  | ESBranch of (var * e_pattern option * e_ast) (* Destruction of Nat.S *)

and e_ast =
  | ELit of e_literal
  | EVar of var
  | ECons of e_ast * e_ast
  | ETuple of e_ast list
  | EMap of (e_ast * e_ast) list
  | EApply of e_callee * e_ast list
  | ELet of var * e_ast * e_ast
  | ECase of e_ast * e_branch list
  | EFun of var list * e_ast
  | EFix of var * var list * e_ast

type e_defn = {
    name : atom;
    args : var list;
    ast : e_ast;
}

type e_module = {
    name : atom;
    exports : e_local list;
    locals : e_defn list;
}

let escape_atom s =
  let buf = Buffer.create (String.length s + 5) in
  String.iter
    (fun c ->
      if c = '\'' then Buffer.add_string buf "\\'" else Buffer.add_char buf c)
    s;
  Buffer.contents buf

let pr_atom = function
  | Atom s -> str "'" ++ str (escape_atom s) ++ str "'"

(* Print floats in scientific notation. [Printf "%.16e"] gives 17
   significant digits (enough to round-trip any binary64) in the form
   D.DDDDe[+-]DD, which is a valid Erlang float literal as long as the
   mantissa keeps at least one digit after the decimal point; trim
   trailing zeros but one.  NaN and infinities have no Erlang literal
   syntax (and cannot come from Rocq float literals anyway). *)
let erl_float_string f =
  let x = Float64.to_float f in
  if not (Float.is_finite x) then Float64.to_string f
  else begin
    let s = Printf.sprintf "%.16e" x in
    let e = String.index s 'e' in
    let mant = String.sub s 0 e in
    let dot = String.index mant '.' in
    let n = String.length mant in
    let rec cut i = if i > dot + 2 && mant.[i-1] = '0' then cut (i-1) else i in
    let n' = cut n in
    String.sub s 0 n' ^ String.sub s e (String.length s - e)
  end

let pr_literal = function
  | EInt i -> str (Z.to_string i)
  | EFloat f -> str (erl_float_string f)
  | EBinary b ->
     let chars = Array.map Char.code (Array.of_seq (Bytes.to_seq b)) in
     h (str "<<" ++ prvect_with_sep pr_comma int chars ++ str ">>")
  | EFunRefL (f, a) ->
     h (str "fun " ++ pr_atom f ++ str "/" ++ int a)
  | EFunRefG (m, f, a) ->
     h (str "fun " ++ pr_atom m ++ str ":" ++ pr_atom f ++ str "/" ++ int a)
  | ENil ->
     str "[]"
  | EAtom a ->
     pr_atom a

let pr_var = function
  | Var (name, v) -> h (str "_" ++ str name ++ str "@" ++ int v)

let rec pr_pattern = function
  | EPWildcard -> str "_"
  | EPLit l -> pr_literal l
  | EPVar v -> pr_var v
  | EPCons (hd, tl) ->
     hv 1 (str "[" ++ pr_pattern hd ++ pr_spcbar () ++ pr_pattern tl ++ str "]")
  | EPTuple l ->
     hv 1 (str "{" ++ prlist_with_sep pr_comma pr_pattern l ++ str "}")
  | EPMap l ->
     let pr_assoc (k, v) = pr_pattern k ++ str " := " ++ pr_pattern v in
     hv 2 (str "#{" ++ prlist_with_sep pr_comma pr_assoc l ++ str "}")

let pr_block preamble body =
  h (v 2 (preamble ++ cut () ++ body) ++
       fnl () ++ str "end" ++ cut ())

let pr_begin_end = pr_block (str "begin")

let rec pr_ast = function
  | ELit l -> pr_literal l
  | EVar v -> pr_var v
  | ECons (hd, tl) ->
     hv 1 (str "[" ++ pr_ast hd ++ pr_spcbar () ++ pr_ast tl ++ str "]")
  | ETuple l ->
     hv 1 (str "{" ++ prlist_with_sep pr_comma pr_tuple_elem l ++ str "}")
  | EMap l ->
     let pr_assoc (k, v) = pr_ast k ++ str " => " ++ pr_ast v in
     hv 2 @@ str "#{" ++ prlist_with_sep pr_comma pr_assoc l ++ str "}"
  | EApply (EOrElse, [a; b]) ->
     h @@ surround (pr_ast a) ++ spc () ++ str "orelse" ++ spc () ++ surround (pr_ast b)
  | EApply (EAndAlso, [a; b]) ->
     hv 2 @@ surround (pr_ast a) ++ spc () ++ str "andalso" ++ spc () ++ surround (pr_ast b)
  | EApply (callee, args) ->
     hv 2 @@ pr_callee callee ++ surround (prlist_with_sep pr_comma pr_ast args)
  | ELet (v, a, rest) ->
     pr_var v ++ str " = " ++ h (pr_ast a) ++ str "," ++ fnl () ++
       pr_ast rest
  | ECase (scrutinee, [ERegBranch (pat, ast)]) ->
     v 0 (h (pr_pattern pat ++ str " = " ++ pr_ast scrutinee ++ str ",") ++
            cut () ++ pr_ast ast)
  | ECase (scrutinee, branches) ->
     let preamble = str "case " ++ pr_ast scrutinee ++ str " of" in
     let br_sep () = str ";" ++ fnl () in
     pr_block preamble (prlist_with_sep br_sep pr_branch branches)
  | EFun (args, body) ->
     let preamble = str "fun" ++ surround (prlist_with_sep pr_comma pr_var args) ++ str " ->" in
     pr_block preamble (pr_ast body)
  | EFix (name, args, body) ->
     let preamble = str "fun " ++ pr_var name ++ surround (prlist_with_sep pr_comma pr_var args) ++ str " ->" in
     pr_block preamble (pr_ast body)

and pr_tuple_elem = function
  | ECase (_, [_]) as ast ->
     pr_begin_end @@ pr_ast ast
  | ELet (_, _, _) as ast ->
     pr_begin_end @@ pr_ast ast
  | e ->
     pr_ast e

and pr_branch = function
  | ERegBranch (pat, ast) ->
     v 2 (pr_pattern pat ++ str " ->" ++ cut () ++ pr_ast ast)
  | ESBranch (tmp, pat, ast) ->
     let tmp = pr_var tmp in
     let guard1 = str "erlang:is_integer" ++ surround tmp in
     let guard2 = tmp ++ str " > 0" in
     let clause = h (tmp ++ spc () ++ str "when" ++ spc () ++ guard1 ++ pr_comma () ++ guard2) in
     match pat with
     | Some pat ->
        let arith = h (pr_pattern pat ++ str " = " ++ tmp ++ str " - 1,") in
        v 2 (clause ++ str " ->" ++ cut () ++ arith ++ cut () ++ pr_ast ast)
     | None ->
        v 2 (clause ++ str " ->" ++ cut () ++ pr_ast ast)

and pr_callee = function
  | ECallL (f, _) -> pr_atom f
  | ECallG (m, f, _) -> h (pr_atom m ++ str ":" ++ pr_atom f)
  | ECallV v -> pr_var v
  | ECallExpr a ->
     (* A let-binding / single-branch match prints as a comma-separated
        sequence, which cannot be parenthesized and applied directly;
        wrap it in begin...end. *)
     (match a with
      | ELet _ | ECase _ -> surround (pr_begin_end @@ pr_ast a)
      | _ -> surround (pr_ast a))
  | ECallRaw s -> surround (str s)
  | EOrElse | EAndAlso ->
     CErrors.user_err (str "Invalid invokation of orelse or andalso.")

let pr_toplevel = function
  | {name; args; ast} ->
     let args = prlist_with_sep pr_comma pr_var args in
     let decl = h (pr_atom name ++ surround args ++ str " ->") in
     v 2 (decl ++ cut () ++ pr_ast ast ++ str ".")

let pr_toplevels fns =
  let sep _ = brk (0, -1000) ++ cut () in
  v 0 (prlist_with_sep sep pr_toplevel fns)

let pr_mod_preamble m =
  h (str "-module" ++ surround (pr_atom m) ++ str ".") ++ fnl () ++
    str "-compile([no_auto_import, nowarn_unused_function])." ++ fnl ()

let pr_exports e =
  let pr_export (f, a) = h (pr_atom f ++ str "/" ++ int a) in
  let el = prlist_with_sep pr_comma pr_export e in
  let e = str "-export([" ++ hv 0 (el ++ cut () ++ str "]).") in
  v 0 (e ++ brk (0, -1000) ++ cut ())

let pr_module = function
  | {name = m; exports = e; locals = fns} ->
     pr_mod_preamble m ++
       pr_exports e ++
       pr_toplevels (List.rev fns)

let e_atom_literal a = ELit (EAtom (Atom a))

let e_binary_literal bytes = ELit (EBinary bytes)

let e_string_literal str = e_binary_literal (String.to_bytes str)
