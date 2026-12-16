(** * Edge-case suite for the Erlang extraction

    Every function [f] below comes with an oracle [res_f], pairing the
    function under test with a table of entries:

    Definition f_cases := Eval vm_compute in oracle (uncurry f) [(a1, b1); ...].
    Definition res_f := (f, f_cases).

    [oracle] pairs every tuple of arguments with the result of the
    function on it, and [vm_compute] bakes the ground truth, computed
    by Rocq itself, into the table.  The function under test stays out
    of the [Eval], which would otherwise unfold it into its body.  The
    Erlang side of the test-suite (see
    [test/theories_extraction/test/edge_cases_tests.erl]) runs every
    [res_] function of the extracted module, applies the function under
    test to the extracted arguments and compares the outcome with the
    table, catching translation bugs differentially.  The arity of the
    function under test tells where the arguments end in an entry. *)

From rocq_on_beam_theories Require Import erlang.
From Stdlib Require Import List ZArith.
Import ListNotations.

(** [oracle f args] pairs every element of [args] with the result of
    [f] on it; [uncurry] lets a function of several arguments be
    applied to a tuple of arguments. *)

Definition oracle {A B : Type} (f : A -> B) (args : list A) : list (A * B) :=
  map (fun a => (a, f a)) args.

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
(* The result of [eq_dec] depends on its arguments, so the oracle
   goes through a boolean. *)
Definition n_eq_dec (a b : nat) : bool :=
  if Nat.eq_dec a b then true else false.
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

(* A [let]-bound fixpoint, used twice (regression test: inside it, the
   recursive call and the enclosing variables were off by one). *)
Definition n_let_fix (n k : nat) : nat * nat :=
  let v := k + 1 in
  let fix addv (a b : nat) : nat :=
    match a with
    | O => b + v
    | S a' => addv a' (S b)
    end in
  (addv n 0, addv n k).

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

Definition h_add100 (a b c : nat) := a * 100 + b * 10 + c.

(* A let-bound partial application, itself applied to only part of its
   arguments (regression test: its arity was taken to be the number of
   arguments applied, so the call raised [badarity]). *)
Definition h_let_partial (a b : nat) : nat * nat :=
  let f := h_add100 a in
  (h_apply_twice (f b) 5, f b 1).

(* Closure selected by a [match], then called (regression test: the
   call was translated into a branch-bound variable). *)
(* Definition h_match_call (o : option (nat -> nat)) (x : nat) : nat :=
  let g := match o with
            | Some f => f
            | None => fun y => y + 1
            end in
  g x.*)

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
Definition z_eq_dec (a b : Z) : bool :=
  if Z.eq_dec a b then true else false.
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
Definition pos_eq_dec (a b : positive) : bool :=
  if Pos.eq_dec a b then true else false.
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

Definition n_add_cases := Eval vm_compute in oracle (uncurry n_add) [(1, 2); (0, 5); (7, 8)].
Definition res_n_add := (n_add, n_add_cases).

Definition n_sub_cases := Eval vm_compute in oracle (uncurry n_sub) [(3, 1); (1, 5); (0, 0)].
Definition res_n_sub := (n_sub, n_sub_cases).

Definition n_mul_cases := Eval vm_compute in oracle (uncurry n_mul) [(3, 4); (0, 9); (7, 6)].
Definition res_n_mul := (n_mul, n_mul_cases).

Definition n_div_cases := Eval vm_compute in oracle (uncurry n_div) [(7, 2); (0, 3); (9, 3)].
Definition res_n_div := (n_div, n_div_cases).

Definition n_mod_cases := Eval vm_compute in oracle (uncurry n_mod) [(7, 2); (9, 3); (5, 4)].
Definition res_n_mod := (n_mod, n_mod_cases).

Definition n_max_cases := Eval vm_compute in oracle (uncurry n_max) [(3, 9); (9, 3); (4, 4)].
Definition res_n_max := (n_max, n_max_cases).

