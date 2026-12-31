Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

(* A local fixpoint with a function-typed parameter, partially applied in
   its body: [g I] is a value of type [nat -> nat].  The MiniML carries no
   type for the parameter, but the fixpoint is applied to a function of
   known arity on the spot: the parameter takes that arity, and [g I] is
   eta-expanded. *)
Definition local_fix_param (n : nat) : nat -> nat :=
  let fix go (g : True -> nat -> nat) (m : nat) : nat -> nat :=
    match m with
    | O => g I
    | S m' => go g m'
    end
  in go (fun H x => S x) n.

Definition r3 : nat := local_fix_param 2 7.

Set Extraction Output Directory ".".
Separate Extraction local_fix_param r3.
