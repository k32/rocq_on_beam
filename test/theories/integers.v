From rocq_on_beam_theories Require Import erlang.
Import Nat.

Definition n0 := 0.

Definition n2 := 2.

Definition n1000 := Eval vm_compute in 1000.

Definition n_large := 18446744073709551617.

Definition islt1 a :=
  match a with
  | O => true
  | S a =>
      match a with
      | O => true
      | S _ => false
      end
  end.

From Stdlib Require Import ZArith.
From Stdlib Require Import List.
Import ListNotations.

Open Scope Z_scope.

Definition z0 := 0.

Definition z_pos := [1; 2; 3; 4; 5; 6; 7; 8; 9; 10].
Definition z_neg := [-1; -2; -3; -4; -5; -6; -7; -8; -9; -10].

Definition z_large := 18446744073709551617.

Definition z_match n :=
  match n with
  | Z0 => None
  | Zpos n => Some n
  | Zneg n => Some n
  end.