Definition n_min_cases := Eval vm_compute in oracle (uncurry n_min) [(3, 9); (9, 3); (4, 4)].
Definition res_n_min := (n_min, n_min_cases).

Definition n_eqb_cases := Eval vm_compute in oracle (uncurry n_eqb) [(3, 3); (3, 4); (0, 0)].
Definition res_n_eqb := (n_eqb, n_eqb_cases).

Definition n_ltb_cases := Eval vm_compute in oracle (uncurry n_ltb) [(3, 4); (4, 3); (3, 3)].
Definition res_n_ltb := (n_ltb, n_ltb_cases).

Definition n_compare_cases :=
  Eval vm_compute in
    oracle (uncurry n_compare)
      [(3, 4); (4, 3); (5, 5)].
Definition res_n_compare := (n_compare, n_compare_cases).

Definition n_eq_dec_cases :=
  Eval vm_compute in
    oracle (uncurry n_eq_dec) [(0, 0); (7, 7); (3, 4); (1234, 4321); (100000, 100000)].
Definition res_n_eq_dec := (n_eq_dec, n_eq_dec_cases).

Definition n_shiftl_cases :=
  Eval vm_compute in
    oracle (uncurry n_shiftl)
      [(3, 2); (0, 5); (5, 0); (1, 10)].
Definition res_n_shiftl := (n_shiftl, n_shiftl_cases).

Definition n_shiftr_cases :=
  Eval vm_compute in
    oracle (uncurry n_shiftr)
      [(5, 1); (5, 10); (0, 3); (1024, 3)].
Definition res_n_shiftr := (n_shiftr, n_shiftr_cases).

Definition n_modulo_cases :=
  Eval vm_compute in
    oracle (uncurry n_modulo)
      [(7, 2); (9, 3); (5, 4); (5, 0); (0, 3)].
Definition res_n_modulo := (n_modulo, n_modulo_cases).

Definition n_sum_upto_cases := Eval vm_compute in oracle n_sum_upto [0; 1; 10; 100].
Definition res_n_sum_upto := (n_sum_upto, n_sum_upto_cases).

Definition n_ack_cases := Eval vm_compute in oracle (uncurry n_ack) [(1, 1); (2, 2); (3, 3)].
Definition res_n_ack := (n_ack, n_ack_cases).

Definition n_let_fix_cases :=
  Eval vm_compute in
    oracle (uncurry n_let_fix) [(3, 4); (0, 0); (2, 0); (0, 5)].
Definition res_n_let_fix := (n_let_fix, n_let_fix_cases).

Definition l_map_dbl_cases := Eval vm_compute in oracle l_map_dbl [[]; [1]; [1; 2; 3]].
Definition res_l_map_dbl := (l_map_dbl, l_map_dbl_cases).

Definition l_len_cases := Eval vm_compute in oracle l_len [[]; [4]; [1; 2; 3]].
Definition res_l_len := (l_len, l_len_cases).

Definition l_append_cases :=
  Eval vm_compute in
    oracle (uncurry l_append)
      [([], [9]); ([1; 2], [3; 4])].
Definition res_l_append := (l_append, l_append_cases).

Definition l_rev_via_fold_cases := Eval vm_compute in oracle l_rev_via_fold [[]; [1; 2; 3]].
Definition res_l_rev_via_fold := (l_rev_via_fold, l_rev_via_fold_cases).

Definition l_map_std_cases := Eval vm_compute in oracle l_map_std [[]; [1; 2; 3]].
Definition res_l_map_std := (l_map_std, l_map_std_cases).

Definition l_rev_cases := Eval vm_compute in oracle l_rev [[]; [1]; [1; 2; 3; 4; 5]].
Definition res_l_rev := (l_rev, l_rev_cases).

Definition l_rev'_cases := Eval vm_compute in oracle l_rev' [[]; [1]; [1; 2; 3; 4; 5]].
Definition res_l_rev' := (l_rev', l_rev'_cases).

