-module(rocq_shim).

%% API:
-export([nat_compare/2, nat_sub/2, nat_div/2, nat_div2/1, nat_mod/2]).
-export([z_match/4]).
-export([z_compare/2, z_div/2, z_mod/2, z_quot/2, z_rem/2,
         z_even/1, z_odd/1,
         pos_to_z/1, nat_to_z/1, z_to_nat/1, z_to_pos/1,
         pos_succ/1, pos_pred/1, pos_sub/2,
         pos_to_nat/1, pos_of_succ_nat/1]).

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

%% Coq's n mod 0 = n, while erlang:rem/2 raises on division by zero.
%% For nonnegative arguments, rem is the floor modulo.

-spec nat_mod(non_neg_integer(), non_neg_integer()) -> non_neg_integer().
nat_mod(A, 0) -> A;
nat_mod(A, B) -> A rem B.

%%================================================================================
%% Internal functions
%%================================================================================

%%================================================================================
%% Z and positive arithmetic
%%================================================================================

%% Coq's Z.div / Z.modulo round toward minus infinity, while Erlang's
%% div / rem truncate toward zero; and Coq specifies Z.div x 0 = 0 and
%% Z.modulo x 0 = x, while Erlang raises.  Z.quot / Z.rem truncate as
%% Erlang does, but keep the same division-by-zero convention.

-spec z_div(integer(), integer()) -> integer().
z_div(_, 0) -> 0;
z_div(A, B) -> (A - z_mod(A, B)) div B.

-spec z_mod(integer(), integer()) -> integer().
z_mod(A, 0) -> A;
z_mod(A, B) ->
    R = A rem B,
    if R =:= 0 -> 0;
       (R < 0) =/= (B < 0) -> R + B;
       true -> R
    end.

-spec z_quot(integer(), integer()) -> integer().
z_quot(_, 0) -> 0;
z_quot(A, B) -> A div B.

-spec z_rem(integer(), integer()) -> integer().
z_rem(A, 0) -> A;
z_rem(A, B) -> A rem B.

%% Three-way comparison, as the extracted [comparison] constructor.

-spec z_compare(integer(), integer()) -> 'Lt' | 'Eq' | 'Gt'.
z_compare(A, B) when is_integer(A), is_integer(B) ->
    if A < B -> 'Lt';
       A > B -> 'Gt';
       true -> 'Eq'
    end.

-spec z_even(integer()) -> boolean().
z_even(Z) -> Z band 1 =:= 0.

-spec z_odd(integer()) -> boolean().
z_odd(Z) -> Z band 1 =:= 1.

%% Representation identities: a positive / nat is already the Erlang
%% integer of the same value.

-spec pos_to_z(pos_integer()) -> integer().
pos_to_z(P) -> P.

-spec nat_to_z(non_neg_integer()) -> integer().
nat_to_z(N) -> N.

-spec pos_to_nat(pos_integer()) -> non_neg_integer().
pos_to_nat(P) -> P.

%% Coq rounds nonpositive / negative numbers to 1 / 0 here.

-spec z_to_pos(integer()) -> pos_integer().
z_to_pos(Z) when Z < 1 -> 1;
z_to_pos(Z) -> Z.

-spec z_to_nat(integer()) -> non_neg_integer().
z_to_nat(Z) when Z < 0 -> 0;
z_to_nat(Z) -> Z.

%% Coq's Pos.pred and Pos.sub are clipped at 1 (there is no positive
%% zero); Pos.of_succ_nat n is n+1.

-spec pos_succ(pos_integer()) -> pos_integer().
pos_succ(P) -> P + 1.

-spec pos_pred(pos_integer()) -> pos_integer().
pos_pred(P) when P =< 1 -> 1;
pos_pred(P) -> P - 1.

-spec pos_sub(pos_integer(), pos_integer()) -> pos_integer().
pos_sub(A, B) when A =< B -> 1;
pos_sub(A, B) -> A - B.

-spec pos_of_succ_nat(non_neg_integer()) -> pos_integer().
pos_of_succ_nat(N) -> N + 1.
