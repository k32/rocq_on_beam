Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

Fixpoint add2 (a b : nat) : nat :=
  match b with
  | O => a
  | S b' => S (add2 a b')
  end.

Inductive T :=
| c1 : (nat -> nat -> nat) -> T
| c2 : T.

(* The function bound by the constructor pattern is first bound by a
   [let] (cf. [t_let_match] in eta.v), then partially applied.  The
   other branch returns a top-level function, so the arity of the
   let-bound variable is not inferred from a lambda either. *)
Definition t_let (i : T) :=
  let f := match i with
           | c1 g => g
           | c2 => add2
           end in
  (f 1, f 1 9).

Definition t_let1 (i : T) :=
  let f _ a := a in
  let g := match i with
           | c1 g => g
           | c2 => f
           end in
  (g 1, g 1 9).

Definition v : T := c1 add2.
Definition nine := 9.

Set Extraction Output Directory ".".
Separate Extraction t_let t_let1 v nine add2.
