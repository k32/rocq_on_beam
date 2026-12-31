Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.


Fixpoint add2 (a b : nat) : nat :=
  match b with
  | O => a
  | S b' => S (add2 a b')
  end.

Inductive P2 := mkP2 : nat -> nat -> P2.

(* A single-branch case in argument position *)
Definition arg_case (r : P2) := add2 (match r with mkP2 g _ => g end) 1.

(* A let in argument position *)
Definition arg_let (a : nat) := add2 (let z := add2 a a in add2 z a) 1.

Definition v : P2 := mkP2 3 7.
Definition three := 3.

Set Extraction Output Directory ".".
Separate Extraction arg_case arg_let v three.
