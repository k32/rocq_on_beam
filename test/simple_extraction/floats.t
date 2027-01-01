Float literal printing (always in scientific notation, which is a valid
Erlang float literal by construction):

  $ . ./env.sh

  $ rocq compile -I $TESTDIR floats.v 2>/dev/null

  $ cat floats.gluerl
  -module('floats').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['fl_tiny'/1, 'fl_big'/1, 'fl_two'/1, 'fl_one'/1, 'fl_half'/1]).
  
  %% (unit() -> float())
  'fl_half'(_dummy@0) ->
    5.0e-01.
  
  %% (unit() -> float())
  'fl_one'(_dummy@0) ->
    1.0e+00.
  
  %% (unit() -> float())
  'fl_two'(_dummy@0) ->
    2.0e+00.
  
  %% (unit() -> float())
  'fl_big'(_dummy@0) ->
    1.0e+30.
  
  %% (unit() -> float())
  'fl_tiny'(_dummy@0) ->
    1.5e-10.
  

  $ unglue_erl.exe floats.gluerl
  floats

Compile:

  $ erlc floats.erl floats_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(floats_tests), erlang:halt()."
    Test passed.
