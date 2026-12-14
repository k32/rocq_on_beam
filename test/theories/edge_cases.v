(** * Edge-case suite for the Erlang extraction

    Every function [f] below comes with a companion [f_results] table:

    Definition f_results : list (arg1 * ... * argN * result) :=
      Eval vm_compute in [(a1, ..., aN, f a1 ... aN); ...].

    [vm_compute] bakes the ground truth, computed by Rocq itself, into
    the table.  The Erlang side of the test-suite (see
    [test/theories_extraction/test/edge_cases_tests.erl]) applies the
    extracted [f] to the extracted arguments and compares the outcome
    with the table, catching translation bugs differentially.

    NB: the arity table in [edge_cases_tests.erl] must be kept in sync with
    the shapes of the [f_results] tables. *)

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

(** ** Callbacks for the tables above *)

Definition h_add1 (x : nat) := x + 1.
Definition h_dbl (x : nat) := x * 2.
Definition h_sqr (x : nat) := x * x.
Definition h_gt10 (x : nat) := Nat.ltb 10 x.
Definition h_add10 (a b : nat) := a * 10 + b.

(** ** Oracle tables *)

Definition n_add_results : list (nat * nat * nat) :=
  Eval vm_compute in [(1, 2, n_add 1 2); (0, 5, n_add 0 5); (7, 8, n_add 7 8)].

Definition n_sub_results : list (nat * nat * nat) :=
  Eval vm_compute in [(3, 1, n_sub 3 1); (1, 5, n_sub 1 5); (0, 0, n_sub 0 0)].

Definition n_mul_results : list (nat * nat * nat) :=
  Eval vm_compute in [(3, 4, n_mul 3 4); (0, 9, n_mul 0 9); (7, 6, n_mul 7 6)].

Definition n_div_results : list (nat * nat * nat) :=
  Eval vm_compute in [(7, 2, n_div 7 2); (0, 3, n_div 0 3); (9, 3, n_div 9 3)].

Definition n_mod_results : list (nat * nat * nat) :=
  Eval vm_compute in [(7, 2, n_mod 7 2); (9, 3, n_mod 9 3); (5, 4, n_mod 5 4)].

Definition n_max_results : list (nat * nat * nat) :=
  Eval vm_compute in [(3, 9, n_max 3 9); (9, 3, n_max 9 3); (4, 4, n_max 4 4)].

Definition n_min_results : list (nat * nat * nat) :=
  Eval vm_compute in [(3, 9, n_min 3 9); (9, 3, n_min 9 3); (4, 4, n_min 4 4)].

Definition n_eqb_results : list (nat * nat * bool) :=
  Eval vm_compute in [(3, 3, n_eqb 3 3); (3, 4, n_eqb 3 4); (0, 0, n_eqb 0 0)].

Definition n_ltb_results : list (nat * nat * bool) :=
  Eval vm_compute in [(3, 4, n_ltb 3 4); (4, 3, n_ltb 4 3); (3, 3, n_ltb 3 3)].

Definition n_compare_results : list (nat * nat * comparison) :=
  Eval vm_compute in [(3, 4, n_compare 3 4); (4, 3, n_compare 4 3); (5, 5, n_compare 5 5)].

Definition n_shiftl_results : list (nat * nat * nat) :=
  Eval vm_compute in [(3, 2, n_shiftl 3 2); (0, 5, n_shiftl 0 5); (5, 0, n_shiftl 5 0); (1, 10, n_shiftl 1 10)].

Definition n_shiftr_results : list (nat * nat * nat) :=
  Eval vm_compute in [(5, 1, n_shiftr 5 1); (5, 10, n_shiftr 5 10); (0, 3, n_shiftr 0 3); (1024, 3, n_shiftr 1024 3)].

Definition n_modulo_results : list (nat * nat * nat) :=
  Eval vm_compute in [(7, 2, n_modulo 7 2); (9, 3, n_modulo 9 3); (5, 4, n_modulo 5 4); (5, 0, n_modulo 5 0); (0, 3, n_modulo 0 3)].

Definition n_sum_upto_results : list (nat * nat) :=
  Eval vm_compute in [(0, n_sum_upto 0); (1, n_sum_upto 1); (10, n_sum_upto 10); (100, n_sum_upto 100)].

Definition n_ack_results : list (nat * nat * nat) :=
  Eval vm_compute in [(1, 1, n_ack 1 1); (2, 2, n_ack 2 2); (3, 3, n_ack 3 3)].

Definition l_map_dbl_results : list (list nat * list nat) :=
  Eval vm_compute in [([], l_map_dbl []); ([1], l_map_dbl [1]); ([1; 2; 3], l_map_dbl [1; 2; 3])].

Definition l_len_results : list (list nat * nat) :=
  Eval vm_compute in [([], l_len []); ([4], l_len [4]); ([1; 2; 3], l_len [1; 2; 3])].

Definition l_append_results : list (list nat * list nat * list nat) :=
  Eval vm_compute in [([], [9], l_append [] [9]); ([1; 2], [3; 4], l_append [1; 2] [3; 4])].

Definition l_rev_via_fold_results : list (list nat * list nat) :=
  Eval vm_compute in [([], l_rev_via_fold []); ([1; 2; 3], l_rev_via_fold [1; 2; 3])].

