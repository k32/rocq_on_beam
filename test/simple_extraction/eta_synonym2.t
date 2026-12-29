A parameterised type synonym [Endo nat] used directly as the field
type: the stored type is [Tglob (Endo, [nat])], arity 0.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_synonym2.v

  $ unglue_erl.exe eta_synonym2.gluerl
  eta_synonym2

  $ erlc -W tnat.erl eta_synonym2.erl

  $ erl -noshell -eval 'R = try {pair, F1, F2} = eta_synonym2:use(eta_synonym2:v()), {F1(eta_synonym2:nine()), F2(eta_synonym2:one(), eta_synonym2:nine())} catch error:{badarity, _} -> {error, badarity}; C:E -> {C, E} end, io:format("~p~n", [tnat:conv(R)]), halt().'
  {10,10}

