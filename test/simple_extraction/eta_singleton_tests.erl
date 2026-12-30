-module(eta_singleton_tests).
-include_lib("eunit/include/eunit.hrl").

use_test() ->
  {pair, F1, F2} = eta_singleton:use_box(fun eta_singleton:v/2),
  ?assertEqual(
     {'S', 'O'},
     F1('O')),
  ?assertEqual(
     {'S', {'S', {'S', {'S', 'O'}}}},
     F2('O')).
