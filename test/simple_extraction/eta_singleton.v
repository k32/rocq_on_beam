Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

Fixpoint add2 (a b : nat) : nat :=
  match b with
  | O => a
  | S b' => S (add2 a b')
  end.

(* One constructor with one field: a "singleton" inductive.  The match
   is translated as a pattern-binding let rather than a case. *)
Inductive Box : Set := box : (nat -> nat -> nat) -> Box.

(* [f 1] and [f 4] are partial applications of a function bound by a
   constructor pattern: they must be eta-expanded into arity-1 closures *)
Definition use_box (b : Box) :=
  match b with
  | box f => (f 1, f 4)
  end.

Definition v : Box := box add2.
Definition one := 1.
Definition four := 4.
Definition nine := 9.

Set Extraction Output Directory ".".
Separate Extraction use_box v one four nine.
