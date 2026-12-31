Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

(* A top-level function with a leading logical argument.  Rocq's
   extraction expunges the logical argument from the definition, and
   wraps the function back as [fun _ -> f] wherever a type that still
   has the logical arrow is expected.  In OCaml the wrapper is a
   curried function; with fixed arities it has to take the dummy and
   the arguments of [f] at once. *)
Definition fL (H : True) (x : nat) : nat := x.

Inductive T :=
| c : (True -> nat -> nat) -> T
| c0 : T.

(* The wrapped value is a constant, a let-bound function, a lambda. *)
Definition v : T := c fL.
Definition letL : T := let g (H : True) (x : nat) : nat := S x in c g.
Definition lamL : T := c (fun (H : True) (x : nat) => S x).
Definition etaL : T := c (fun H => fL H).

Definition use (i : T) : nat :=
  match i with
  | c g => g I 1
  | c0 => 0
  end.

(* Direct, partial and higher-order uses of [fL]. *)
Definition w1 : nat := fL I 1.
Definition w2 : nat -> nat := fL I.
Definition w3 : nat := (fun (g : True -> nat -> nat) => g I 1) fL.
Definition ho : nat := (fun (k : (True -> nat -> nat) -> nat) => k fL) (fun g => g I 2).

(* Functions whose arguments are all logical keep one dummy argument. *)
Definition foo (H : True) : nat := 1.
Definition foo2 (H H' : True) : nat := 2.
Definition bar : nat := foo I.
Definition apply_foo (f : True -> nat) : nat := f I.
Definition baz : nat := apply_foo foo.
Definition apply_foo2 (f : True -> True -> nat) : nat := f I I.
Definition baz2 : nat := apply_foo2 foo2.

(* A singleton inductive whose field has a logical argument. *)
Inductive U := u : (True -> nat) -> U.
Definition vu : U := u foo.
Definition useu : nat := match vu with u f => f I end.
Definition lamu : U := u (fun (H : True) => 3).
Definition uselamu : nat := match lamu with u f => f I end.

(* A logical argument in the middle: Rocq's wrapper keeps a real binder
   before the dummy, [fun x _ -> h x]. *)
Definition h (x : nat) (H : True) (y : nat) : nat := S x.

Inductive T2 := c2 : (nat -> True -> nat -> nat) -> T2 | c20 : T2.

Definition v2 : T2 := c2 h.
Definition use2 (i : T2) : nat := match i with c2 f => f 1 I 2 | c20 => 0 end.

(* A user lambda whose body applies a function partially, stored at the
   full function type: the lambda takes the remaining argument too. *)
Inductive T3 := c3 : (nat -> True -> nat -> nat -> nat) -> T3 | c30 : T3.

Definition g3 (a b c : nat) : nat := S (S a).
Definition v3 : T3 := c3 (fun a H b => g3 a (S b)).
Definition use3 (i : T3) : nat := match i with c3 f => f 1 I 2 10 | c30 => 0 end.

Set Extraction Output Directory ".".
Separate Extraction use v letL lamL etaL w1 w2 w3 ho foo foo2 bar apply_foo baz apply_foo2 baz2 vu useu lamu uselamu h v2 use2 g3 v3 use3.
