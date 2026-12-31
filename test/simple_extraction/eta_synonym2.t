A parameterised type synonym [Endo nat] used directly as the field
type: the stored type is [Tglob (Endo, [nat])], arity 0.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_synonym2.v

  $ unglue_erl.exe eta_synonym2.gluerl
  eta_synonym2

Compile:

  $ erlc -W tnat.erl eta_synonym2.erl eta_synonym2_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(eta_synonym2_tests), erlang:halt()."
    Test passed.
