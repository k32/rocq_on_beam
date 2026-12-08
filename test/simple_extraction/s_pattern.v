Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

Extract Inductive nat => "" ["'0" "'+1"].

Definition m0 a :=
  match a with
  | O => O
  | S a => a
  end.

Definition m1 a :=
  match a with
  | O => true
  | S _ => false
  end.

Definition m2 a :=
  match a with
  | S (S (S a)) => a
  | _ => O
  end.

Separate Extraction m0 m1 m2.
