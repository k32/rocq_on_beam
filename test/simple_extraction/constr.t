  $ . ./env.sh

  $ rocq compile -I $TESTDIR constr.v
  %% nat()
  't_nat'() ->
    {'S', {'S', 'O'}}.
  %% list(nat())
  't_list'() ->
    {'cons', 'O', {'cons', 'O', 'nil'}}.
