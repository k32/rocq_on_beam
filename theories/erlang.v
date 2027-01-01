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
From Stdlib Require Import List.
Extract Inductive list => "list()" [ "'nil" "'cons" ].
Extract Constant length => "erlang:length/1".
Extract Constant app => "erlang:++/2".
Extract Constant List.rev => "lists:reverse/1".
Extract Constant List.rev' => "lists:reverse/1".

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
(* [Nat.eq_dec] is defined in [PeanoNat]; required, not imported, so
   as not to change the notations in scope. *)
From Stdlib Require PeanoNat.
Extract Constant PeanoNat.Nat.eq_dec => "erlang:=:=/2".

Extract Constant Nat.leb => "erlang:=</2".
Extract Constant Nat.ltb => "erlang:</2".

Extract Constant Nat.add => "erlang:+/2".
Extract Constant Nat.tail_add => "erlang:+/2".

Extract Constant Nat.sub => "rocq_shim:nat_sub/2".

Extract Constant Nat.mul => "erlang:*/2".
Extract Constant Nat.tail_mul => "erlang:*/2".

Extract Constant Nat.div => "rocq_shim:nat_div/2".
Extract Constant Nat.div2 => "rocq_shim:nat_div2/1".
(* Rocq's n mod 0 = n, while erlang:rem/2 raises on division by zero. *)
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

(** ** Z arithmetic

    Only the elementary operations are lowered: the arithmetic and
    bitwise BIFs (Erlang integers are arbitrary-precision bignums, and
    both languages use the two's complement convention for the bitwise
    operations on negative numbers; a negative shift count shifts the
    opposite way in both), the comparisons, the divisions, and the
    decision of equality ([eq_dec], a [sumbool], is the [=:=] BIF;
    the Rocq definitions recurse over [positive]).

    The divisions deserve attention: Rocq's [Z.div] / [Z.modulo] round
    toward minus infinity, while Erlang's [div] / [rem] truncate toward
    zero, so they go through the shim; [Z.quot] / [Z.rem] truncate as
    Erlang does, but Rocq takes [quot x 0 = 0] and [rem x 0 = x], while
    Erlang raises.

    Conversions between [Z] and [nat] are representation identities
    (modulo Rocq's rounding of [to_nat] / [to_pos]).  [Z.pos] / [Z.neg]
    are notations for the [Zpos] / [Zneg] constructors rather than
    constants, so there is nothing to lower; the constructors
    themselves translate to the identity / negation of a computed
    positive.

    Anything richer (pow, sqrt, gcd, log2, ...) is left unextracted on
    purpose: those recurse over [positive] and would hit the
    [match_on_positives_isnt_supported] marker; they can still be
    defined in terms of the operations below. *)

Extract Constant Z.add => "erlang:+/2".
Extract Constant Z.sub => "erlang:-/2".
Extract Constant Z.mul => "erlang:*/2".
Extract Constant Z.opp => "erlang:-/1".
Extract Constant Z.abs => "erlang:abs/1".
Extract Constant Z.max => "erlang:max/2".
Extract Constant Z.min => "erlang:min/2".
Extract Constant Z.eqb => "erlang:=:=/2".
Extract Constant Z.eq_dec => "erlang:=:=/2".
Extract Constant Z.ltb => "erlang:</2".
Extract Constant Z.leb => "erlang:=</2".
Extract Constant Z.gtb => "erlang:>/2".
Extract Constant Z.geb => "erlang:>=/2".
Extract Constant Z.compare => "rocq_shim:z_compare/2".
Extract Constant Z.div => "rocq_shim:z_div/2".
Extract Constant Z.modulo => "rocq_shim:z_mod/2".
Extract Constant Z.quot => "rocq_shim:z_quot/2".
Extract Constant Z.rem => "rocq_shim:z_rem/2".
Extract Constant Z.land => "erlang:band/2".
Extract Constant Z.lor => "erlang:bor/2".
Extract Constant Z.lxor => "erlang:bxor/2".
Extract Constant Z.lnot => "erlang:bnot/1".
Extract Constant Z.shiftl => "erlang:bsl/2".
Extract Constant Z.shiftr => "erlang:bsr/2".
Extract Constant Z.even => "rocq_shim:z_even/1".
Extract Constant Z.odd => "rocq_shim:z_odd/1".
Extract Constant Z.of_nat => "rocq_shim:nat_to_z/1".
Extract Constant Z.to_nat => "rocq_shim:z_to_nat/1".
Extract Constant Z.to_pos => "rocq_shim:z_to_pos/1".

(** ** Positive arithmetic

    [Pos.pred] and [Pos.sub] are clipped at 1, since there is no
    positive zero; the shims encode this.  [Pos.eq_dec] is the [=:=]
    BIF, like [Nat.eq_dec] and [Z.eq_dec].

    [Pos.div], [Pos.land], [Pos.lxor], [Pos.shiftl] etc. are not
    covered: they live in the N module, which has no correct Erlang
    representation yet, and [Pos.shiftl] / [Pos.shiftr] take an N
    shift amount. *)

Extract Constant Pos.add => "erlang:+/2".
Extract Constant Pos.sub => "rocq_shim:pos_sub/2".
Extract Constant Pos.succ => "rocq_shim:pos_succ/1".
Extract Constant Pos.pred => "rocq_shim:pos_pred/1".
Extract Constant Pos.mul => "erlang:*/2".
Extract Constant Pos.min => "erlang:min/2".
Extract Constant Pos.max => "erlang:max/2".
Extract Constant Pos.compare => "rocq_shim:z_compare/2".
Extract Constant Pos.eqb => "erlang:=:=/2".
Extract Constant Pos.eq_dec => "erlang:=:=/2".
Extract Constant Pos.ltb => "erlang:</2".
Extract Constant Pos.leb => "erlang:=</2".
Extract Constant Pos.to_nat => "rocq_shim:pos_to_nat/1".
Extract Constant Pos.of_succ_nat => "rocq_shim:pos_of_succ_nat/1".

(** ** Safe divisions

    The divisions above go through [rocq_shim] because of the
    division-by-zero conventions ([n mod 0 = n] and so on), which the
    Erlang BIFs do not share.  The safe variants below take a witness
    that the divisor is nonzero.  The witness is a proof, so it is
    erased, and the result is a call to the plain BIF: [erlang:div] /
    [erlang:rem] truncate toward zero, which agrees with [Z.quot] /
    [Z.rem], and with [Nat.div] / [Nat.modulo] on nonnegative
    arguments.

    NB: there are no safe [Z.div] / [Z.modulo] here: they round toward
    minus infinity, which no BIF provides, so they keep going through
    [rocq_shim:z_div] / [rocq_shim:z_mod] even when the divisor is
    known to be nonzero. *)

Definition nat_div_safe (a b : nat) (_ : b <> 0) : nat := Nat.div a b.
Extract Constant nat_div_safe => "erlang:div/2".

Definition nat_modulo_safe (a b : nat) (_ : b <> 0) : nat := Nat.modulo a b.
Extract Constant nat_modulo_safe => "erlang:rem/2".

Definition quot_safe (a b : Z) (_ : (b <> 0)%Z) : Z := Z.quot a b.
Extract Constant quot_safe => "erlang:div/2".

Definition rem_safe (a b : Z) (_ : (b <> 0)%Z) : Z := Z.rem a b.
Extract Constant rem_safe => "erlang:rem/2".

Erlang Ignore Function
  Stdlib.Arith.PeanoNat.Nat.measure_induction
  Stdlib.NArith.BinNat.N.measure_induction.

(* Hack: Ignore common stdlib functions that are currently un-translatable *)
Extract Constant Stdlib.Arith.PeanoNat.Nat.measure_induction => "unsupported/0".
Extract Constant Stdlib.NArith.BinNat.N.measure_induction => "unsupported/0".
