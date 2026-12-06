  $ source ./env.sh

  $ rocq compile -I $TESTDIR constr.v
  't_nat'() ->
    {'S', {'S', 'O'}}.
  't_list'() ->
    {'cons', 'O', {'cons', 'O', 'nil'}}.
