-module(eta_wrapper_tests).
-include_lib("eunit/include/eunit.hrl").

conv(X) ->
  tnat:conv(X).

v_test() ->
  ?assertEqual(1, conv(eta_wrapper:use(eta_wrapper:v()))).

letL_test() ->
  ?assertEqual(2, conv(eta_wrapper:use(eta_wrapper:letL()))).

lamL_test() ->
  ?assertEqual(2, conv(eta_wrapper:use(eta_wrapper:lamL()))).

etaL_test() ->
  ?assertEqual(1, conv(eta_wrapper:use(eta_wrapper:etaL()))).

w1_test() ->
  ?assertEqual(1, conv(eta_wrapper:w1())).

w2_test() ->
  ?assertEqual(5, conv(eta_wrapper:w2(5))).

w3_test() ->
  ?assertEqual(1, conv(eta_wrapper:w3())).

ho_test() ->
  ?assertEqual(2, conv(eta_wrapper:ho())).

bar_test() ->
  ?assertEqual(1, conv(eta_wrapper:bar())).

baz_test() ->
  ?assertEqual(1, conv(eta_wrapper:baz())).

baz2_test() ->
  ?assertEqual(2, conv(eta_wrapper:baz2())).

useu_test() ->
  ?assertEqual(1, conv(eta_wrapper:useu())).

uselamu_test() ->
  ?assertEqual(3, conv(eta_wrapper:uselamu())).

use2_test() ->
  ?assertEqual(2, conv(eta_wrapper:use2(eta_wrapper:v2()))).

use3_test() ->
  ?assertEqual(3, conv(eta_wrapper:use3(eta_wrapper:v3()))).
