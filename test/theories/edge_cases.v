(** * Edge-case suite for the Erlang extraction

    Every function [f] below comes with an oracle [res_f], pairing the
    function under test with a table of entries:

    Definition res_f :=
      (f, ltac2:(refine (eval_vm None constr:([(a1, ..., aN, f a1 ... aN); ...])))).

    [eval_vm] normalizes the entries as [Eval vm_compute] would, so the
    ground truth is computed by Rocq itself, while the function under
    test stays out of the reduction (vm_compute would otherwise unfold
    it into its body).  The Erlang side of the test-suite (see
    [test/theories_extraction/test/edge_cases_tests.erl]) runs every
    [res_] function of the extracted module, applies the function under
    test to the extracted arguments and compares the outcome with the
    table, catching translation bugs differentially.  The arity of the
    function under test tells where the arguments end in an entry. *)

From Ltac2 Require Import Ltac2 Std.
From rocq_on_beam_theories Require Import erlang.
From Stdlib Require Import List ZArith.
Import ListNotations.

(** ** Nat arithmetic (lowered to BIFs) *)

Definition n_add (a b : nat) := a + b.
Definition n_sub (a b : nat) := a - b.
Definition n_mul (a b : nat) := a * b.
Definition n_div (a b : nat) := a / b.
Definition n_mod (a b : nat) := a mod b.
Definition n_max (a b : nat) := Nat.max a b.
Definition n_min (a b : nat) := Nat.min a b.
Definition n_eqb (a b : nat) := Nat.eqb a b.
Definition n_ltb (a b : nat) := a <? b.
Definition n_compare (a b : nat) := Nat.compare a b.
Definition n_shiftl (a b : nat) := Nat.shiftl a b.
Definition n_shiftr (a b : nat) := Nat.shiftr a b.
Definition n_modulo (a b : nat) := a mod b.

(** ** Recursion over nat (S-pattern translation) *)

Fixpoint n_sum_upto (n : nat) : nat :=
  match n with
  | O => 0
  | S k => S k + n_sum_upto k
  end.

