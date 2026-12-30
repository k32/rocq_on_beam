Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.
From Stdlib Require Import List.
Import ListNotations.

(* Same with [Type] as the element type (e.g. a list of type codes) *)
Definition tl_type (l : list Type) : list Type :=
  match l with
  | _ :: rest => rest
  | [] => []
  end.

Set Extraction Output Directory ".".
Separate Extraction tl_type.
