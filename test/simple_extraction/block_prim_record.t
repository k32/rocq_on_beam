Record fields bound with a [let] under primitive projections (each
[r.(f)] is a single-branch case in the value position of the let).
Expected: the two fields, 3 and 7.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR block_prim_record.v

  $ cat block_prim_record.gluerl
  -module('block_prim_record').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['v'/0, 'use'/1]).
  
  %% (R() -> prod(nat(), nat()))
  'use'(_r@0) ->
    _g@1 = begin
             {'mkR', _rx@2, _@3} = _r@0,
             _rx@2
           end,
    _n@4 = begin
             {'mkR', _@5, _ry@6} = _r@0,
             _ry@6
           end,
    {'pair', _g@1, _n@4}.
  
  %% R()
  'v'() ->
    {'mkR',
     {'S', {'S', {'S', 'O'}}},
     {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}}.
  

  $ unglue_erl.exe block_prim_record.gluerl
  block_prim_record

  $ erlc -W tnat.erl block_prim_record.erl

  $ erl -noshell -eval 'R = try tnat:conv(block_prim_record:use(block_prim_record:v())) catch C:E -> {C,E} end, io:format("~p~n", [R]), halt().'
  {pair,3,7}