(* Nested recursion: the inner [fix] becomes a named fun. *)
Fixpoint n_ack (m n : nat) {struct m} : nat :=
  match m with
  | O => S n
  | S m' =>
      (fix inner (k : nat) : nat :=
         match k with
         | O => n_ack m' 1
         | S k' => n_ack m' (inner k')
         end) n
  end.

(** ** Lists *)

Fixpoint l_map_dbl (l : list nat) : list nat :=
  match l with
  | [] => []
  | x :: rest => (x + x) :: l_map_dbl rest
  end.

Fixpoint l_len (l : list nat) : nat :=
  match l with
  | [] => 0
  | _ :: rest => S (l_len rest)
  end.

Fixpoint l_append (a b : list nat) : list nat :=
  match a with
  | [] => b
  | x :: rest => x :: l_append rest b
  end.

Definition l_rev_via_fold (l : list nat) : list nat :=
  List.fold_left (fun acc x => x :: acc) [] l.

Definition l_map_std (l : list nat) : list nat :=
  List.map (fun x => x * 2) l.

Definition l_rev (l : list nat) := List.rev l.
Definition l_rev' (l : list nat) := List.rev' l.

Definition l_length_std (l : list nat) : nat :=
  List.length l.

Fixpoint l_nth (default : nat) (l : list nat) (n : nat) : nat :=
  match l, n with
  | [], _ => default
  | x :: _, 0 => x
  | _ :: rest, S k => l_nth default rest k
  end.

(** ** Options, pairs, booleans *)

Fixpoint o_find (pred : nat -> bool) (l : list nat) : option nat :=
  match l with
  | [] => None
  | x :: rest => if pred x then Some x else o_find pred rest
  end.

Definition o_get_or (d : nat) (o : option nat) : nat :=
  match o with
  | Some x => x
  | None => d
  end.

Definition p_fst {A B : Type} (p : A * B) : A :=
  match p with (a, _) => a end.

Definition p_swap {A B : Type} (p : A * B) : B * A :=
  match p with (a, b) => (b, a) end.

Definition b_ops (a b : bool) :=
  andb (negb a) (xorb a (orb b a)).

(** ** Z: literals and custom matching (rocq_shim:z_match) *)

Definition z_class (z : Z) : nat :=
  match z with
  | Z0 => 0
  | Zpos _ => 1
  | Zneg _ => 2
  end.

Definition z_neg_lit (u : unit) : Z := (-3)%Z.

Definition z_pos_lit (u : unit) : Z := 18446744073709551617%Z.

(** ** Higher-order functions *)

Definition h_apply_twice (f : nat -> nat) (x : nat) : nat := f (f x).

Definition h_compose (f : nat -> nat) (g : nat -> nat) (x : nat) : nat :=
  f (g x).

Definition h_call2 (f : nat -> nat -> nat) (x y : nat) : nat :=
  f x y + f y x.

Definition h_partial_in_body (x : nat) : nat :=
  let f : nat -> nat := fun y => y + 3 in
  f x + f (x + 1).

(* Closure bound by a [let], then called (regression test: the arity
   of let-bound values used to be unknown). *)
Definition h_partial_call (x : nat) : nat :=
  let g : nat -> nat := Nat.add 3 in
  g x + g (x + 1).

(* Closure selected by a [match], then called (regression test: the
   call was translated into a branch-bound variable). *)
Definition h_match_call (o : option (nat -> nat)) (x : nat) : nat :=
  let g := match o with
            | Some f => f
            | None => fun y => y + 1
            end in
  g x.

(** ** Top-level mutual fixpoints *)

Fixpoint mf_even (n : nat) : bool :=
  match n with
  | O => true
  | S k => mf_odd k
  end
with mf_odd (n : nat) : bool :=
  match n with
  | O => false
  | S k => mf_even k
  end.

(** ** Patterns *)

Definition pat_deep_s (n : nat) : nat :=
  match n with
  | S (S k) => k
  | _ => 0
  end.

Definition pat_cons_cons (l : list nat) : nat :=
  match l with
  | a :: b :: _ => a + b
  | _ => 0
  end.

Definition pat_deep_pair (p : (nat * nat) * nat) : nat :=
  match p with
  | ((a, b), c) => a + b + c
  end.

Definition pat_opt_deep (o : option (option nat)) : nat :=
  match o with
  | Some (Some x) => x
  | Some None => 1
  | None => 0
  end.

(** ** Regressions for eta-contraction

    The simplifier contracts [fun a b -> add a b] to [add]; the
    definition must still come out with its declared arity (from the
    ML type), and callers must apply that many arguments. *)

Definition ec_add (a b : nat) := a + b.

Definition ec_caller (x : nat) := ec_add x 1.

(* A custom-extracted constant referenced in value position must use
   its m:f/a string, not the Rocq name. *)
Definition ec_val := plus.

(** ** Custom match protocol

    [two] is custom-extracted with a match function: branches receive
    the constructor fields, zero-field branches are 0-arity.  The
    Erlang helper is [edge_case_match:two_match/3]. *)

Inductive two :=
| mkTwo (a : nat) (b : nat)
| twoUnit.

Extract Inductive two => "term()" ["mkTwo" "twoUnit"] "edge_case_match:two_match".

Definition mk (a b : nat) : two := mkTwo a b.

Definition tm (t : two) : nat :=
  match t with
  | mkTwo a b => a * 10 + b
  | twoUnit => 0
  end.

(** ** Z and positive arithmetic (lowered to BIFs / rocq_shim)

    Tables keep the coverage to cases where the semantics can differ:
    negative operands, division-by-zero, floor vs truncation, two's
    complement bitwise operations, negative shift counts, and
    big numbers (Erlang integers are bignums, as Coq's Z). *)

Definition z_add (a b : Z) := Z.add a b.
Definition z_sub (a b : Z) := Z.sub a b.
Definition z_mul (a b : Z) := Z.mul a b.
Definition z_opp (a : Z) := Z.opp a.
Definition z_abs (a : Z) := Z.abs a.
Definition z_max (a b : Z) := Z.max a b.
Definition z_min (a b : Z) := Z.min a b.
Definition z_eqb (a b : Z) := Z.eqb a b.
Definition z_ltb (a b : Z) := Z.ltb a b.
Definition z_leb (a b : Z) := Z.leb a b.
Definition z_gtb (a b : Z) := Z.gtb a b.
Definition z_geb (a b : Z) := Z.geb a b.
Definition z_compare (a b : Z) := Z.compare a b.
Definition z_div (a b : Z) := Z.div a b.
Definition z_modulo (a b : Z) := Z.modulo a b.
Definition z_quot (a b : Z) := Z.quot a b.
Definition z_rem (a b : Z) := Z.rem a b.
Definition z_land (a b : Z) := Z.land a b.
Definition z_lor (a b : Z) := Z.lor a b.
Definition z_lxor (a b : Z) := Z.lxor a b.
Definition z_lnot (a : Z) := Z.lnot a.
Definition z_shiftl (a b : Z) := Z.shiftl a b.
Definition z_shiftr (a b : Z) := Z.shiftr a b.
Definition z_even (a : Z) := Z.even a.
Definition z_odd (a : Z) := Z.odd a.
Definition z_pos (p : positive) := Zpos p.
Definition z_neg (p : positive) := Zneg p.
Definition z_of_nat (n : nat) := Z.of_nat n.
Definition z_to_nat (z : Z) := Z.to_nat z.
Definition z_to_pos (z : Z) := Z.to_pos z.

Definition pos_add (a b : positive) := Pos.add a b.
Definition pos_sub (a b : positive) := Pos.sub a b.
Definition pos_xO (p : positive) := xO p.
Definition pos_xI (p : positive) := xI p.
Definition pos_succ (a : positive) := Pos.succ a.
Definition pos_pred (a : positive) := Pos.pred a.
Definition pos_mul (a b : positive) := Pos.mul a b.
Definition pos_min (a b : positive) := Pos.min a b.
Definition pos_max (a b : positive) := Pos.max a b.
Definition pos_compare (a b : positive) := Pos.compare a b.
Definition pos_eqb (a b : positive) := Pos.eqb a b.
Definition pos_ltb (a b : positive) := Pos.ltb a b.
Definition pos_leb (a b : positive) := Pos.leb a b.
Definition pos_to_nat (p : positive) := Pos.to_nat p.
Definition pos_of_succ_nat (n : nat) := Pos.of_succ_nat n.

(** ** Callbacks for the tables above *)

Definition h_add1 (x : nat) := x + 1.
Definition h_dbl (x : nat) := x * 2.
Definition h_sqr (x : nat) := x * x.
Definition h_gt10 (x : nat) := Nat.ltb 10 x.
Definition h_add10 (a b : nat) := a * 10 + b.

(** ** Oracle tables *)

Definition res_n_add :=
  (n_add,
   ltac2:(refine (eval_vm None
                    constr:([(1, 2, n_add 1 2); (0, 5, n_add 0 5); (7, 8, n_add 7 8)])))).

Definition res_n_sub :=
  (n_sub,
   ltac2:(refine (eval_vm None
                    constr:([(3, 1, n_sub 3 1); (1, 5, n_sub 1 5); (0, 0, n_sub 0 0)])))).

Definition res_n_mul :=
  (n_mul,
   ltac2:(refine (eval_vm None
                    constr:([(3, 4, n_mul 3 4); (0, 9, n_mul 0 9); (7, 6, n_mul 7 6)])))).

Definition res_n_div :=
  (n_div,
   ltac2:(refine (eval_vm None
                    constr:([(7, 2, n_div 7 2); (0, 3, n_div 0 3); (9, 3, n_div 9 3)])))).

Definition res_n_mod :=
  (n_mod,
   ltac2:(refine (eval_vm None
                    constr:([(7, 2, n_mod 7 2); (9, 3, n_mod 9 3); (5, 4, n_mod 5 4)])))).

Definition res_n_max :=
  (n_max,
   ltac2:(refine (eval_vm None
                    constr:([(3, 9, n_max 3 9); (9, 3, n_max 9 3); (4, 4, n_max 4 4)])))).

Definition res_n_min :=
  (n_min,
   ltac2:(refine (eval_vm None
                    constr:([(3, 9, n_min 3 9); (9, 3, n_min 9 3); (4, 4, n_min 4 4)])))).

Definition res_n_eqb :=
  (n_eqb,
   ltac2:(refine (eval_vm None
                    constr:([(3, 3, n_eqb 3 3); (3, 4, n_eqb 3 4); (0, 0, n_eqb 0 0)])))).

Definition res_n_ltb :=
  (n_ltb,
   ltac2:(refine (eval_vm None
                    constr:([(3, 4, n_ltb 3 4); (4, 3, n_ltb 4 3); (3, 3, n_ltb 3 3)])))).

Definition res_n_compare :=
  (n_compare,
   ltac2:(refine (eval_vm None
                    constr:([(3, 4, n_compare 3 4);
                             (4, 3, n_compare 4 3);
                             (5, 5, n_compare 5 5)])))).

Definition res_n_shiftl :=
  (n_shiftl,
   ltac2:(refine (eval_vm None
                    constr:([(3, 2, n_shiftl 3 2);
                             (0, 5, n_shiftl 0 5);
                             (5, 0, n_shiftl 5 0);
                             (1, 10, n_shiftl 1 10)])))).

Definition res_n_shiftr :=
  (n_shiftr,
   ltac2:(refine (eval_vm None
                    constr:([(5, 1, n_shiftr 5 1);
                             (5, 10, n_shiftr 5 10);
                             (0, 3, n_shiftr 0 3);
                             (1024, 3, n_shiftr 1024 3)])))).

Definition res_n_modulo :=
  (n_modulo,
   ltac2:(refine (eval_vm None
                    constr:([(7, 2, n_modulo 7 2);
                             (9, 3, n_modulo 9 3);
                             (5, 4, n_modulo 5 4);
                             (5, 0, n_modulo 5 0);
                             (0, 3, n_modulo 0 3)])))).

Definition res_n_sum_upto :=
  (n_sum_upto,
   ltac2:(refine (eval_vm None
                    constr:([(0, n_sum_upto 0);
                             (1, n_sum_upto 1);
                             (10, n_sum_upto 10);
                             (100, n_sum_upto 100)])))).

Definition res_n_ack :=
  (n_ack,
   ltac2:(refine (eval_vm None
                    constr:([(1, 1, n_ack 1 1); (2, 2, n_ack 2 2); (3, 3, n_ack 3 3)])))).

Definition res_l_map_dbl :=
  (l_map_dbl,
   ltac2:(refine (eval_vm None
                    constr:([([], l_map_dbl []);
                             ([1], l_map_dbl [1]);
                             ([1; 2; 3], l_map_dbl [1; 2; 3])])))).

Definition res_l_len :=
  (l_len,
   ltac2:(refine (eval_vm None
                    constr:([([], l_len []); ([4], l_len [4]); ([1; 2; 3], l_len [1; 2; 3])])))).

Definition res_l_append :=
  (l_append,
   ltac2:(refine (eval_vm None
                    constr:([([], [9], l_append [] [9]);
                             ([1; 2], [3; 4], l_append [1; 2] [3; 4])])))).

Definition res_l_rev_via_fold :=
  (l_rev_via_fold,
   ltac2:(refine (eval_vm None
                    constr:([([], l_rev_via_fold []); ([1; 2; 3], l_rev_via_fold [1; 2; 3])])))).

Definition res_l_map_std :=
  (l_map_std,
   ltac2:(refine (eval_vm None
                    constr:([([], l_map_std []); ([1; 2; 3], l_map_std [1; 2; 3])])))).

Definition res_l_rev :=
  (l_rev,
   ltac2:(refine (eval_vm None
                    constr:([([], l_rev []);
                             ([1], l_rev [1]);
                             ([1; 2; 3; 4; 5], l_rev [1; 2; 3; 4; 5])])))).

Definition res_l_rev' :=
  (l_rev',
   ltac2:(refine (eval_vm None
                    constr:([([], l_rev' []);
                             ([1], l_rev' [1]);
                             ([1; 2; 3; 4; 5], l_rev' [1; 2; 3; 4; 5])])))).

Definition res_l_length_std :=
  (l_length_std,
   ltac2:(refine (eval_vm None
                    constr:([([], l_length_std []); ([7; 8], l_length_std [7; 8])])))).

Definition res_l_nth :=
  (l_nth,
   ltac2:(refine (eval_vm None
                    constr:([(99, [], 0, l_nth 99 [] 0);
                             (99, [5; 6; 7], 2, l_nth 99 [5; 6; 7] 2);
                             (99, [5], 5, l_nth 99 [5] 5)])))).

Definition res_o_find :=
  (o_find,
   ltac2:(refine (eval_vm None
                    constr:([(h_gt10, [], o_find h_gt10 []);
                             (h_gt10, [3; 11; 12], o_find h_gt10 [3; 11; 12]);
                             (h_gt10, [3], o_find h_gt10 [3])])))).

Definition res_o_get_or :=
  (o_get_or,
   ltac2:(refine (eval_vm None
                    constr:([(5, None, o_get_or 5 None); (5, Some 8, o_get_or 5 (Some 8))])))).

Definition res_p_fst :=
  (@p_fst nat nat,
   ltac2:(refine (eval_vm None
                    constr:([((1, 2), p_fst (1, 2))])))).

Definition res_p_swap :=
  (@p_swap nat nat,
   ltac2:(refine (eval_vm None
                    constr:([((1, 2), p_swap (1, 2))])))).

Definition res_b_ops :=
  (b_ops,
   ltac2:(refine (eval_vm None
                    constr:([(true, true, b_ops true true);
                             (false, true, b_ops false true);
                             (true, false, b_ops true false);
                             (false, false, b_ops false false)])))).

Definition res_z_class :=
  (z_class,
   ltac2:(refine (eval_vm None
                    constr:([(0%Z, z_class 0%Z);
                             (5%Z, z_class 5%Z);
                             ((-7)%Z, z_class (-7)%Z);
                             (18446744073709551617%Z, z_class 18446744073709551617%Z)])))).

Definition res_z_neg_lit :=
  (z_neg_lit,
   ltac2:(refine (eval_vm None
                    constr:([(tt, z_neg_lit tt)])))).

Definition res_z_pos_lit :=
  (z_pos_lit,
   ltac2:(refine (eval_vm None
                    constr:([(tt, z_pos_lit tt)])))).

Definition res_h_apply_twice :=
  (h_apply_twice,
   ltac2:(refine (eval_vm None
                    constr:([(h_sqr, 3, h_apply_twice h_sqr 3);
                             (h_add1, 2, h_apply_twice h_add1 2)])))).

Definition res_h_compose :=
  (h_compose,
   ltac2:(refine (eval_vm None
                    constr:([(h_add1, h_dbl, 3, h_compose h_add1 h_dbl 3);
                             (h_dbl, h_add1, 5, h_compose h_dbl h_add1 5)])))).

Definition res_h_call2 :=
  (h_call2,
   ltac2:(refine (eval_vm None
                    constr:([(h_add10, 1, 2, h_call2 h_add10 1 2)])))).

Definition res_h_partial_in_body :=
  (h_partial_in_body,
   ltac2:(refine (eval_vm None
                    constr:([(0, h_partial_in_body 0); (4, h_partial_in_body 4)])))).

Definition res_h_partial_call :=
  (h_partial_call,
   ltac2:(refine (eval_vm None
                    constr:([(0, h_partial_call 0); (4, h_partial_call 4)])))).

Definition res_h_match_call :=
  (h_match_call,
   ltac2:(refine (eval_vm None
                    constr:([(Some h_dbl, 3, h_match_call (Some h_dbl) 3);
                             (None, 3, h_match_call None 3)])))).

Definition res_mf_even :=
  (mf_even,
   ltac2:(refine (eval_vm None
                    constr:([(0, mf_even 0); (1, mf_even 1); (2, mf_even 2); (7, mf_even 7)])))).

Definition res_pat_deep_s :=
  (pat_deep_s,
   ltac2:(refine (eval_vm None
                    constr:([(0, pat_deep_s 0);
                             (1, pat_deep_s 1);
                             (2, pat_deep_s 2);
                             (5, pat_deep_s 5)])))).

Definition res_pat_cons_cons :=
  (pat_cons_cons,
   ltac2:(refine (eval_vm None
                    constr:([([], pat_cons_cons []);
                             ([1], pat_cons_cons [1]);
                             ([1; 2; 3], pat_cons_cons [1; 2; 3])])))).

Definition res_pat_deep_pair :=
  (pat_deep_pair,
   ltac2:(refine (eval_vm None
                    constr:([(((1, 2), 3), pat_deep_pair ((1, 2), 3))])))).

Definition res_pat_opt_deep :=
  (pat_opt_deep,
   ltac2:(refine (eval_vm None
                    constr:([(None, pat_opt_deep None);
                             (Some None, pat_opt_deep (Some None));
                             (Some (Some 42), pat_opt_deep (Some (Some 42)))])))).

Definition res_ec_add :=
  (ec_add,
   ltac2:(refine (eval_vm None
                    constr:([(1, 2, ec_add 1 2); (0, 5, ec_add 0 5)])))).

Definition res_ec_caller :=
  (ec_caller,
   ltac2:(refine (eval_vm None
                    constr:([(0, ec_caller 0); (4, ec_caller 4)])))).

Definition res_ec_val :=
  (ec_val,
   ltac2:(refine (eval_vm None
                    constr:([(1, 2, ec_val 1 2); (10, 20, ec_val 10 20)])))).

Definition res_mk :=
  (mk,
   ltac2:(refine (eval_vm None
                    constr:([(1, 2, mk 1 2); (7, 9, mk 7 9)])))).

Definition res_tm :=
  (tm,
   ltac2:(refine (eval_vm None
                    constr:([(mk 1 2, tm (mk 1 2));
                             (mk 7 9, tm (mk 7 9));
                             (twoUnit, tm twoUnit)])))).

(** ** Z and positive oracle tables

    The [Z_scope] is open so that the bare literals in the tables
    elaborate as [Z] rather than [nat]; the few [nat] arguments are
    annotated explicitly. *)

Open Scope Z_scope.

Definition res_z_add :=
  (z_add,
   ltac2:(refine (eval_vm None
                    constr:([(5, 3, z_add 5 3);
                             (-5, 3, z_add (-5) 3);
                             (-5, -3, z_add (-5) (-3));
                             (0, 0, z_add 0 0);
                             (18446744073709551617, -1, z_add 18446744073709551617 (-1))])))).

Definition res_z_sub :=
  (z_sub,
   ltac2:(refine (eval_vm None
                    constr:([(5, 3, z_sub 5 3);
                             (3, 5, z_sub 3 5);
                             (-3, -5, z_sub (-3) (-5));
                             (0, 0, z_sub 0 0)])))).

Definition res_z_mul :=
  (z_mul,
   ltac2:(refine (eval_vm None
                    constr:([(5, 3, z_mul 5 3);
                             (-5, 3, z_mul (-5) 3);
                             (-5, -3, z_mul (-5) (-3));
                             (0, 7, z_mul 0 7);
                             (4294967296, 4294967296, z_mul 4294967296 4294967296)])))).

Definition res_z_opp :=
  (z_opp,
   ltac2:(refine (eval_vm None
                    constr:([(0, z_opp 0);
                             (7, z_opp 7);
                             (-7, z_opp (-7));
                             (18446744073709551617, z_opp 18446744073709551617)])))).

Definition res_z_abs :=
  (z_abs,
   ltac2:(refine (eval_vm None
                    constr:([(0, z_abs 0);
                             (7, z_abs 7);
                             (-7, z_abs (-7));
                             (-18446744073709551617, z_abs (-18446744073709551617))])))).

Definition res_z_max :=
  (z_max,
   ltac2:(refine (eval_vm None
                    constr:([(3, 9, z_max 3 9);
                             (-9, 3, z_max (-9) 3);
                             (-3, -9, z_max (-3) (-9));
                             (4, 4, z_max 4 4)])))).

Definition res_z_min :=
  (z_min,
   ltac2:(refine (eval_vm None
                    constr:([(3, 9, z_min 3 9);
                             (-9, 3, z_min (-9) 3);
                             (-3, -9, z_min (-3) (-9));
                             (4, 4, z_min 4 4)])))).

Definition res_z_eqb :=
  (z_eqb,
   ltac2:(refine (eval_vm None
                    constr:([(3, 3, z_eqb 3 3);
                             (3, -3, z_eqb 3 (-3));
                             (0, 0, z_eqb 0 0);
                             (18446744073709551617, 18446744073709551617, z_eqb 18446744073709551617 18446744073709551617)])))).

Definition res_z_ltb :=
  (z_ltb,
   ltac2:(refine (eval_vm None
                    constr:([(3, 4, z_ltb 3 4);
                             (-4, -3, z_ltb (-4) (-3));
                             (-3, 3, z_ltb (-3) 3);
                             (3, 3, z_ltb 3 3)])))).

Definition res_z_leb :=
  (z_leb,
   ltac2:(refine (eval_vm None
                    constr:([(3, 3, z_leb 3 3);
                             (4, 3, z_leb 4 3);
                             (-3, -3, z_leb (-3) (-3));
                             (-3, -4, z_leb (-3) (-4))])))).

Definition res_z_gtb :=
  (z_gtb,
   ltac2:(refine (eval_vm None
                    constr:([(4, 3, z_gtb 4 3);
                             (-3, -4, z_gtb (-3) (-4));
                             (3, 3, z_gtb 3 3);
                             (-1, 1, z_gtb (-1) 1)])))).

Definition res_z_geb :=
  (z_geb,
   ltac2:(refine (eval_vm None
                    constr:([(3, 3, z_geb 3 3);
                             (3, 4, z_geb 3 4);
                             (-4, -4, z_geb (-4) (-4));
                             (1, -1, z_geb 1 (-1))])))).

Definition res_z_compare :=
  (z_compare,
   ltac2:(refine (eval_vm None
                    constr:([(3, 4, z_compare 3 4);
                             (4, 3, z_compare 4 3);
                             (5, 5, z_compare 5 5);
                             (-3, 3, z_compare (-3) 3);
                             (-3, -4, z_compare (-3) (-4))])))).

(* Floor division, including the division-by-zero convention. *)
Definition res_z_div :=
  (z_div,
   ltac2:(refine (eval_vm None
                    constr:([(7, 2, z_div 7 2);
                             (-7, 2, z_div (-7) 2);
                             (7, (-2), z_div 7 (-2));
                             (-7, (-2), z_div (-7) (-2));
                             (-1, 4, z_div (-1) 4);
                             (0, 5, z_div 0 5);
                             (5, 0, z_div 5 0);
                             (0, 0, z_div 0 0);
                             (18446744073709551617, 2, z_div 18446744073709551617 2)])))).

Definition res_z_modulo :=
  (z_modulo,
   ltac2:(refine (eval_vm None
                    constr:([(7, 2, z_modulo 7 2);
                             (-7, 2, z_modulo (-7) 2);
                             (7, (-2), z_modulo 7 (-2));
                             (-7, (-2), z_modulo (-7) (-2));
                             (-1, 4, z_modulo (-1) 4);
                             (0, 5, z_modulo 0 5);
                             (5, 0, z_modulo 5 0);
                             (0, 0, z_modulo 0 0)])))).

(* Truncated division. *)
Definition res_z_quot :=
  (z_quot,
   ltac2:(refine (eval_vm None
                    constr:([(7, 2, z_quot 7 2);
                             (-7, 2, z_quot (-7) 2);
                             (7, (-2), z_quot 7 (-2));
                             (-7, (-2), z_quot (-7) (-2));
                             (0, 5, z_quot 0 5);
                             (5, 0, z_quot 5 0);
                             (0, 0, z_quot 0 0)])))).

Definition res_z_rem :=
  (z_rem,
   ltac2:(refine (eval_vm None
                    constr:([(7, 2, z_rem 7 2);
                             (-7, 2, z_rem (-7) 2);
                             (7, (-2), z_rem 7 (-2));
                             (-7, (-2), z_rem (-7) (-2));
                             (0, 5, z_rem 0 5);
                             (5, 0, z_rem 5 0);
                             (0, 0, z_rem 0 0)])))).

(* Two's complement bitwise operations, with negative operands. *)
Definition res_z_land :=
  (z_land,
   ltac2:(refine (eval_vm None
                    constr:([(12, 10, z_land 12 10);
                             (-6, 3, z_land (-6) 3);
                             (-6, (-10), z_land (-6) (-10));
                             (0, -5, z_land 0 (-5));
                             (18446744073709551617, 255, z_land 18446744073709551617 255)])))).

Definition res_z_lor :=
  (z_lor,
   ltac2:(refine (eval_vm None
                    constr:([(12, 10, z_lor 12 10);
                             (-6, 3, z_lor (-6) 3);
                             (-6, (-10), z_lor (-6) (-10));
                             (0, -5, z_lor 0 (-5))])))).

Definition res_z_lxor :=
  (z_lxor,
   ltac2:(refine (eval_vm None
                    constr:([(12, 10, z_lxor 12 10);
                             (-6, 3, z_lxor (-6) 3);
                             (-6, (-10), z_lxor (-6) (-10));
                             (0, -5, z_lxor 0 (-5))])))).

Definition res_z_lnot :=
  (z_lnot,
   ltac2:(refine (eval_vm None
                    constr:([(0, z_lnot 0);
                             (5, z_lnot 5);
                             (-1, z_lnot (-1));
                             (-6, z_lnot (-6))])))).

(* Shifts: negative shift counts shift the opposite way, shifting a
   negative number right rounds toward minus infinity. *)
Definition res_z_shiftl :=
  (z_shiftl,
   ltac2:(refine (eval_vm None
                    constr:([(3, 2, z_shiftl 3 2);
                             (-5, 2, z_shiftl (-5) 2);
                             (3, (-2), z_shiftl 3 (-2));
                             (5, (-1), z_shiftl 5 (-1));
                             (0, 7, z_shiftl 0 7);
                             (1, 64, z_shiftl 1 64);
                             (18446744073709551617, 1, z_shiftl 18446744073709551617 1)])))).

Definition res_z_shiftr :=
  (z_shiftr,
   ltac2:(refine (eval_vm None
                    constr:([(5, 1, z_shiftr 5 1);
                             (-5, 1, z_shiftr (-5) 1);
                             (-5, 2, z_shiftr (-5) 2);
                             (5, 10, z_shiftr 5 10);
                             (3, (-1), z_shiftr 3 (-1));
                             (-3, (-1), z_shiftr (-3) (-1));
                             (0, 5, z_shiftr 0 5);
                             (18446744073709551617, 64, z_shiftr 18446744073709551617 64)])))).

Definition res_z_even :=
  (z_even,
   ltac2:(refine (eval_vm None
                    constr:([(0, z_even 0);
                             (1, z_even 1);
                             (-1, z_even (-1));
                             (-2, z_even (-2));
                             (18446744073709551616, z_even 18446744073709551616)])))).

Definition res_z_odd :=
  (z_odd,
   ltac2:(refine (eval_vm None
                    constr:([(0, z_odd 0);
                             (1, z_odd 1);
                             (-1, z_odd (-1));
                             (-2, z_odd (-2));
                             (18446744073709551617, z_odd 18446744073709551617)])))).

Definition res_z_pos :=
  (z_pos,
   ltac2:(refine (eval_vm None
                    constr:([(1%positive, z_pos 1%positive);
                             (3%positive, z_pos 3%positive);
                             (9%positive, z_pos 9%positive)])))).

Definition res_z_neg :=
  (z_neg,
   ltac2:(refine (eval_vm None
                    constr:([(1%positive, z_neg 1%positive);
                             (3%positive, z_neg 3%positive);
                             (9%positive, z_neg 9%positive)])))).

Definition res_z_of_nat :=
  (z_of_nat,
   ltac2:(refine (eval_vm None
                    constr:([(0%nat, z_of_nat 0%nat);
                             (5%nat, z_of_nat 5%nat);
                             (1000%nat, z_of_nat 1000%nat)])))).

Definition res_z_to_nat :=
  (z_to_nat,
   ltac2:(refine (eval_vm None
                    constr:([(0, z_to_nat 0);
                             (7, z_to_nat 7);
                             (-7, z_to_nat (-7));
                             (1000, z_to_nat 1000)])))).

Definition res_z_to_pos :=
  (z_to_pos,
   ltac2:(refine (eval_vm None
                    constr:([(1, z_to_pos 1);
                             (3, z_to_pos 3);
                             (0, z_to_pos 0);
                             (-5, z_to_pos (-5))])))).

Definition res_pos_add :=
  (pos_add,
   ltac2:(refine (eval_vm None
                    constr:([(1%positive, 2%positive, pos_add 1%positive 2%positive);
                             (3%positive, 5%positive, pos_add 3%positive 5%positive)])))).

Definition res_pos_xO :=
  (pos_xO,
   ltac2:(refine (eval_vm None
                    constr:([(1%positive, pos_xO 1%positive); (3%positive, pos_xO 3%positive)])))).

Definition res_pos_xI :=
  (pos_xI,
   ltac2:(refine (eval_vm None
                    constr:([(1%positive, pos_xI 1%positive); (3%positive, pos_xI 3%positive)])))).

Definition res_pos_sub :=
  (pos_sub,
   ltac2:(refine (eval_vm None
                    constr:([(5%positive, 3%positive, pos_sub 5%positive 3%positive);
                             (3%positive, 5%positive, pos_sub 3%positive 5%positive);
                             (3%positive, 3%positive, pos_sub 3%positive 3%positive);
                             (1%positive, 1%positive, pos_sub 1%positive 1%positive)])))).

Definition res_pos_succ :=
  (pos_succ,
   ltac2:(refine (eval_vm None
                    constr:([(1%positive, pos_succ 1%positive);
                             (3%positive, pos_succ 3%positive)])))).

Definition res_pos_pred :=
  (pos_pred,
   ltac2:(refine (eval_vm None
                    constr:([(1%positive, pos_pred 1%positive);
                             (2%positive, pos_pred 2%positive);
                             (3%positive, pos_pred 3%positive);
                             (9%positive, pos_pred 9%positive)])))).

Definition res_pos_mul :=
  (pos_mul,
   ltac2:(refine (eval_vm None
                    constr:([(1%positive, 3%positive, pos_mul 1%positive 3%positive);
                             (3%positive, 5%positive, pos_mul 3%positive 5%positive)])))).

Definition res_pos_min :=
  (pos_min,
   ltac2:(refine (eval_vm None
                    constr:([(3%positive, 9%positive, pos_min 3%positive 9%positive);
                             (9%positive, 3%positive, pos_min 9%positive 3%positive)])))).

Definition res_pos_max :=
  (pos_max,
   ltac2:(refine (eval_vm None
                    constr:([(3%positive, 9%positive, pos_max 3%positive 9%positive);
                             (9%positive, 3%positive, pos_max 9%positive 3%positive)])))).

Definition res_pos_compare :=
  (pos_compare,
   ltac2:(refine (eval_vm None
                    constr:([(3%positive, 4%positive, pos_compare 3%positive 4%positive);
                             (4%positive, 3%positive, pos_compare 4%positive 3%positive);
                             (5%positive, 5%positive, pos_compare 5%positive 5%positive)])))).

Definition res_pos_eqb :=
  (pos_eqb,
   ltac2:(refine (eval_vm None
                    constr:([(3%positive, 3%positive, pos_eqb 3%positive 3%positive);
                             (3%positive, 4%positive, pos_eqb 3%positive 4%positive);
                             (1%positive, 1%positive, pos_eqb 1%positive 1%positive)])))).

Definition res_pos_ltb :=
  (pos_ltb,
   ltac2:(refine (eval_vm None
                    constr:([(3%positive, 4%positive, pos_ltb 3%positive 4%positive);
                             (4%positive, 3%positive, pos_ltb 4%positive 3%positive);
                             (3%positive, 3%positive, pos_ltb 3%positive 3%positive)])))).

Definition res_pos_leb :=
  (pos_leb,
   ltac2:(refine (eval_vm None
                    constr:([(3%positive, 3%positive, pos_leb 3%positive 3%positive);
                             (4%positive, 3%positive, pos_leb 4%positive 3%positive);
                             (3%positive, 4%positive, pos_leb 3%positive 4%positive)])))).

Definition res_pos_to_nat :=
  (pos_to_nat,
   ltac2:(refine (eval_vm None
                    constr:([(1%positive, pos_to_nat 1%positive);
                             (3%positive, pos_to_nat 3%positive);
                             (9%positive, pos_to_nat 9%positive)])))).

Definition res_pos_of_succ_nat :=
  (pos_of_succ_nat,
   ltac2:(refine (eval_vm None
                    constr:([(0%nat, pos_of_succ_nat 0%nat);
                             (1%nat, pos_of_succ_nat 1%nat);
                             (5%nat, pos_of_succ_nat 5%nat)])))).

(** ** Safe divisions

    The safe variants take a proof that the divisor is nonzero; the
    proof is erased, so the extracted call is the plain BIF.  [zneq0]
    builds the witness from the decidable equality by computation. *)

Definition zneq0 (b : Z) (H : (b =? 0)%Z = false) : (b <> 0)%Z :=
  proj1 (Z.eqb_neq b 0%Z) H.

(* Wrappers for the theory-level safe divisions (they are custom
   constants, so only their call sites materialize). *)
Definition nat_div_safe (a b : nat) (H : (b <> 0)%nat) : nat :=
  erlang.nat_div_safe a b H.

Definition nat_modulo_safe (a b : nat) (H : (b <> 0)%nat) : nat :=
  erlang.nat_modulo_safe a b H.

Definition quot_safe (a b : Z) (H : (b <> 0)%Z) : Z :=
  erlang.quot_safe a b H.

Definition rem_safe (a b : Z) (H : (b <> 0)%Z) : Z :=
  erlang.rem_safe a b H.

Definition res_nat_div_safe :=
  (nat_div_safe,
   ltac2:(refine (eval_vm None
                    constr:([(7%nat, 2%nat, nat_div_safe 7%nat 2%nat (Nat.neq_succ_0 1));
                             (0%nat, 5%nat, nat_div_safe 0%nat 5%nat (Nat.neq_succ_0 4));
                             (10%nat, 3%nat, nat_div_safe 10%nat 3%nat (Nat.neq_succ_0 2))])))).

Definition res_nat_modulo_safe :=
  (nat_modulo_safe,
   ltac2:(refine (eval_vm None
                    constr:([(7%nat, 2%nat, nat_modulo_safe 7%nat 2%nat (Nat.neq_succ_0 1));
                             (10%nat, 3%nat, nat_modulo_safe 10%nat 3%nat (Nat.neq_succ_0 2));
                             (5%nat, 4%nat, nat_modulo_safe 5%nat 4%nat (Nat.neq_succ_0 3))])))).

Definition res_quot_safe :=
  (quot_safe,
   ltac2:(refine (eval_vm None
                    constr:([(7, 2, quot_safe 7 2 (zneq0 2 eq_refl));
                             (-7, 2, quot_safe (-7) 2 (zneq0 2 eq_refl));
                             (7, (-2), quot_safe 7 (-2) (zneq0 (-2) eq_refl));
                             (-7, (-2), quot_safe (-7) (-2) (zneq0 (-2) eq_refl));
                             (0, 5, quot_safe 0 5 (zneq0 5 eq_refl));
                             (18446744073709551617, 1000, quot_safe 18446744073709551617 1000 (zneq0 1000 eq_refl))])))).

Definition res_rem_safe :=
  (rem_safe,
   ltac2:(refine (eval_vm None
                    constr:([(7, 2, rem_safe 7 2 (zneq0 2 eq_refl));
                             (-7, 2, rem_safe (-7) 2 (zneq0 2 eq_refl));
                             (7, (-2), rem_safe 7 (-2) (zneq0 (-2) eq_refl));
                             (-7, (-2), rem_safe (-7) (-2) (zneq0 (-2) eq_refl));
                             (18446744073709551617, 1000, rem_safe 18446744073709551617 1000 (zneq0 1000 eq_refl))])))).

Close Scope Z_scope.
