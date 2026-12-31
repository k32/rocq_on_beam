(* A library that requires [Vector].  [Recursive Extraction Library]
   extracts the required libraries as well, [Fin] and [VectorDef] among
   them, whose dependent eliminators have an unreachable branch that
   Rocq extracts as an application of a dummy ([Obj.magic __ x] in
   OCaml). *)
From Stdlib Require Import Vector.

Definition sumv (v : Vector.t nat 3) : nat := Vector.fold_left Nat.add 0 v.
