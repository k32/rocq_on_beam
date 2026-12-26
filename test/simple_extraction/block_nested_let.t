A let in the value of another let.  Without the block the chain
[_x = _z = a, b, c] binds both variables to [a] and discards [b]:
[(3 + 3 + 3) + (3 + 3 + 3)] was extracted as [(3 + 3) + (3 + 3)].

  $ . ./env.sh

  $ rocq compile -I $TESTDIR block_nested_let.v

  $ cat block_nested_let.gluerl
  -module('block_nested_let').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['three'/0, 'nested'/1, 'add2'/2]).
  
  %% (nat() -> (nat() -> nat()))
  'add2'(_a@0, _b@1) ->
    case _b@1 of
      'O' ->
        _a@0;
      {'S', _@2} ->
        {'S', 'add2'(_a@0, _@2)}
    end.
  
  %% (nat() -> nat())
  'nested'(_a@0) ->
    _x@1 = begin
             _z@2 = 'add2'(_a@0, _a@0),
             'add2'(_z@2, _a@0)
           end,
    'add2'(_x@1, _x@1).
  
  %% nat()
  'three'() ->
    {'S', {'S', {'S', 'O'}}}.
  

  $ unglue_erl.exe block_nested_let.gluerl
  block_nested_let

  $ erlc -W tnat.erl block_nested_let.erl

  $ erl -noshell -eval 'R = try tnat:conv(block_nested_let:nested(block_nested_let:three())) catch C:E -> {C,E} end, io:format("~p~n", [R]), halt().'
  18
