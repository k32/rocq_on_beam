(** * Placeholder Definitions of Erlang BIFs
 *)

Require Extraction.
Declare ML Module "rocq_on_beam".

Extraction Language Erlang.

(** [Env] is a type of dummy "native environment" argument accepted by
some functions defined in this module.

It allows us to define placeholders for effectful BIFs and NIFs, that
have no equivalent in Rocq without resorting to the axioms. Such
placeholder definitions can be typechecked, but they cannot be
accidentally used in a proof. Since [Env] is in [Prop], the env arument
gets erased during the extraction. *)
Definition Env : Prop := False.

(** Native pid() type *)
Inductive NPid : Set := npid (env : Env).

(** Native ref() type *)
Inductive NRef : Set := nref (env : Env).

Definition make_ref {env} : NRef :=
  nref env.

Extract Constant make_ref => "erlang:make_ref/0".

Definition yield {env : Env} : unit :=
  match env with end.

Extract Constant yield => "erlang:yield/0".

Extract Inductive unit => "ok" [ "ok" ].

Extract Inductive option => "rocq_shim:option()" [ "value" "undefined" ].
Extract Inductive unit => "rocq_shim:unit()" [ "ok" ].
Extract Inductive list => "list()" [ "'nil" "'cons" ].
Extract Inductive prod => "rocq_shim:pair()" [ "'erase" ].

Extract Inductive sumor => "rocq_shim:option()" [ "value" "undefined" ].
Extract Inductive sum => "rocq_shim:sum()" [ "left" "right" ].

(** ** Lists *)
Extract Constant length => "erlang:length/1".

(** ** Booleans *)
Extract Inductive sumbool => "boolean()" [ "true" "false" ].

Extract Constant andb => "'andalso".
Extract Constant orb => "'orelse".
Extract Constant negb => "erlang:not/1".
Extract Constant xorb => "erlang:xor/2".

(* TODO: support infix in AST *)
(* Extract Inlined Constant andb => "andalso". *)
(* Extract Inlined Constant orb => "orelse". *)
(* Extract Inlined Constant negb => "not". *)
