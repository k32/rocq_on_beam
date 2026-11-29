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

Definition t_local_eta {T} (a : nat) : T -> _ :=
  let fn {A B} (x : A) (y : B) := (x, y) in
  fn (fn a a).

Set Extraction Output Directory ".".

Separate Extraction t_local_lam1 t_local_lam2
  t_apply_var2 t_apply_var1
  t_plus2 t_plus1 t_plus0
  t_local_eta.
