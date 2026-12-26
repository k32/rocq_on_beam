Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

(* With primitive projections, Rocq extracts [r.(rx)] into a
   single-branch case; binding the result with a [let] puts that case in
   the value position of the let. *)
Set Primitive Projections.
Record R := mkR { rx : nat; ry : nat }.

Definition use (r : R) :=
  let g := r.(rx) in
  let n := r.(ry) in
  (g, n).

Definition v : R := mkR 3 7.

Set Extraction Output Directory ".".
Separate Extraction use v.
