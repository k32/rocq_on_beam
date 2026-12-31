Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

(* With primitive projections a record pattern is compiled into a
   [let] per projected field, so the arity of the field is not known
   where the function is applied. *)
Set Primitive Projections.
Record R := mkR { f : nat -> nat -> nat; x : nat }.

Fixpoint add2 (a b : nat) : nat :=
  match b with
  | O => a
  | S b' => S (add2 a b')
  end.

Definition use (r : R) := match r with mkR g n => (g 1, g n 9) end.

Definition v : R := mkR add2 4.
Definition nine := 9.

Set Extraction Output Directory ".".
Separate Extraction use v nine.
