-module(integer_tests).
-include_lib("eunit/include/eunit.hrl").

-define(m, 'Dune_Extraction_lib.theories.integers').

two_test() ->
  ?assertEqual(2, ?m:two()).

lt1_test_() ->
  [ ?_assert(?m:islt1(0))
  , ?_assert(?m:islt1(1))
  , ?_assertNot(?m:islt1(2))
  ].

%% large_test() ->
%%   ?assertEqual(18446744073709551617, ?m:large()).
