Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

(* [g 3] is a partial application: its result is bound to [h], which is
   applied afterwards. *)
Definition part (k : ((nat -> nat -> nat) -> nat) -> nat) : nat :=
  k (fun g => let h := g 3 in h 4 + h 4).

Set Extraction Output Directory ".".
Separate Extraction part.
