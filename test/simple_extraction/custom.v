(* Test extraction of external functions *)
Declare ML Module "rocq_on_beam".

Require Extraction.
Extraction Language Erlang.

From Stdlib Require Import List.
Import ListNotations.

Extract Constant plus => "erlang:+/2".

Definition t_call_custom a := a + a.

#[local]
Definition t_call_custom_eta a := plus (a + 1).

Extract Inductive prod => "prod" ["'erase"].

Definition constr_pair {T : Type} (a : T) := (a, a).

Definition match_pair {T : Type} (p : T * T) :=
  let (a, _) := p in
  a.

Extract Inductive list => "list" ["'nil" "'cons"].

Definition constr_list {T : Type} (a : T) := [a; a; a].

Definition mylen {T : Type} (l : list T) :=
  let fix go len l := match l with
                      | [] => len
                      | _ :: l => go (S len) l
                      end in
  go 0 l.

Extract Constant andb => "'andalso".
Extract Constant orb => "'orelse".
Extract Constant negb => "erlang:not/1".
Extract Constant xorb => "erlang:xor/2".

Definition t_bool_ops a b :=
  andb (andb (negb a) (orb a (xorb b a))) (xorb a b).

Compute t_bool_ops true true.
Compute t_bool_ops false true.

Set Extraction Output Directory ".".
Separate Extraction t_call_custom t_call_custom_eta constr_pair match_pair constr_list mylen t_bool_ops.
