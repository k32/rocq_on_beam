Record with primitive projections: [g 1] must become an arity-1
closure.  Note: Rocq 9 extracts such record patterns as one [let] per
projected field.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_prim_record.v

  $ unglue_erl.exe eta_prim_record.gluerl
  eta_prim_record

Compile:

  $ erlc -W tnat.erl eta_prim_record.erl eta_prim_record_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(eta_prim_record_tests), erlang:halt()."
    Test passed.
