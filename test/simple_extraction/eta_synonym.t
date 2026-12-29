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

  $ erlc -W tnat.erl eta_synonym.erl

  $ erl -noshell -eval 'R = try {pair, F1, F2} = eta_synonym:use(eta_synonym:v()), {F1(eta_synonym:nine()), F2(eta_synonym:one(), eta_synonym:nine())} catch error:{badarity, _} -> {error, badarity}; C:E -> {C, E} end, io:format("~p~n", [tnat:conv(R)]), halt().'
  {10,10}

