-module(vect_tests).

-include_lib("eunit/include/eunit.hrl").

-define(m, 'my_awesome_lib.vect').
-define(v, 'Stdlib.Vectors.Vector').

roundtrip_test() ->
  ?assertEqual(
     [1, 2, 3],
     ?v:to_list(3, ?m:v3())).

sum_test() ->
  ?assertEqual(
     6,
     ?m:sumv()).
