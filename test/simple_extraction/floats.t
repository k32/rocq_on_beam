Float literal printing (always in scientific notation, which is a valid
Erlang float literal by construction):

  $ . ./env.sh

  $ rocq compile -I $TESTDIR floats.v 2>/dev/null

  $ cat floats.gluerl
  -module('floats').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['fl_tiny'/1, 'fl_big'/1, 'fl_two'/1, 'fl_one'/1, 'fl_half'/1]).
  
  %% (unit() -> float())
  'fl_half'(_@0) ->
    5.0e-01.
  
  %% (unit() -> float())
  'fl_one'(_@0) ->
    1.0e+00.
  
  %% (unit() -> float())
  'fl_two'(_@0) ->
    2.0e+00.
  
  %% (unit() -> float())
  'fl_big'(_@0) ->
    1.0e+30.
  
  %% (unit() -> float())
  'fl_tiny'(_@0) ->
    1.5e-10.
  

  $ unglue_erl.exe floats.gluerl
  floats

  $ erlc floats.erl

  $ erl -pa . -noshell -eval 'io:format("~p~n", [[floats:fl_half(tt), floats:fl_one(tt), floats:fl_two(tt), floats:fl_big(tt), floats:fl_tiny(tt)]]), halt().'
  [0.5,1.0,2.0,1.0e30,1.5e-10]
