(* A library that requires [Vector].  [Recursive Extraction Library]
   extracts the required libraries as well, [Fin] and [VectorDef] among
   them, whose dependent eliminators have an unreachable branch that
   Rocq extracts as an application of a dummy ([Obj.magic __ x] in
   OCaml).  It translates to [erlang:error(<<"unreachable">>)]. *)
From Stdlib Require Import List.
Import ListNotations.
From Stdlib Require Import Vector.

Definition v3 : Vector.t nat 3 := Vector.of_list [1; 2; 3].
Definition sumv : nat := Vector.fold_left Nat.add 0 v3.
