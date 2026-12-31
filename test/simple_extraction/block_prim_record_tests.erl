-module(block_prim_record_tests).
-include_lib("eunit/include/eunit.hrl").

use_test() ->
  ?assertEqual({pair, 3, 7}, tnat:conv(block_prim_record:use(block_prim_record:v()))).
