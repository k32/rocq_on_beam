Same as eta.t's [t_let_match], but the closure selected by the [match]
is a function bound by a constructor pattern.  [f 1] must become an
arity-1 closure.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_let.v

  $ unglue_erl.exe eta_let.gluerl
  eta_let

Compile:

  $ erlc -W tnat.erl eta_let.erl eta_let_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(eta_let_tests), erlang:halt()."
    Test passed.