Definition l_length_std_cases := Eval vm_compute in oracle l_length_std [[]; [7; 8]].
Definition res_l_length_std := (l_length_std, l_length_std_cases).

Definition l_nth_cases :=
  Eval vm_compute in
    oracle (uncurry (uncurry l_nth))
      [(99, [], 0); (99, [5; 6; 7], 2); (99, [5], 5)].
Definition res_l_nth := (l_nth, l_nth_cases).

Definition o_find_cases :=
  Eval vm_compute in
    oracle (uncurry o_find)
      [(h_gt10, []); (h_gt10, [3; 11; 12]); (h_gt10, [3])].
Definition res_o_find := (o_find, o_find_cases).

Definition o_get_or_cases := Eval vm_compute in oracle (uncurry o_get_or) [(5, None); (5, Some 8)].
Definition res_o_get_or := (o_get_or, o_get_or_cases).

Definition p_fst_cases := Eval vm_compute in oracle (@p_fst nat nat) [(1, 2)].
Definition res_p_fst := (@p_fst nat nat, p_fst_cases).

Definition p_swap_cases := Eval vm_compute in oracle (@p_swap nat nat) [(1, 2)].
Definition res_p_swap := (@p_swap nat nat, p_swap_cases).

Definition b_ops_cases :=
  Eval vm_compute in
    oracle (uncurry b_ops)
      [(true, true); (false, true); (true, false); (false, false)].
Definition res_b_ops := (b_ops, b_ops_cases).

Definition z_class_cases :=
  Eval vm_compute in
    oracle z_class
      [0%Z; 5%Z; (-7)%Z; 18446744073709551617%Z].
Definition res_z_class := (z_class, z_class_cases).

Definition z_neg_lit_cases := Eval vm_compute in oracle z_neg_lit [tt].
Definition res_z_neg_lit := (z_neg_lit, z_neg_lit_cases).

Definition z_pos_lit_cases := Eval vm_compute in oracle z_pos_lit [tt].
Definition res_z_pos_lit := (z_pos_lit, z_pos_lit_cases).

Definition h_apply_twice_cases :=
  Eval vm_compute in
    oracle (uncurry h_apply_twice)
      [(h_sqr, 3); (h_add1, 2)].
Definition res_h_apply_twice := (h_apply_twice, h_apply_twice_cases).

Definition h_compose_cases :=
  Eval vm_compute in
    oracle (uncurry (uncurry h_compose))
      [(h_add1, h_dbl, 3); (h_dbl, h_add1, 5)].
Definition res_h_compose := (h_compose, h_compose_cases).

Definition h_call2_cases := Eval vm_compute in oracle (uncurry (uncurry h_call2)) [(h_add10, 1, 2)].
Definition res_h_call2 := (h_call2, h_call2_cases).

Definition h_partial_in_body_cases := Eval vm_compute in oracle h_partial_in_body [0; 4].
Definition res_h_partial_in_body := (h_partial_in_body, h_partial_in_body_cases).

Definition h_partial_call_cases := Eval vm_compute in oracle h_partial_call [0; 4].
Definition res_h_partial_call := (h_partial_call, h_partial_call_cases).
Definition h_let_partial_cases :=
  Eval vm_compute in
    oracle (uncurry h_let_partial) [(1, 2); (3, 4); (0, 0); (2, 0)].
Definition res_h_let_partial := (h_let_partial, h_let_partial_cases).

(*
Definition h_match_call_cases :=
  Eval vm_compute in
    oracle (uncurry h_match_call)
      [(Some h_dbl, 3); (None, 3)].
Definition res_h_match_call := (h_match_call, h_match_call_cases).
*)

Definition mf_even_cases := Eval vm_compute in oracle mf_even [0; 1; 2; 7].
Definition res_mf_even := (mf_even, mf_even_cases).

Definition pat_deep_s_cases := Eval vm_compute in oracle pat_deep_s [0; 1; 2; 5].
Definition res_pat_deep_s := (pat_deep_s, pat_deep_s_cases).

