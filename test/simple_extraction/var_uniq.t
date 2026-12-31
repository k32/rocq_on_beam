  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR var_uniq.v > extr.hrl

  $ cat extr.hrl
  %% (nat() -> option(nat()))
  't_all_var_suff_unique'(_a@0) ->
    _a@1 = case _a@0 of
             'O' ->
               'None';
             {'S', _a@2} ->
               case _a@2 of
                 'O' ->
                   'None';
                 {'S', _a@3} ->
                   {'Some', _a@3}
               end
           end,
    _f@4 = fun(_a@5) ->
             case _a@5 of
               {'Some', _a@6} ->
                 {'Some', {'S', _a@6}};
               'None' ->
                 'None'
             end
           end,
    _f@4(_f@4(_a@1)).

Compile:

  $ erlc extr.erl var_uniq_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(var_uniq_tests), erlang:halt()."
    Test passed.
