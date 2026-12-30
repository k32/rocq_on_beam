Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.
From Stdlib Require Import List.
Import ListNotations.

(* [Extraction Implicit] removes the first argument of [d] from the
   signature used for the branches, but not from the stored types. *)
Inductive J :=
| d : nat -> (nat -> nat) -> J
| e : J.

Extraction Implicit d [1].
Unset Extraction SafeImplicits.

Definition null1 : nat -> nat := fun _ => 0.

Definition use (j : J) :=
  match j with
  | d _ g => (g, g)
  | e => (null1, null1)
  end.

Set Extraction Output Directory ".".
Separate Extraction use.