Definition pat_cons_cons_cases := Eval vm_compute in oracle pat_cons_cons [[]; [1]; [1; 2; 3]].
Definition res_pat_cons_cons := (pat_cons_cons, pat_cons_cons_cases).

Definition pat_deep_pair_cases := Eval vm_compute in oracle pat_deep_pair [((1, 2), 3)].
Definition res_pat_deep_pair := (pat_deep_pair, pat_deep_pair_cases).

Definition pat_opt_deep_cases :=
  Eval vm_compute in
    oracle pat_opt_deep
      [None; Some None; Some (Some 42)].
Definition res_pat_opt_deep := (pat_opt_deep, pat_opt_deep_cases).

Definition ec_add_cases := Eval vm_compute in oracle (uncurry ec_add) [(1, 2); (0, 5)].
Definition res_ec_add := (ec_add, ec_add_cases).

Definition ec_caller_cases := Eval vm_compute in oracle ec_caller [0; 4].
Definition res_ec_caller := (ec_caller, ec_caller_cases).

Definition ec_val_cases := Eval vm_compute in oracle (uncurry ec_val) [(1, 2); (10, 20)].
Definition res_ec_val := (ec_val, ec_val_cases).

Definition mk_cases := Eval vm_compute in oracle (uncurry mk) [(1, 2); (7, 9)].
Definition res_mk := (mk, mk_cases).

Definition tm_cases := Eval vm_compute in oracle tm [mk 1 2; mk 7 9; twoUnit].
Definition res_tm := (tm, tm_cases).

(** ** Z and positive oracle tables

    The [Z_scope] is open so that the bare literals in the tables
    elaborate as [Z] rather than [nat]; the few [nat] arguments are
    annotated explicitly. *)

Open Scope Z_scope.

Definition z_add_cases :=
  Eval vm_compute in
    oracle (uncurry z_add)
      [(5, 3); (-5, 3); (-5, -3); (0, 0); (18446744073709551617, -1)].
Definition res_z_add := (z_add, z_add_cases).

Definition z_sub_cases :=
  Eval vm_compute in
    oracle (uncurry z_sub)
      [(5, 3); (3, 5); (-3, -5); (0, 0)].
Definition res_z_sub := (z_sub, z_sub_cases).

Definition z_mul_cases :=
  Eval vm_compute in
    oracle (uncurry z_mul)
      [(5, 3); (-5, 3); (-5, -3); (0, 7); (4294967296, 4294967296)].
Definition res_z_mul := (z_mul, z_mul_cases).

Definition z_opp_cases := Eval vm_compute in oracle z_opp [0; 7; -7; 18446744073709551617].
Definition res_z_opp := (z_opp, z_opp_cases).

Definition z_abs_cases := Eval vm_compute in oracle z_abs [0; 7; -7; -18446744073709551617].
Definition res_z_abs := (z_abs, z_abs_cases).

Definition z_max_cases :=
  Eval vm_compute in
    oracle (uncurry z_max)
      [(3, 9); (-9, 3); (-3, -9); (4, 4)].
Definition res_z_max := (z_max, z_max_cases).

Definition z_min_cases :=
  Eval vm_compute in
    oracle (uncurry z_min)
      [(3, 9); (-9, 3); (-3, -9); (4, 4)].
Definition res_z_min := (z_min, z_min_cases).

Definition z_eqb_cases :=
  Eval vm_compute in
    oracle (uncurry z_eqb)
      [(3, 3); (3, -3); (0, 0); (18446744073709551617, 18446744073709551617)].
Definition res_z_eqb := (z_eqb, z_eqb_cases).

Definition z_ltb_cases :=
  Eval vm_compute in
    oracle (uncurry z_ltb)
      [(3, 4); (-4, -3); (-3, 3); (3, 3)].
Definition res_z_ltb := (z_ltb, z_ltb_cases).

Definition z_leb_cases :=
  Eval vm_compute in
    oracle (uncurry z_leb)
      [(3, 3); (4, 3); (-3, -3); (-3, -4)].
