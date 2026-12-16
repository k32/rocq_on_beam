(* Test extraction of external functions *)
Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

From Stdlib Require Import List.
Import ListNotations.

Definition t_is_odd a :=
  let fix myfix odd n := match n with
                         | O => odd
                         | S a => myfix (negb odd) a
                         end in
  myfix false a.

Definition t_lfix_captures x :=
  let v := x + x in
  let fix myfix n := match n with
                     | O => x + v
                     | S a =>
                         let v := x + v + a in
                         x + v + myfix a
                     end in
  myfix x.

(* A let-bound fixpoint, used several times: it keeps the name of the
   [let], and refers to itself and to the enclosing variables. *)
Definition t_lfix_named n :=
  let v := S n in
  let fix myfix a b := match a with
                       | O => b + v
                       | S a' => myfix a' (S b)
                       end in
  (myfix n n, myfix n 1).

Separate Extraction t_is_odd t_lfix_captures t_lfix_named.
