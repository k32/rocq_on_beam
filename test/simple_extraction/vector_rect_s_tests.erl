-module(vector_rect_s_tests).
-include_lib("eunit/include/eunit.hrl").

sumv_test() ->
  ?assertEqual(6, tnat:conv(vector_rect_s:sumv())).
