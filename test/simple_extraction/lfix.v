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

Separate Extraction t_is_odd t_lfix_captures.
