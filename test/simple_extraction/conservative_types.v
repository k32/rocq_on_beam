Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.
From Stdlib Require Import List.
Import ListNotations.

(* With conservative types the extraction keeps the logical arguments of
   constructors as [Dummy] lambdas, hence the branch binds a variable
   for the [True] field as well. *)
Set Extraction Conservative Types.

Inductive K :=
| k : True -> nat -> K
| k0 : K.

Definition use (x : K) : nat :=
  match x with
  | k _ n => n
  | k0 => 0
  end.

Set Extraction Output Directory ".".
Separate Extraction use.
