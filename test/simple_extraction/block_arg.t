A single-branch case and a let in argument position of a call.  They are
printed as statement sequences ("pattern = scrutinee, body" / "x = a,
body"), which must be wrapped in [begin ... end] there; otherwise the
comma splits the call.  Expected: [3 + 1] and [(3 + 3 + 3) + 1].

  $ . ./env.sh

  $ rocq compile -I $TESTDIR block_arg.v

  $ cat block_arg.gluerl
  -module('block_arg').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['three'/0, 'v'/0, 'arg_let'/1, 'arg_case'/1, 'add2'/2]).
  
  %% (nat() -> (nat() -> nat()))
  'add2'(_a@0, _b@1) ->
    case _b@1 of
      'O' ->
        _a@0;
      {'S', _@2} ->
        {'S', 'add2'(_a@0, _@2)}
    end.
  
  %% (P2() -> nat())
  'arg_case'(_r@0) ->
    'add2'(begin
             {'mkP2', _g@1, _@2} = _r@0,
             _g@1
           end, {'S', 'O'}).
  
  %% (nat() -> nat())
  'arg_let'(_a@0) ->
    'add2'(begin
             _z@1 = 'add2'(_a@0, _a@0),
             'add2'(_z@1, _a@0)
           end, {'S', 'O'}).
  
  %% P2()
  'v'() ->
    {'mkP2',
     {'S', {'S', {'S', 'O'}}},
     {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}}.
  
  %% nat()
  'three'() ->
    {'S', {'S', {'S', 'O'}}}.
  

  $ unglue_erl.exe block_arg.gluerl
  block_arg

  $ erlc -W tnat.erl block_arg.erl

  $ erl -noshell -eval 'R = try tnat:conv({block_arg:arg_case(block_arg:v()), block_arg:arg_let(block_arg:three())}) catch C:E -> {C,E} end, io:format("~p~n", [R]), halt().'
  {4,10}