Definition res_z_leb := (z_leb, z_leb_cases).

Definition z_gtb_cases :=
  Eval vm_compute in
    oracle (uncurry z_gtb)
      [(4, 3); (-3, -4); (3, 3); (-1, 1)].
Definition res_z_gtb := (z_gtb, z_gtb_cases).

Definition z_geb_cases :=
  Eval vm_compute in
    oracle (uncurry z_geb)
      [(3, 3); (3, 4); (-4, -4); (1, -1)].
Definition res_z_geb := (z_geb, z_geb_cases).

Definition z_compare_cases :=
  Eval vm_compute in
    oracle (uncurry z_compare)
      [(3, 4); (4, 3); (5, 5); (-3, 3); (-3, -4)].
Definition res_z_compare := (z_compare, z_compare_cases).

Definition z_eq_dec_cases :=
  Eval vm_compute in
    oracle (uncurry z_eq_dec)
      [(0, 0); (-1, -1); (1, -1); (-7, 7); (18446744073709551617, 18446744073709551617);
       (18446744073709551617, 18446744073709551616)].
Definition res_z_eq_dec := (z_eq_dec, z_eq_dec_cases).

(* Floor division, including the division-by-zero convention. *)
Definition z_div_cases :=
  Eval vm_compute in
    oracle (uncurry z_div)
      [(7, 2); (-7, 2); (7, (-2)); (-7, (-2)); (-1, 4); (0, 5); (5, 0); (0, 0);
       (18446744073709551617, 2)].
Definition res_z_div := (z_div, z_div_cases).

Definition z_modulo_cases :=
  Eval vm_compute in
    oracle (uncurry z_modulo)
      [(7, 2); (-7, 2); (7, (-2)); (-7, (-2)); (-1, 4); (0, 5); (5, 0); (0, 0)].
Definition res_z_modulo := (z_modulo, z_modulo_cases).

(* Truncated division. *)
Definition z_quot_cases :=
  Eval vm_compute in
    oracle (uncurry z_quot)
      [(7, 2); (-7, 2); (7, (-2)); (-7, (-2)); (0, 5); (5, 0); (0, 0)].
Definition res_z_quot := (z_quot, z_quot_cases).

Definition z_rem_cases :=
  Eval vm_compute in
    oracle (uncurry z_rem)
      [(7, 2); (-7, 2); (7, (-2)); (-7, (-2)); (0, 5); (5, 0); (0, 0)].
Definition res_z_rem := (z_rem, z_rem_cases).

