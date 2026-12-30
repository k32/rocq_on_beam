Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

(* The top-level constant loses its logical argument during extraction
   (arity 1), but the constructor field keeps it in its type (arity 2). *)
Definition fL (H : True) (x : nat) : nat := x.

Inductive T :=
| c : (True -> nat -> nat) -> T
| c0 : T.

Definition use (i : T) : nat :=
  match i with
  | c g => g I 1
  | c0 => 0
  end.

Definition v : T := c fL.

Set Extraction Output Directory ".".

Separate Extraction use v.
