(* Tests related to arity checks *)
Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

From Stdlib Require Import List.
Import ListNotations.

(* Lambdas defined locally should pass the checks *)
Definition t_local_lam1 (a : nat) :=
  let f a := S a in
  f (f a).

Definition t_local_lam2 (a : nat) :=
  let f {T1 T2} (a : T1) (b : T2) := (a, b) in
  f (f a a) a.

(* Applying values to function arguments is allowed *)
Definition t_apply_var1 {T : Set} (f : T -> T) (x : T) :=
  f (f x).

Definition t_apply_var2 (f : nat -> nat -> nat) x y :=
  f (f x y) x.

Definition t_plus2 a b :=
  a + b.

Definition t_plus1 a :=
  plus (S a).

Definition t_plus0 := plus.

Definition add3 (a b c : nat) := a + b + c.

(* A let-bound partial application, itself partially applied: its arity
   is found by following the binding to [add3]. *)
Definition t_let_chain (a b c : nat) :=
  let f := add3 a in
  (f b, f b c).

(* A closure selected by a [match] and bound by a [let]: the branches
   must agree on the arity. *)
Definition t_let_match (b : bool) (a : nat) :=
  let f := if b then add3 a else fun x y => a in
  (f 1, f 1 2).

Definition t_local_eta {T} (a : nat) : T -> _ :=
  let fn {A B} (x : A) (y : B) := (x, y) in
  fn (fn a a).

Inductive my_ind (A : Set) : Set :=
| case1 : (A -> nat -> bool) -> my_ind A
| case2 : (A -> A -> nat -> bool) -> my_ind A.

Definition t_bound_by_case1 (a : my_ind nat) :=
  match a with
  | case1 _ f =>
      (f 0, f 0 0)
  | case2 _ f =>
      (f 0 0, f 0 0 0)
  end.

Definition t_bound_by_case2 {A} (a : my_ind A) (b : A) :=
  match a with
  | case1 _ f =>
      (f b, f)
  | case2 _ f =>
      (f b b, f b)
  end.

Definition zero := 0.

Definition one := S zero.

Set Extraction Output Directory ".".

Separate Extraction t_local_lam1 t_local_lam2
  t_apply_var2 t_apply_var1
  t_plus2 t_plus1 t_plus0
  t_local_eta
  t_let_chain t_let_match
  t_bound_by_case1 t_bound_by_case2
  zero one.
