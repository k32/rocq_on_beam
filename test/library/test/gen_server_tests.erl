-module(gen_server_tests).
-include_lib("eunit/include/eunit.hrl").

-define(m, 'Dune_Extraction_lib.theories.gen_server_test.LIFO').

basic_test() ->
  {ok, Serv} = gen_server:start_link(?m, [2, 1], []),
  try
    ?assertEqual(2, ?m:get_len(Serv)),
    ?assertEqual(ok, ?m:push(Serv, 3)),
    ?assertEqual(3, ?m:get_len(Serv)),
    ?assertEqual({value, 3}, ?m:pop(Serv)),
    ?assertEqual(2, ?m:get_len(Serv)),
    ?assertEqual(ok, ?m:adrop(Serv)),
    timer:sleep(10),
    ?assertEqual(1, ?m:get_len(Serv)),
    ?assertEqual(ok, ?m:apush(Serv, 2)),
    timer:sleep(10),
    ?assertEqual({value, 2}, ?m:pop(Serv)),
    ?assertEqual({value, 1}, ?m:pop(Serv)),
    ?assertEqual(undefined, ?m:pop(Serv)),
    ?assertEqual(undefined, ?m:pop(Serv))
  after
    gen_server:stop(Serv)
  end.