(* Two's complement bitwise operations, with negative operands. *)
Definition z_land_cases :=
  Eval vm_compute in
    oracle (uncurry z_land)
      [(12, 10); (-6, 3); (-6, (-10)); (0, -5); (18446744073709551617, 255)].
Definition res_z_land := (z_land, z_land_cases).

Definition z_lor_cases :=
  Eval vm_compute in
    oracle (uncurry z_lor)
      [(12, 10); (-6, 3); (-6, (-10)); (0, -5)].
Definition res_z_lor := (z_lor, z_lor_cases).

Definition z_lxor_cases :=
  Eval vm_compute in
    oracle (uncurry z_lxor)
      [(12, 10); (-6, 3); (-6, (-10)); (0, -5)].
Definition res_z_lxor := (z_lxor, z_lxor_cases).

Definition z_lnot_cases := Eval vm_compute in oracle z_lnot [0; 5; -1; -6].
Definition res_z_lnot := (z_lnot, z_lnot_cases).

(* Shifts: negative shift counts shift the opposite way, shifting a
   negative number right rounds toward minus infinity. *)
Definition z_shiftl_cases :=
  Eval vm_compute in
    oracle (uncurry z_shiftl)
      [(3, 2); (-5, 2); (3, (-2)); (5, (-1)); (0, 7); (1, 64); (18446744073709551617, 1)].
Definition res_z_shiftl := (z_shiftl, z_shiftl_cases).

Definition z_shiftr_cases :=
  Eval vm_compute in
    oracle (uncurry z_shiftr)
      [(5, 1); (-5, 1); (-5, 2); (5, 10); (3, (-1)); (-3, (-1)); (0, 5);
       (18446744073709551617, 64)].
Definition res_z_shiftr := (z_shiftr, z_shiftr_cases).

Definition z_even_cases := Eval vm_compute in oracle z_even [0; 1; -1; -2; 18446744073709551616].
Definition res_z_even := (z_even, z_even_cases).

Definition z_odd_cases := Eval vm_compute in oracle z_odd [0; 1; -1; -2; 18446744073709551617].
Definition res_z_odd := (z_odd, z_odd_cases).

Definition z_pos_cases := Eval vm_compute in oracle z_pos [1%positive; 3%positive; 9%positive].
Definition res_z_pos := (z_pos, z_pos_cases).

Definition z_neg_cases := Eval vm_compute in oracle z_neg [1%positive; 3%positive; 9%positive].
Definition res_z_neg := (z_neg, z_neg_cases).

Definition z_of_nat_cases := Eval vm_compute in oracle z_of_nat [0%nat; 5%nat; 1000%nat].
Definition res_z_of_nat := (z_of_nat, z_of_nat_cases).

Definition z_to_nat_cases := Eval vm_compute in oracle z_to_nat [0; 7; -7; 1000].
Definition res_z_to_nat := (z_to_nat, z_to_nat_cases).

Definition z_to_pos_cases := Eval vm_compute in oracle z_to_pos [1; 3; 0; -5].
Definition res_z_to_pos := (z_to_pos, z_to_pos_cases).

Definition pos_add_cases :=
  Eval vm_compute in
    oracle (uncurry pos_add)
      [(1%positive, 2%positive); (3%positive, 5%positive)].
Definition res_pos_add := (pos_add, pos_add_cases).

Definition pos_xO_cases := Eval vm_compute in oracle pos_xO [1%positive; 3%positive].
Definition res_pos_xO := (pos_xO, pos_xO_cases).

Definition pos_xI_cases := Eval vm_compute in oracle pos_xI [1%positive; 3%positive].
Definition res_pos_xI := (pos_xI, pos_xI_cases).

Definition pos_sub_cases :=
  Eval vm_compute in
    oracle (uncurry pos_sub)
      [(5%positive, 3%positive); (3%positive, 5%positive); (3%positive, 3%positive);
       (1%positive, 1%positive)].
Definition res_pos_sub := (pos_sub, pos_sub_cases).

Definition pos_succ_cases := Eval vm_compute in oracle pos_succ [1%positive; 3%positive].
Definition res_pos_succ := (pos_succ, pos_succ_cases).

Definition pos_pred_cases :=
  Eval vm_compute in
    oracle pos_pred
      [1%positive; 2%positive; 3%positive; 9%positive].
Definition res_pos_pred := (pos_pred, pos_pred_cases).

Definition pos_mul_cases :=
  Eval vm_compute in
    oracle (uncurry pos_mul)
      [(1%positive, 3%positive); (3%positive, 5%positive)].
Definition res_pos_mul := (pos_mul, pos_mul_cases).

Definition pos_min_cases :=
  Eval vm_compute in
    oracle (uncurry pos_min)
      [(3%positive, 9%positive); (9%positive, 3%positive)].
Definition res_pos_min := (pos_min, pos_min_cases).

Definition pos_max_cases :=
  Eval vm_compute in
    oracle (uncurry pos_max)
      [(3%positive, 9%positive); (9%positive, 3%positive)].
Definition res_pos_max := (pos_max, pos_max_cases).

Definition pos_compare_cases :=
  Eval vm_compute in
    oracle (uncurry pos_compare)
      [(3%positive, 4%positive); (4%positive, 3%positive); (5%positive, 5%positive)].
Definition res_pos_compare := (pos_compare, pos_compare_cases).

Definition pos_eqb_cases :=
  Eval vm_compute in
    oracle (uncurry pos_eqb)
      [(3%positive, 3%positive); (3%positive, 4%positive); (1%positive, 1%positive)].
Definition res_pos_eqb := (pos_eqb, pos_eqb_cases).

Definition pos_eq_dec_cases :=
  Eval vm_compute in
    oracle (uncurry pos_eq_dec) [(1%positive, 1%positive); (3%positive, 3%positive); (3%positive, 5%positive)].
Definition res_pos_eq_dec := (pos_eq_dec, pos_eq_dec_cases).

Definition pos_ltb_cases :=
  Eval vm_compute in
    oracle (uncurry pos_ltb)
      [(3%positive, 4%positive); (4%positive, 3%positive); (3%positive, 3%positive)].
Definition res_pos_ltb := (pos_ltb, pos_ltb_cases).

Definition pos_leb_cases :=
  Eval vm_compute in
    oracle (uncurry pos_leb)
      [(3%positive, 3%positive); (4%positive, 3%positive); (3%positive, 4%positive)].
Definition res_pos_leb := (pos_leb, pos_leb_cases).

Definition pos_to_nat_cases :=
  Eval vm_compute in
    oracle pos_to_nat
      [1%positive; 3%positive; 9%positive].
Definition res_pos_to_nat := (pos_to_nat, pos_to_nat_cases).

Definition pos_of_succ_nat_cases := Eval vm_compute in oracle pos_of_succ_nat [0%nat; 1%nat; 5%nat].
Definition res_pos_of_succ_nat := (pos_of_succ_nat, pos_of_succ_nat_cases).

(** ** Safe divisions

    The safe variants take a proof that the divisor is nonzero; the
    proof is erased, so the extracted call is the plain BIF.  To fit
    the [oracle] pattern, the wrappers below decide the proof with
    [Nat.eq_dec] / [Z.eq_dec] and return [0] for a zero divisor (no
    case uses one). *)

(* Wrappers for the theory-level safe divisions (they are custom
   constants, so only their call sites materialize). *)
Definition nat_div_safe (a b : nat) : nat :=
  match Nat.eq_dec b 0 with
  | left _ => 0
  | right H => erlang.nat_div_safe a b H
  end.

Definition nat_modulo_safe (a b : nat) : nat :=
  match Nat.eq_dec b 0 with
  | left _ => 0
  | right H => erlang.nat_modulo_safe a b H
  end.

Definition quot_safe (a b : Z) : Z :=
  match Z.eq_dec b 0 with
  | left _ => 0
  | right H => erlang.quot_safe a b H
  end.

Definition rem_safe (a b : Z) : Z :=
  match Z.eq_dec b 0 with
  | left _ => 0
  | right H => erlang.rem_safe a b H
  end.

Definition nat_div_safe_cases :=
  Eval vm_compute in
    oracle (uncurry nat_div_safe) [(7%nat, 2%nat); (0%nat, 5%nat); (10%nat, 3%nat)].
Definition res_nat_div_safe := (nat_div_safe, nat_div_safe_cases).

Definition nat_modulo_safe_cases :=
  Eval vm_compute in
    oracle (uncurry nat_modulo_safe) [(7%nat, 2%nat); (10%nat, 3%nat); (5%nat, 4%nat)].
Definition res_nat_modulo_safe := (nat_modulo_safe, nat_modulo_safe_cases).

Definition quot_safe_cases :=
  Eval vm_compute in
    oracle (uncurry quot_safe)
      [(7, 2); (-7, 2); (7, (-2)); (-7, (-2)); (0, 5); (18446744073709551617, 1000)].
Definition res_quot_safe := (quot_safe, quot_safe_cases).

Definition rem_safe_cases :=
  Eval vm_compute in
    oracle (uncurry rem_safe)
      [(7, 2); (-7, 2); (7, (-2)); (-7, (-2)); (18446744073709551617, 1000)].
Definition res_rem_safe := (rem_safe, rem_safe_cases).

Close Scope Z_scope.
