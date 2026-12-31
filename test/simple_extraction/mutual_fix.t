  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR mutual_fix.v > extr.hrl

  $ cat extr.hrl
  %% (nat() -> nat())
  't_mutual_fix2'(_a@0) ->
    case _a@0 of
      'O' ->
        'O';
      {'S', _a@1} ->
        't_mutual_fix'(_a@1)
    end.
  
  %% (nat() -> nat())
  't_mutual_fix'(_a@0) ->
    _x@1 = {'S', _a@0},
    case _a@0 of
      'O' ->
        _x@1;
      {'S', _a@2} ->
        't_mutual_fix2'(_a@2)
    end.





Compile:

  $ erlc extr.erl mutual_fix_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(mutual_fix_tests), erlang:halt()."
    Test passed.
