A function bound by a constructor pattern is partially applied, but
the constructor field is declared with a type synonym
[Fn := nat -> nat -> nat].  The stored ML type of the field is
[Tglob (Fn, [])]: the synonym is not expanded, so the field looks like
a non-function and no arity is recorded for it.  Expected: [g 1] as an
arity-1 closure and [g] itself, both applied to 9.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_synonym.v

  $ unglue_erl.exe eta_synonym.gluerl
  eta_synonym

Compile:

  $ erlc -W tnat.erl eta_synonym.erl eta_synonym_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(eta_synonym_tests), erlang:halt()."
    Test passed.
