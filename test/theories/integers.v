From rocq_on_beam_theories Require Import erlang.
Import Nat.

Definition two := 2.

Definition thousand := Eval vm_compute in 1000.

Definition large := 18446744073709551617.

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
Separate Extraction two thousand large islt1.
