-module(rocq_shim).

%% API:
-export([nat_compare/2, nat_sub/2, nat_div/2, nat_div2/1]).
-export([z_match/4]).

-export_type([unit/0, option/0, pair/0, result/0]).

%%================================================================================
%% Type declarations
%%================================================================================

-type unit() :: ok.

-type option() :: {value, term()} | undefined.

-type pair() :: {term(), term()}.

-type result() :: {ok, term()} | {error, term()}.

%%================================================================================
%% API functions
%%================================================================================

-spec z_match(
        fun(() -> A),
        fun((pos_integer()) -> A),
        fun((neg_integer()) -> A),
        integer()) ->
        A.
z_match(Z, Pos, Neg, N) ->
  case N of
    0 ->
      Z();
    _ when is_integer(N), N > 0 ->
      Pos(N);
    _ when is_integer(N), N < 0 ->
      Neg(-N)
  end.

-spec nat_compare(non_neg_integer(), non_neg_integer()) -> 'Lt' | 'Eq' | 'Gt'.
nat_compare(A, B) when is_integer(A), is_integer(B), A >= 0, B >= 0 ->
  if A =:= B -> 'Eq';
     A < B   -> 'Lt';
     A > B   -> 'Gt'
  end.

-spec nat_sub(non_neg_integer(), non_neg_integer()) -> non_neg_integer().
nat_sub(A, B) when is_integer(A), is_integer(B), A >= 0, B >= 0 ->
  max(0, A - B);
nat_sub(A, B) ->
  error({badarg, A, B}).

-spec nat_div(non_neg_integer(), non_neg_integer()) -> non_neg_integer().
nat_div(A, B) when is_integer(A), is_integer(B), A >= 0, B >= 0 ->
  case B of
    0 -> 0;
    _ -> A div B
  end.

-spec nat_div2(non_neg_integer()) -> non_neg_integer().
nat_div2(N) ->
  nat_div(N, 2).

%%================================================================================
%% Internal functions
%%================================================================================
