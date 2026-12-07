From rocq_on_beam_theories Require Import erlang.
Import Nat.

Definition two := 2.

Definition islt1 a :=
  match a with
  | O => true
  | S a =>
      match a with
      | O => true
      | S _ => false
      end
  end.

Set Extraction Output Directory ".".
Separate Extraction two islt1.
