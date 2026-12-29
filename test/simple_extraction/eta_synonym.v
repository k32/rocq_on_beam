Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

Fixpoint add2 (a b : nat) : nat :=
  match b with
  | O => a
  | S b' => S (add2 a b')
  end.

(* The field type is a type synonym of a function type.  The stored ML
   type of the field is [Tglob (Fn, [])]: the arity is not visible
   without expanding the synonym. *)
Definition Fn := nat -> nat -> nat.

Inductive T :=
| c : Fn -> T
| c0 : T.

Definition use (i : T) : (nat -> nat) * (nat -> nat -> nat) :=
  match i with
  | c g => (g 1, g)
  | c0 => (fun _ => 0, fun _ _ => 0)
  end.

Definition v : T := c add2.
Definition one := 1.
Definition nine := 9.

Set Extraction Output Directory ".".
Separate Extraction use v one nine.
