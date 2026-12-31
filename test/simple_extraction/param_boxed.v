(* A generic single-value container instantiated with a logical type:
   the field is a [Keep] in the raw signature of [mk_box], so the branch
   binds a variable for it, but its substituted ML type is [Tdummy]. *)
Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.
From Stdlib Require Import List.
Import ListNotations.
Inductive boxed (A : Type) :=
| mk_box : A -> boxed A
| no_box : boxed A.

Definition size (b : boxed Prop) : nat :=
  match b with
  | mk_box _ P => 0
  | no_box _ => 1
  end.

Definition v : boxed Prop := mk_box Prop (1 = 1).

Set Extraction Output Directory ".".
Separate Extraction size v.
