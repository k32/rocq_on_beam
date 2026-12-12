-module(integer_tests).
-include_lib("eunit/include/eunit.hrl").

-define(m, 'my_awesome_lib.integers').

n0_test() ->
  ?assertEqual(0, ?m:n0()).

n2_test() ->
  ?assertEqual(2, ?m:n2()).

n1000_test() ->
  ?assertEqual(1000, ?m:n1000()).

lt1_test_() ->
  [ ?_assert(?m:islt1(0))
  , ?_assert(?m:islt1(1))
  , ?_assertNot(?m:islt1(2))
  ].

large_test() ->
  ?assertEqual(18446744073709551617, ?m:n_large()).

z_test_() ->
  [ ?_assertEqual(0, ?m:z0())
  , ?_assertEqual(
       lists:seq(1, 10),
       ?m:z_pos())
  , ?_assertEqual(
       lists:reverse(lists:seq(-10, -1)),
       ?m:z_neg())
  , ?_assertEqual(
       18446744073709551617,
       ?m:z_large())
  ].

z_match_test_() ->
  [ ?_assertEqual(
       undefined,
       ?m:z_match(0))
  , ?_assertEqual(
       {value, 1},
       ?m:z_match(1))
  , ?_assertEqual(
       {value, 1},
       ?m:z_match(-1))
  ].
