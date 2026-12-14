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

(** ** Unit type *)
Extract Inductive unit => "rocq_shim:unit()" [ "ok" ].

(** ** Option *)
Extract Inductive option => "rocq_shim:option()" [ "value" "undefined" ].

(** ** Product *)
Extract Inductive prod => "rocq_shim:pair()" [ "'erase" ].

(** ** Result type *)
Extract Inductive result => "rocq_shim:result()" ["ok" "error"].

(** ** Lists *)
Extract Inductive list => "list()" [ "'nil" "'cons" ].
Extract Constant length => "erlang:length/1".
Extract Constant app => "erlang:++/2".

(** ** Booleans *)
Extract Inductive sumbool => "boolean()" [ "true" "false" ].

Extract Constant andb => "'andalso".
Extract Constant orb => "'orelse".
Extract Constant negb => "erlang:not/1".
Extract Constant xorb => "erlang:xor/2".

(** ** Nat *)
Extract Inductive Datatypes.nat => "non_neg_integer()" ["'0" "'+1"].

Extract Constant Nat.compare => "rocq_shim:nat_compare/2".
Extract Constant Nat.eqb => "erlang:=:=/2".

Extract Constant Nat.leb => "erlang:=</2".
Extract Constant Nat.ltb => "erlang:</2".

Extract Constant Nat.add => "erlang:+/2".
Extract Constant Nat.tail_add => "erlang:+/2".

Extract Constant Nat.sub => "rocq_shim:nat_sub/2".

Extract Constant Nat.mul => "erlang:*/2".
Extract Constant Nat.tail_mul => "erlang:*/2".

Extract Constant Nat.div => "rocq_shim:nat_div/2".
Extract Constant Nat.div2 => "rocq_shim:nat_div2/1".
(* Coq's n mod 0 = n, while erlang:rem/2 raises on division by zero. *)
Extract Constant Nat.modulo => "rocq_shim:nat_mod/2".

Extract Constant Nat.max => "erlang:max/2".
Extract Constant Nat.min => "erlang:min/2".

Extract Constant Nat.lxor => "erlang:bxor/2".
Extract Constant Nat.lor => "erlang:bor/2".
Extract Constant Nat.land => "erlang:band/2".
Extract Constant Nat.shiftl => "erlang:bsl/2".
Extract Constant Nat.shiftr => "erlang:bsr/2".

(** ** ZArith *)
From Stdlib Require Import ZArith.
Extract Inductive BinNums.N => "non_neg_integer()" ["'0" "'+1"].
Extract Inductive BinNums.Z => "integer()" ["'0" "'>0" "'<0"] "rocq_shim:z_match".
(* Matching on positives is not supported.  Both the custom match and
   the eliminators translate to calls to a local pseudo-function that
   doesn't exist; erlc then reports it as undefined.

   The pseudo-function's arity is the full uncurried arity of the
   eliminators (motive + 3 branches + scrutinee): call sites where the
   extraction pruned the motive get eta-expanded, which is harmless
   since the function is never defined. *)
Extract Inductive BinNums.positive => "pos_integer()" ["'xI" "'xO" "'xH"] "match_on_positives_isnt_supported".
Extract Constant BinNums.positive_rect => "match_on_positives_isnt_supported/5".
Extract Constant BinNums.positive_rec => "match_on_positives_isnt_supported/5".
