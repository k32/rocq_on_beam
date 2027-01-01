From Stdlib Require Import List Vector.
Import ListNotations.

Definition v3 : Vector.t nat 3 := Vector.of_list [1; 2; 3].

Definition sumv : nat := Vector.fold_left Nat.add 0 v3.
