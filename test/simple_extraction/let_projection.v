Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

(* One constructor with two fields: a match binds the fields with a
   pattern-binding let.  Binding such a match with a [let] first
   produces a single-branch case as the let-bound value. *)
Inductive P2 := mkP2 : nat -> nat -> P2.

Definition getboth (r : P2) :=
  let g := (match r with mkP2 g _ => g end) in
  let n := (match r with mkP2 _ n => n end) in
  (g, n).

(* The same two matches without the lets *)
Definition getboth2 (r : P2) :=
  (match r with mkP2 g _ => g end, match r with mkP2 _ n => n end).

Definition v : P2 := mkP2 3 7.

Set Extraction Output Directory ".".
Separate Extraction getboth getboth2 v.
