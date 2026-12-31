-module(floats_tests).
-include_lib("eunit/include/eunit.hrl").

literals_test() ->
  ?assertEqual(
     [0.5, 1.0, 2.0, 1.0e30, 1.5e-10],
     [floats:fl_half(tt), floats:fl_one(tt), floats:fl_two(tt),
      floats:fl_big(tt), floats:fl_tiny(tt)]).
