Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.
From Stdlib Require Import List.
Import ListNotations.

(* "Dynamic" values: a type paired with an inhabitant.  The type
   component is bound in the branch, but has a dummy ML type. *)
Definition dyn (R : Set) := {A : Set & R}.

Definition untag {R} (x : dyn R) : R :=
  match x with
  | existT _ _ r => r
  end.

Definition v : dyn nat := @existT Set (fun _ : Set => nat) nat 5.

Set Extraction Output Directory ".".
Separate Extraction untag v.
