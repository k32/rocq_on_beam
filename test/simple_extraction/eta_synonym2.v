Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

Fixpoint add2 (a b : nat) : nat :=
  match b with
  | O => a
  | S b' => S (add2 a b')
  end.

(* A parameterised type synonym applied in the constructor declaration *)
Definition Endo (A : Set) := A -> A -> A.

Inductive K :=
| k : Endo nat -> K
| k0 : K.

Definition use (x : K) : (nat -> nat) * (nat -> nat -> nat) :=
  match x with
  | k g => (g 1, g)
  | k0 => (fun _ => 0, fun _ _ => 0)
  end.

Definition v : K := k add2.
Definition one := 1.
Definition nine := 9.

Set Extraction Output Directory ".".
Separate Extraction use v one nine.
