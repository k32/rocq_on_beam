(* A nested constructor pattern inside a match on [Z]: [Zpos 1] is
   [Zpos (xI xH)], [Zpos (xO p)] binds a [positive]. *)
Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.
From Stdlib Require Import ZArith.

Extract Inductive BinNums.Z => "integer()" ["'0" "'>0" "'<0"] "rocq_shim:z_match".
Extract Inductive BinNums.positive => "pos_integer()" ["'xI" "'xO" "'xH"] "match_on_positives_isnt_supported".

Definition cls (z : Z) : nat :=
  match z with
  | Z0 => 0
  | Zpos 1 => 1
  | Zpos (xO _) => 2
  | Zpos _ => 3
  | Zneg _ => 4
  end.

Set Extraction Output Directory ".".
Separate Extraction cls.
