%% Test helper: convert extracted unary nats to integers, recursively.
-module(tnat).
-export([to_int/1, conv/1]).

to_int('O') ->
  0;
to_int({'S', X}) ->
  1 + to_int(X).

conv('O') ->
  0;
conv({'S', X}) ->
  1 + conv(X);
conv(T) when is_tuple(T) ->
  list_to_tuple([conv(E) || E <- tuple_to_list(T)]);
conv(L) when is_list(L) ->
  [conv(E) || E <- L];
conv(X) ->
  X.
