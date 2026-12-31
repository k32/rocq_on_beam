Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

Fixpoint myadd (a b : nat) : nat :=
  match b with O => a | S b' => S (myadd a b') end.

(* The parameter of a callback has no type in the MiniML: it is applied
   as Rocq wrote the application, to all of its arguments.  Expected:
   [myadd 3 7 = 10]. *)
Definition apply2 (k : ((nat -> nat -> nat) -> nat) -> nat) : nat :=
  k (fun g => myadd (g 1 2) (g 3 4)).

Definition r : nat := apply2 (fun k => k myadd).

Set Extraction Output Directory ".".
Separate Extraction apply2 r.
