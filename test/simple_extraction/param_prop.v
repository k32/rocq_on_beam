Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.
From Stdlib Require Import List.
Import ListNotations.
(* The type parameter of [list] is instantiated with a logical type.
   The branch still binds a variable for the head (it is a [Keep] in the
   raw signature of [cons]), but its ML type is [Tdummy] after
   substitution.  Extraction worked before the eta-conversion change. *)
Definition tl_prop (l : list Prop) : list Prop :=
  match l with
  | _ :: rest => rest
  | [] => []
  end.

Set Extraction Output Directory ".".
Separate Extraction tl_prop.
