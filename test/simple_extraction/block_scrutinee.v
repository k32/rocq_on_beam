Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.


Fixpoint add2 (a b : nat) : nat :=
  match b with
  | O => a
  | S b' => S (add2 a b')
  end.

Inductive P2 := mkP2 : nat -> nat -> P2.

(* A single-branch case as a scrutinee *)
Definition scrut_case (r : P2) :=
  match (match r with mkP2 g _ => g end) with
  | O => 0
  | S n => add2 n 10
  end.

(* A let as a scrutinee *)
Definition scrut_let (a : nat) :=
  match (let z := add2 a a in add2 z a) with
  | O => 0
  | S n => add2 n 10
  end.

Definition v : P2 := mkP2 3 7.
Definition three := 3.

Set Extraction Output Directory ".".
Separate Extraction scrut_case scrut_let v three.
