(* Any use of [Z] extracts the definitions behind the custom-extracted
   [Z.*] constants as well; the ones over [positive] don't compile. *)
Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.
From Stdlib Require Import ZArith.

Extract Inductive BinNums.Z => "integer()" ["'0" "'>0" "'<0"] "rocq_shim:z_match".
Extract Inductive BinNums.positive => "pos_integer()" ["'xI" "'xO" "'xH"] "match_on_positives_isnt_supported".
Extract Constant Z.add => "erlang:+/2".

Definition f (a b : Z) : Z := a + b.

Set Extraction Output Directory ".".
Separate Extraction f.
