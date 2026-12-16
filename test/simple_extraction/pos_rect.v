(* The positive eliminators are custom-extracted to references to a
   local pseudo-function that doesn't exist (the f/a form denotes a
   local call); erlc then reports it as undefined. *)
Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

From Stdlib Require Import ZArith.

Extract Inductive BinNums.positive => "pos_integer()" ["'xI" "'xO" "'xH"] "match_on_positives_isnt_supported".
Extract Constant BinNums.positive_rect => "match_on_positives_isnt_supported/5".

Definition use_rect (x : nat) (p : positive) : nat :=
  positive_rect (fun _ => nat) (fun q _ => x) (fun q _ => x) x p.

Set Extraction Output Directory ".".
Separate Extraction use_rect.
