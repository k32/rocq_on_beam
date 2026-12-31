-module(let_projection_tests).
-include_lib("eunit/include/eunit.hrl").

getboth_test() ->
  ?assertEqual({pair, 3, 7}, tnat:conv(let_projection:getboth(let_projection:v()))).

getboth2_test() ->
  ?assertEqual({pair, 3, 7}, tnat:conv(let_projection:getboth2(let_projection:v()))).
