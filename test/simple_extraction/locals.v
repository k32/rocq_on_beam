Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

Module m.
  #[local] Definition foo := S.

  Definition bar a := foo (foo a).
End m.

Extraction m.

Definition refer_local := m.foo.
Definition call_local := m.foo 1.

(* m.foo is not exported - this should fail *)
Fail Extraction refer_local.
Fail Extraction call_local.

Erlang Export m.foo.
Erlang Forced Exports.

Extraction m.

Extraction refer_local.
Extraction call_local.
