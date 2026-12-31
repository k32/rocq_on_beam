Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

From Stdlib Require Import List.
Import ListNotations.
Extract Inductive list => "list()" [ "'nil" "'cons" ].

Inductive P2 := mkP2 : nat -> nat -> P2.

(* A single-branch case as the head of a list cell *)
Definition cons_case (r : P2) (l : list nat) :=
  (match r with mkP2 g _ => g end) :: l.

Definition v : P2 := mkP2 3 7.

Set Extraction Output Directory ".".
Separate Extraction cons_case v.
