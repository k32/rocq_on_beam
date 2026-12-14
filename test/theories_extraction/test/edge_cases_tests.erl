%% Differential ("oracle") testing of the extracted Erlang code.
%%
%% The Rocq module my_awesome_lib.edge_cases defines, for every function F
%% under test, a companion F_results function whose body is a literal
%% table of entries precomputed by Rocq itself via `Eval vm_compute`
%% (the ground truth).  Each entry has the shape
%% {Arg1, ..., ArgN, Expected}.  Here we apply the extracted F to the
%% extracted arguments and compare the outcome with the table: any
%% mismatch is a translation bug.
-module(edge_cases_tests).
-include_lib("eunit/include/eunit.hrl").

-define(m, 'my_awesome_lib.edge_cases').

%% {Function, Arity}: keep in sync with the *_results tables in
%% test/theories/edge_cases.v.
-define(functions,
        [ {n_add, 2}
        , {n_sub, 2}
        , {n_mul, 2}
        , {n_div, 2}
        , {n_mod, 2}
        , {n_max, 2}
        , {n_min, 2}
        , {n_eqb, 2}
        , {n_ltb, 2}
        , {n_compare, 2}
        , {n_shiftl, 2}
        , {n_shiftr, 2}
        , {n_modulo, 2}
        , {n_sum_upto, 1}
        , {n_ack, 2}
        , {l_map_dbl, 1}
        , {l_len, 1}
        , {l_append, 2}
        , {l_rev_via_fold, 1}
        , {l_map_std, 1}
        , {l_rev, 1}
        , {'l_rev\'', 1}
        , {l_length_std, 1}
        , {l_nth, 3}
        , {o_find, 2}
        , {o_get_or, 2}
        , {p_fst, 1}
        , {p_swap, 1}
        , {b_ops, 2}
        , {z_class, 1}
        , {z_neg_lit, 1}
        , {z_pos_lit, 1}
        , {h_apply_twice, 2}
        , {h_compose, 3}
        , {h_call2, 3}
        , {h_partial_in_body, 1}
        , {h_partial_call, 1}
        , {h_match_call, 2}
        , {mf_even, 1}
        , {pat_deep_s, 1}
        , {pat_cons_cons, 1}
        , {pat_deep_pair, 1}
        , {pat_opt_deep, 1}
        , {ec_add, 2}
        , {ec_caller, 1}
        , {ec_val, 2}
        , {mk, 2}
        , {tm, 1}
        , {z_add, 2}
        , {z_sub, 2}
        , {z_mul, 2}
        , {z_opp, 1}
        , {z_abs, 1}
        , {z_max, 2}
        , {z_min, 2}
        , {z_eqb, 2}
        , {z_ltb, 2}
        , {z_leb, 2}
        , {z_gtb, 2}
        , {z_geb, 2}
        , {z_compare, 2}
        , {z_div, 2}
        , {z_modulo, 2}
        , {z_quot, 2}
        , {z_rem, 2}
        , {z_land, 2}
        , {z_lor, 2}
        , {z_lxor, 2}
        , {z_lnot, 1}
        , {z_shiftl, 2}
        , {z_shiftr, 2}
        , {z_even, 1}
        , {z_odd, 1}
        , {z_pos, 1}
        , {z_neg, 1}
        , {z_of_nat, 1}
        , {z_to_nat, 1}
        , {z_to_pos, 1}
        , {pos_add, 2}
        , {pos_xO, 1}
        , {pos_xI, 1}
        , {pos_sub, 2}
        , {pos_succ, 1}
        , {pos_pred, 1}
        , {pos_mul, 2}
        , {pos_min, 2}
        , {pos_max, 2}
        , {pos_compare, 2}
        , {pos_eqb, 2}
        , {pos_ltb, 2}
        , {pos_leb, 2}
        , {pos_to_nat, 1}
        , {pos_of_succ_nat, 1}
        , {nat_div_safe, 2}
        , {nat_modulo_safe, 2}
        , {quot_safe, 2}
        , {rem_safe, 2}
        ]).

edge_case_test_() ->
    [fun () -> check(F, N) end || {F, N} <- ?functions].

check(F, N) ->
    Entries = apply(?m, results_fun(F), []),
    Failures =
        lists:filtermap(
          fun(Entry) ->
                  {Args, Expected} = entry(N, Entry),
                  Actual = try apply(?m, F, Args)
                          catch Class:Reason:_Stack -> {Class, Reason}
                          end,
                  case Actual of
                      Expected -> false;
                      _        -> {true, {Args, Expected, Actual}}
                  end
          end, Entries),
    case Failures of
        []  -> ok;
        [_ | _] -> erlang:error({edge_case_mismatch, ?m, F, Failures})
    end.

results_fun(F) ->
    list_to_atom(atom_to_list(F) ++ "_results").

%% A Rocq tuple (a1, ..., aN, expected) is left-nested
%% ((a1, ..., aN), expected) and extracts to nested Erlang pairs, so
%% the arguments live inside element(1, Entry) and the expected value
%% is always element(2, Entry).
entry(N, Entry) ->
    {args(N, element(1, Entry)), element(2, Entry)}.

args(1, T) ->
    [T];
args(N, T) ->
    args(N - 1, element(1, T)) ++ [element(2, T)].
