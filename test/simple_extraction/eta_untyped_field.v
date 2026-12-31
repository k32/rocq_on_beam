Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

Inductive T := c : (nat -> nat) -> T | c0 : T.

(* [g 3] is a partial application: its result is stored in a field of a
   function type. *)
Definition field (k : ((nat -> nat -> nat) -> nat) -> nat) (mk : T -> nat) : nat :=
  k (fun g => mk (c (g 3))).

Set Extraction Output Directory ".".
Separate Extraction field.
