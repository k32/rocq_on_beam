Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

(* [g 3] is a partial application: [g] is applied to one argument here
   and to two elsewhere. *)
Definition count (h : (nat -> nat) -> nat) (k : ((nat -> nat -> nat) -> nat) -> nat) : nat :=
  k (fun g => h (g 3) + g 1 2).

Set Extraction Output Directory ".".
Separate Extraction count.