Definition l_map_std_results : list (list nat * list nat) :=
  Eval vm_compute in [([], l_map_std []); ([1; 2; 3], l_map_std [1; 2; 3])].

Definition l_length_std_results : list (list nat * nat) :=
  Eval vm_compute in [([], l_length_std []); ([7; 8], l_length_std [7; 8])].

Definition l_nth_results : list (nat * list nat * nat * nat) :=
  Eval vm_compute in
    [(99, [], 0, l_nth 99 [] 0);
     (99, [5; 6; 7], 2, l_nth 99 [5; 6; 7] 2);
     (99, [5], 5, l_nth 99 [5] 5)].

Definition o_find_results : list ((nat -> bool) * list nat * option nat) :=
  Eval vm_compute in
    [(h_gt10, [], o_find h_gt10 []);
     (h_gt10, [3; 11; 12], o_find h_gt10 [3; 11; 12]);
     (h_gt10, [3], o_find h_gt10 [3])].

Definition o_get_or_results : list (nat * option nat * nat) :=
  Eval vm_compute in [(5, None, o_get_or 5 None); (5, Some 8, o_get_or 5 (Some 8))].

Definition p_fst_results : list ((nat * nat) * nat) :=
  Eval vm_compute in [((1, 2), p_fst (1, 2))].

Definition p_swap_results : list ((nat * nat) * (nat * nat)) :=
  Eval vm_compute in [((1, 2), p_swap (1, 2))].

Definition b_ops_results : list (bool * bool * bool) :=
  Eval vm_compute in
    [(true, true, b_ops true true);
     (false, true, b_ops false true);
     (true, false, b_ops true false);
     (false, false, b_ops false false)].

Definition z_class_results : list (Z * nat) :=
  Eval vm_compute in
    [(0%Z, z_class 0%Z);
     (5%Z, z_class 5%Z);
     ((-7)%Z, z_class (-7)%Z);
     (18446744073709551617%Z, z_class 18446744073709551617%Z)].

Definition z_neg_lit_results : list (unit * Z) :=
  Eval vm_compute in [(tt, z_neg_lit tt)].

Definition z_pos_lit_results : list (unit * Z) :=
  Eval vm_compute in [(tt, z_pos_lit tt)].

Definition h_apply_twice_results : list ((nat -> nat) * nat * nat) :=
  Eval vm_compute in [(h_sqr, 3, h_apply_twice h_sqr 3); (h_add1, 2, h_apply_twice h_add1 2)].

Definition h_compose_results : list ((nat -> nat) * (nat -> nat) * nat * nat) :=
  Eval vm_compute in
    [(h_add1, h_dbl, 3, h_compose h_add1 h_dbl 3);
     (h_dbl, h_add1, 5, h_compose h_dbl h_add1 5)].

Definition h_call2_results : list ((nat -> nat -> nat) * nat * nat * nat) :=
  Eval vm_compute in [(h_add10, 1, 2, h_call2 h_add10 1 2)].

Definition h_partial_in_body_results : list (nat * nat) :=
  Eval vm_compute in [(0, h_partial_in_body 0); (4, h_partial_in_body 4)].

Definition h_partial_call_results : list (nat * nat) :=
  Eval vm_compute in [(0, h_partial_call 0); (4, h_partial_call 4)].

Definition h_match_call_results : list (option (nat -> nat) * nat * nat) :=
  Eval vm_compute in
    [(Some h_dbl, 3, h_match_call (Some h_dbl) 3);
     (None, 3, h_match_call None 3)].

Definition mf_even_results : list (nat * bool) :=
  Eval vm_compute in [(0, mf_even 0); (1, mf_even 1); (2, mf_even 2); (7, mf_even 7)].

Definition pat_deep_s_results : list (nat * nat) :=
  Eval vm_compute in [(0, pat_deep_s 0); (1, pat_deep_s 1); (2, pat_deep_s 2); (5, pat_deep_s 5)].

Definition pat_cons_cons_results : list (list nat * nat) :=
  Eval vm_compute in [([], pat_cons_cons []); ([1], pat_cons_cons [1]); ([1; 2; 3], pat_cons_cons [1; 2; 3])].

Definition pat_deep_pair_results : list (((nat * nat) * nat) * nat) :=
  Eval vm_compute in [(((1, 2), 3), pat_deep_pair ((1, 2), 3))].

Definition pat_opt_deep_results : list (option (option nat) * nat) :=
  Eval vm_compute in
    [(None, pat_opt_deep None);
     (Some None, pat_opt_deep (Some None));
     (Some (Some 42), pat_opt_deep (Some (Some 42)))].

Definition ec_add_results : list (nat * nat * nat) :=
  Eval vm_compute in [(1, 2, ec_add 1 2); (0, 5, ec_add 0 5)].

Definition ec_caller_results : list (nat * nat) :=
  Eval vm_compute in [(0, ec_caller 0); (4, ec_caller 4)].

Definition ec_val_results : list (nat * nat * nat) :=
  Eval vm_compute in [(1, 2, ec_val 1 2); (10, 20, ec_val 10 20)].

Definition mk_results : list (nat * nat * two) :=
  Eval vm_compute in [(1, 2, mk 1 2); (7, 9, mk 7 9)].

Definition tm_results : list (two * nat) :=
  Eval vm_compute in [(mk 1 2, tm (mk 1 2)); (mk 7 9, tm (mk 7 9)); (twoUnit, tm twoUnit)].
