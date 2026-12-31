Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.
From Stdlib Require Import List.
Import ListNotations.

(* [inl] carries a [Set]: the branch binds a variable of a dummy type *)
Definition pick (s : Set + nat) : nat :=
  match s with
  | inl _ => 0
  | inr n => n
  end.

Set Extraction Output Directory ".".
Separate Extraction pick.
