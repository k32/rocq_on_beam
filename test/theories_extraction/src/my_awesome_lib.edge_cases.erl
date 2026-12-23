-module('my_awesome_lib.edge_cases').
-compile([no_auto_import, nowarn_unused_function]).
-export(['res_rem_safe'/0,
         'rem_safe_cases'/0,
         'res_quot_safe'/0,
         'quot_safe_cases'/0,
         'res_nat_modulo_safe'/0,
         'nat_modulo_safe_cases'/0,
         'res_nat_div_safe'/0,
         'nat_div_safe_cases'/0,
         'rem_safe'/2,
         'quot_safe'/2,
         'nat_modulo_safe'/2,
         'nat_div_safe'/2,
         'res_pos_of_succ_nat'/0,
         'pos_of_succ_nat_cases'/0,
         'res_pos_to_nat'/0,
         'pos_to_nat_cases'/0,
         'res_pos_leb'/0,
         'pos_leb_cases'/0,
         'res_pos_ltb'/0,
         'pos_ltb_cases'/0,
         'res_pos_eq_dec'/0,
         'pos_eq_dec_cases'/0,
         'res_pos_eqb'/0,
         'pos_eqb_cases'/0,
         'res_pos_compare'/0,
         'pos_compare_cases'/0,
         'res_pos_max'/0,
         'pos_max_cases'/0,
         'res_pos_min'/0,
         'pos_min_cases'/0,
         'res_pos_mul'/0,
         'pos_mul_cases'/0,
         'res_pos_pred'/0,
         'pos_pred_cases'/0,
         'res_pos_succ'/0,
         'pos_succ_cases'/0,
         'res_pos_sub'/0,
         'pos_sub_cases'/0,
         'res_pos_xI'/0,
         'pos_xI_cases'/0,
         'res_pos_xO'/0,
         'pos_xO_cases'/0,
         'res_pos_add'/0,
         'pos_add_cases'/0,
         'res_z_to_pos'/0,
         'z_to_pos_cases'/0,
         'res_z_to_nat'/0,
         'z_to_nat_cases'/0,
         'res_z_of_nat'/0,
         'z_of_nat_cases'/0,
         'res_z_neg'/0,
         'z_neg_cases'/0,
         'res_z_pos'/0,
         'z_pos_cases'/0,
         'res_z_odd'/0,
         'z_odd_cases'/0,
         'res_z_even'/0,
         'z_even_cases'/0,
         'res_z_shiftr'/0,
         'z_shiftr_cases'/0,
         'res_z_shiftl'/0,
         'z_shiftl_cases'/0,
         'res_z_lnot'/0,
         'z_lnot_cases'/0,
         'res_z_lxor'/0,
         'z_lxor_cases'/0,
         'res_z_lor'/0,
         'z_lor_cases'/0,
         'res_z_land'/0,
         'z_land_cases'/0,
         'res_z_rem'/0,
         'z_rem_cases'/0,
         'res_z_quot'/0,
         'z_quot_cases'/0,
         'res_z_modulo'/0,
         'z_modulo_cases'/0,
         'res_z_div'/0,
         'z_div_cases'/0,
         'res_z_eq_dec'/0,
         'z_eq_dec_cases'/0,
         'res_z_compare'/0,
         'z_compare_cases'/0,
         'res_z_geb'/0,
         'z_geb_cases'/0,
         'res_z_gtb'/0,
         'z_gtb_cases'/0,
         'res_z_leb'/0,
         'z_leb_cases'/0,
         'res_z_ltb'/0,
         'z_ltb_cases'/0,
         'res_z_eqb'/0,
         'z_eqb_cases'/0,
         'res_z_min'/0,
         'z_min_cases'/0,
         'res_z_max'/0,
         'z_max_cases'/0,
         'res_z_abs'/0,
         'z_abs_cases'/0,
         'res_z_opp'/0,
         'z_opp_cases'/0,
         'res_z_mul'/0,
         'z_mul_cases'/0,
         'res_z_sub'/0,
         'z_sub_cases'/0,
         'res_z_add'/0,
         'z_add_cases'/0,
         'res_tm'/0,
         'tm_cases'/0,
         'res_mk'/0,
         'mk_cases'/0,
         'res_ec_val'/0,
         'ec_val_cases'/0,
         'res_ec_caller'/0,
         'ec_caller_cases'/0,
         'res_ec_add'/0,
         'ec_add_cases'/0,
         'res_pat_opt_deep'/0,
         'pat_opt_deep_cases'/0,
         'res_pat_deep_pair'/0,
         'pat_deep_pair_cases'/0,
         'res_pat_cons_cons'/0,
         'pat_cons_cons_cases'/0,
         'res_pat_deep_s'/0,
         'pat_deep_s_cases'/0,
         'res_mf_even'/0,
         'mf_even_cases'/0,
         'res_h_let_partial'/0,
         'h_let_partial_cases'/0,
         'res_h_partial_call'/0,
         'h_partial_call_cases'/0,
         'res_h_partial_in_body'/0,
         'h_partial_in_body_cases'/0,
         'res_h_call2'/0,
         'h_call2_cases'/0,
         'res_h_compose'/0,
         'h_compose_cases'/0,
         'res_h_apply_twice'/0,
         'h_apply_twice_cases'/0,
         'res_z_pos_lit'/0,
         'z_pos_lit_cases'/0,
         'res_z_neg_lit'/0,
         'z_neg_lit_cases'/0,
         'res_z_class'/0,
         'z_class_cases'/0,
         'res_b_ops'/0,
         'b_ops_cases'/0,
         'res_p_swap'/0,
         'p_swap_cases'/0,
         'res_p_fst'/0,
         'p_fst_cases'/0,
         'res_o_get_or'/0,
         'o_get_or_cases'/0,
         'res_o_find'/0,
         'o_find_cases'/0,
         'res_l_nth'/0,
         'l_nth_cases'/0,
         'res_l_length_std'/0,
         'l_length_std_cases'/0,
         'res_l_rev\''/0,
         'l_rev\'_cases'/0,
         'res_l_rev'/0,
         'l_rev_cases'/0,
         'res_l_map_std'/0,
         'l_map_std_cases'/0,
         'res_l_rev_via_fold'/0,
         'l_rev_via_fold_cases'/0,
         'res_l_append'/0,
         'l_append_cases'/0,
         'res_l_len'/0,
         'l_len_cases'/0,
         'res_l_map_dbl'/0,
         'l_map_dbl_cases'/0,
         'res_n_let_fix'/0,
         'n_let_fix_cases'/0,
         'res_n_ack'/0,
         'n_ack_cases'/0,
         'res_n_sum_upto'/0,
         'n_sum_upto_cases'/0,
         'res_n_modulo'/0,
         'n_modulo_cases'/0,
         'res_n_shiftr'/0,
         'n_shiftr_cases'/0,
         'res_n_shiftl'/0,
         'n_shiftl_cases'/0,
         'res_n_eq_dec'/0,
         'n_eq_dec_cases'/0,
         'res_n_compare'/0,
         'n_compare_cases'/0,
         'res_n_ltb'/0,
         'n_ltb_cases'/0,
         'res_n_eqb'/0,
         'n_eqb_cases'/0,
         'res_n_min'/0,
         'n_min_cases'/0,
         'res_n_max'/0,
         'n_max_cases'/0,
         'res_n_mod'/0,
         'n_mod_cases'/0,
         'res_n_div'/0,
         'n_div_cases'/0,
         'res_n_mul'/0,
         'n_mul_cases'/0,
         'res_n_sub'/0,
         'n_sub_cases'/0,
         'res_n_add'/0,
         'n_add_cases'/0,
         'h_add10'/2,
         'h_gt10'/1,
         'h_sqr'/1,
         'h_dbl'/1,
         'h_add1'/1,
         'pos_of_succ_nat'/1,
         'pos_to_nat'/1,
         'pos_leb'/2,
         'pos_ltb'/2,
         'pos_eq_dec'/2,
         'pos_eqb'/2,
         'pos_compare'/2,
         'pos_max'/2,
         'pos_min'/2,
         'pos_mul'/2,
         'pos_pred'/1,
         'pos_succ'/1,
         'pos_xI'/1,
         'pos_xO'/1,
         'pos_sub'/2,
         'pos_add'/2,
         'z_to_pos'/1,
         'z_to_nat'/1,
         'z_of_nat'/1,
         'z_neg'/1,
         'z_pos'/1,
         'z_odd'/1,
         'z_even'/1,
         'z_shiftr'/2,
         'z_shiftl'/2,
         'z_lnot'/1,
         'z_lxor'/2,
         'z_lor'/2,
         'z_land'/2,
         'z_rem'/2,
         'z_quot'/2,
         'z_modulo'/2,
         'z_div'/2,
         'z_eq_dec'/2,
         'z_compare'/2,
         'z_geb'/2,
         'z_gtb'/2,
         'z_leb'/2,
         'z_ltb'/2,
         'z_eqb'/2,
         'z_min'/2,
         'z_max'/2,
         'z_abs'/1,
         'z_opp'/1,
         'z_mul'/2,
         'z_sub'/2,
         'z_add'/2,
         'tm'/1,
         'mk'/2,
         'two_rec'/3,
         'two_rect'/3,
         'ec_val'/2,
         'ec_caller'/1,
         'ec_add'/2,
         'pat_opt_deep'/1,
         'pat_deep_pair'/1,
         'pat_cons_cons'/1,
         'pat_deep_s'/1,
         'mf_odd'/1,
         'mf_even'/1,
         'h_let_partial'/2,
         'h_add100'/3,
         'h_partial_call'/1,
         'h_partial_in_body'/1,
         'h_call2'/3,
         'h_compose'/3,
         'h_apply_twice'/2,
         'z_pos_lit'/1,
         'z_neg_lit'/1,
         'z_class'/1,
         'b_ops'/2,
         'p_swap'/1,
         'p_fst'/1,
         'o_get_or'/2,
         'o_find'/2,
         'l_nth'/3,
         'l_length_std'/1,
         'l_rev\''/1,
         'l_rev'/1,
         'l_map_std'/1,
         'l_rev_via_fold'/1,
         'l_append'/2,
         'l_len'/1,
         'l_map_dbl'/1,
         'n_let_fix'/2,
         'n_ack'/2,
         'n_sum_upto'/1,
         'n_modulo'/2,
         'n_shiftr'/2,
         'n_eq_dec'/2,
         'n_shiftl'/2,
         'n_compare'/2,
         'n_ltb'/2,
         'n_eqb'/2,
         'n_min'/2,
         'n_max'/2,
         'n_mod'/2,
         'n_div'/2,
         'n_mul'/2,
         'n_sub'/2,
         'n_add'/2,
         'oracle'/2
         ]).

%% ((_1 -> _2) -> (list(_1) -> list(prod(_1, _2))))
'oracle'(_f@0, _args@1) ->
  'Corelib.Lists.ListDef':'map'(fun(_a@2) ->
                                  {_a@2, _f@0(_a@2)}
                                end, _args@1).

%% (nat() -> (nat() -> nat()))
'n_add'(_eta@0, _eta@1) ->
  'erlang':'+'(_eta@0, _eta@1).

%% (nat() -> (nat() -> nat()))
'n_sub'(_eta@0, _eta@1) ->
  'rocq_shim':'nat_sub'(_eta@0, _eta@1).

%% (nat() -> (nat() -> nat()))
'n_mul'(_eta@0, _eta@1) ->
  'erlang':'*'(_eta@0, _eta@1).

%% (nat() -> (nat() -> nat()))
'n_div'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'div'(_eta@0, _eta@1).

%% (nat() -> (nat() -> nat()))
'n_mod'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'modulo'(_eta@0, _eta@1).

%% (nat() -> (nat() -> nat()))
'n_max'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'max'(_eta@0, _eta@1).

%% (nat() -> (nat() -> nat()))
'n_min'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'min'(_eta@0, _eta@1).

%% (nat() -> (nat() -> bool()))
'n_eqb'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'eqb'(_eta@0, _eta@1).

%% (nat() -> (nat() -> bool()))
'n_ltb'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'ltb'(_eta@0, _eta@1).

%% (nat() -> (nat() -> comparison()))
'n_compare'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'compare'(_eta@0, _eta@1).

%% (nat() -> (nat() -> nat()))
'n_shiftl'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'shiftl'(_eta@0, _eta@1).

%% (nat() -> (nat() -> bool()))
'n_eq_dec'(_a@0, _b@1) ->
  case 'erlang':'=:='(_a@0, _b@1) of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (nat() -> (nat() -> nat()))
'n_shiftr'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'shiftr'(_eta@0, _eta@1).

%% (nat() -> (nat() -> nat()))
'n_modulo'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'modulo'(_eta@0, _eta@1).

%% (nat() -> nat())
'n_sum_upto'(_n@0) ->
  case _n@0 of
    0 ->
      0;
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _k@1 = _S@2 - 1,
      'erlang':'+'('erlang':'+'(_k@1, 1), 'n_sum_upto'(_k@1))
  end.

%% (nat() -> (nat() -> nat()))
'n_ack'(_m@0, _n@1) ->
  case _m@0 of
    0 ->
      'erlang':'+'(_n@1, 1);
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _@2 = _S@7 - 1,
      (fun _fix@3(_k@4) ->
         case _k@4 of
           0 ->
             'n_ack'(_@2, 1);
           _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
             _@5 = _S@6 - 1,
             'n_ack'(_@2, _fix@3(_@5))
         end
       end)(_n@1)
  end.

%% (nat() -> (nat() -> prod(nat(), nat())))
'n_let_fix'(_n@0, _k@1) ->
  _v@2 = 'erlang':'+'(_k@1, 1),
  _addv@3 = fun _fix@4(_a@5, _b@6) ->
              case _a@5 of
                0 ->
                  'erlang':'+'(_b@6, _v@2);
                _S@8 when erlang:is_integer(_S@8), _S@8 > 0 ->
                  _@7 = _S@8 - 1,
                  _fix@4(_@7, 'erlang':'+'(_b@6, 1))
              end
            end,
  {_addv@3(_n@0, 0), _addv@3(_n@0, _k@1)}.

%% (list(nat()) -> list(nat()))
'l_map_dbl'(_l@0) ->
  case _l@0 of
    [] ->
      [];
    [_x@1 | _rest@2] ->
      ['erlang':'+'(_x@1, _x@1) | 'l_map_dbl'(_rest@2)]
  end.

%% (list(nat()) -> nat())
'l_len'(_l@0) ->
  case _l@0 of
    [] ->
      0;
    [_@1 | _rest@2] ->
      'erlang':'+'('l_len'(_rest@2), 1)
  end.

%% (list(nat()) -> (list(nat()) -> list(nat())))
'l_append'(_a@0, _b@1) ->
  case _a@0 of
    [] ->
      _b@1;
    [_x@2 | _rest@3] ->
      [_x@2 | 'l_append'(_rest@3, _b@1)]
  end.

%% (list(nat()) -> list(nat()))
'l_rev_via_fold'(_l@0) ->
  'Stdlib.Lists.List':'fold_left'(fun(_acc@1, _x@2) ->
                                    [_x@2 | _acc@1]
                                  end, [], _l@0).

%% (list(nat()) -> list(nat()))
'l_map_std'(_l@0) ->
  'Corelib.Lists.ListDef':'map'(fun(_x@1) ->
                                  'erlang':'*'(_x@1, 2)
                                end, _l@0).

%% (list(nat()) -> list(nat()))
'l_rev'(_eta@0) ->
  'lists':'reverse'(_eta@0).

%% (list(nat()) -> list(nat()))
'l_rev\''(_eta@0) ->
  'lists':'reverse'(_eta@0).

%% (list(nat()) -> nat())
'l_length_std'(_eta@0) ->
  'erlang':'length'(_eta@0).

%% (nat() -> (list(nat()) -> (nat() -> nat())))
'l_nth'(_default@0, _l@1, _n@2) ->
  case _l@1 of
    [] ->
      _default@0;
    [_x@3 | _rest@4] ->
      case _n@2 of
        0 ->
          _x@3;
        _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
          _k@5 = _S@6 - 1,
          'l_nth'(_default@0, _rest@4, _k@5)
      end
  end.

%% ((nat() -> bool()) -> (list(nat()) -> option(nat())))
'o_find'(_pred@0, _l@1) ->
  case _l@1 of
    [] ->
      'undefined';
    [_x@2 | _rest@3] ->
      case _pred@0(_x@2) of
        'true' ->
          {'value', _x@2};
        'false' ->
          'o_find'(_pred@0, _rest@3)
      end
  end.

%% (nat() -> (option(nat()) -> nat()))
'o_get_or'(_d@0, _o@1) ->
  case _o@1 of
    {'value', _x@2} ->
      _x@2;
    'undefined' ->
      _d@0
  end.

%% (prod(_1, _2) -> _1)
'p_fst'(_p@0) ->
  {_a@1, _@2} = _p@0,
  _a@1.

%% (prod(_1, _2) -> prod(_2, _1))
'p_swap'(_p@0) ->
  {_a@1, _b@2} = _p@0,
  {_b@2, _a@1}.

%% (bool() -> (bool() -> bool()))
'b_ops'(_a@0, _b@1) ->
  ('erlang':'not'(_a@0)) andalso ('erlang':'xor'(_a@0, (_b@1) orelse (_a@0))).

%% (Z() -> nat())
'z_class'(_z@0) ->
  (rocq_shim:z_match)(fun() ->
                        0
                      end, fun(_@1) ->
                             1
                           end, fun(_@2) ->
                                  2
                                end, _z@0).

%% (unit() -> Z())
'z_neg_lit'(_@0) ->
  -3.

%% (unit() -> Z())
'z_pos_lit'(_@0) ->
  18446744073709551617.

%% ((nat() -> nat()) -> (nat() -> nat()))
'h_apply_twice'(_f@0, _x@1) ->
  _f@0(_f@0(_x@1)).

%% ((nat() -> nat()) -> ((nat() -> nat()) -> (nat() -> nat())))
'h_compose'(_f@0, _g@1, _x@2) ->
  _f@0(_g@1(_x@2)).

%% ((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat())))
'h_call2'(_f@0, _x@1, _y@2) ->
  'erlang':'+'(_f@0(_x@1, _y@2), _f@0(_y@2, _x@1)).

%% (nat() -> nat())
'h_partial_in_body'(_x@0) ->
  _f@1 = fun(_y@2) ->
           'erlang':'+'(_y@2, 3)
         end,
  'erlang':'+'(_f@1(_x@0), _f@1('erlang':'+'(_x@0, 1))).

%% (nat() -> nat())
'h_partial_call'(_x@0) ->
  _g@1 = fun(_eta@2) ->
           'Stdlib.Arith.PeanoNat.Nat':'add'(3, _eta@2)
         end,
  'erlang':'+'(_g@1(_x@0), _g@1('erlang':'+'(_x@0, 1))).

%% (nat() -> (nat() -> (nat() -> nat())))
'h_add100'(_a@0, _b@1, _c@2) ->
  'erlang':'+'('erlang':'+'('erlang':'*'(_a@0, 100), 'erlang':'*'(_b@1, 10)),
               _c@2).

%% (nat() -> (nat() -> prod(nat(), nat())))
'h_let_partial'(_a@0, _b@1) ->
  _f@2 = fun(_eta@3, _eta@4) ->
           'h_add100'(_a@0, _eta@3, _eta@4)
         end,
  {'h_apply_twice'(fun(_eta@5) ->
                     _f@2(_b@1, _eta@5)
                   end, 5), _f@2(_b@1, 1)}.

%% (nat() -> bool())
'mf_even'(_n@0) ->
  case _n@0 of
    0 ->
      'true';
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _k@1 = _S@2 - 1,
      'mf_odd'(_k@1)
  end.

%% (nat() -> bool())
'mf_odd'(_n@0) ->
  case _n@0 of
    0 ->
      'false';
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _k@1 = _S@2 - 1,
      'mf_even'(_k@1)
  end.

%% (nat() -> nat())
'pat_deep_s'(_n@0) ->
  case _n@0 of
    0 ->
      0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@1 = _S@4 - 1,
      case _n0@1 of
        0 ->
          0;
        _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
          _k@2 = _S@3 - 1,
          _k@2
      end
  end.

%% (list(nat()) -> nat())
'pat_cons_cons'(_l@0) ->
  case _l@0 of
    [] ->
      0;
    [_a@1 | _l0@2] ->
      case _l0@2 of
        [] ->
          0;
        [_b@3 | _@4] ->
          'erlang':'+'(_a@1, _b@3)
      end
  end.

%% (prod(prod(nat(), nat()), nat()) -> nat())
'pat_deep_pair'(_p@0) ->
  {_p0@1, _c@2} = _p@0,
  {_a@3, _b@4} = _p0@1,
  'erlang':'+'('erlang':'+'(_a@3, _b@4), _c@2).

%% (option(option(nat())) -> nat())
'pat_opt_deep'(_o@0) ->
  case _o@0 of
    {'value', _o0@1} ->
      case _o0@1 of
        {'value', _x@2} ->
          _x@2;
        'undefined' ->
          1
      end;
    'undefined' ->
      0
  end.

%% (nat() -> (nat() -> nat()))
'ec_add'(_eta@0, _eta@1) ->
  'erlang':'+'(_eta@0, _eta@1).

%% (nat() -> nat())
'ec_caller'(_x@0) ->
  'ec_add'(_x@0, 1).

%% (nat() -> (nat() -> nat()))
'ec_val'(_eta@0, _eta@1) ->
  'erlang':'+'(_eta@0, _eta@1).

%% ((nat() -> (nat() -> _1)) -> (_1 -> (two() -> _1)))
'two_rect'(_mkTwo@0, _twoUnit@1, _t@2) ->
  (edge_case_match:two_match)(fun(_a@3, _b@4) ->
                                _mkTwo@0(_a@3, _b@4)
                              end, fun() ->
                                     _twoUnit@1
                                   end,
                              _t@2).

%% ((nat() -> (nat() -> _1)) -> (_1 -> (two() -> _1)))
'two_rec'(_mkTwo@0, _twoUnit@1, _t@2) ->
  (edge_case_match:two_match)(fun(_a@3, _b@4) ->
                                _mkTwo@0(_a@3, _b@4)
                              end, fun() ->
                                     _twoUnit@1
                                   end,
                              _t@2).

%% (nat() -> (nat() -> two()))
'mk'(_a@0, _b@1) ->
  {'mkTwo', _a@0, _b@1}.

%% (two() -> nat())
'tm'(_t@0) ->
  (edge_case_match:two_match)(fun(_a@1, _b@2) ->
                                'erlang':'+'('erlang':'*'(_a@1, 10), _b@2)
                              end, fun() ->
                                     0
                                   end,
                              _t@0).

%% (Z() -> (Z() -> Z()))
'z_add'(_eta@0, _eta@1) ->
  'erlang':'+'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_sub'(_eta@0, _eta@1) ->
  'erlang':'-'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_mul'(_eta@0, _eta@1) ->
  'erlang':'*'(_eta@0, _eta@1).

%% (Z() -> Z())
'z_opp'(_eta@0) ->
  'erlang':'-'(_eta@0).

%% (Z() -> Z())
'z_abs'(_eta@0) ->
  'erlang':'abs'(_eta@0).

%% (Z() -> (Z() -> Z()))
'z_max'(_eta@0, _eta@1) ->
  'erlang':'max'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_min'(_eta@0, _eta@1) ->
  'erlang':'min'(_eta@0, _eta@1).

%% (Z() -> (Z() -> bool()))
'z_eqb'(_eta@0, _eta@1) ->
  'erlang':'=:='(_eta@0, _eta@1).

%% (Z() -> (Z() -> bool()))
'z_ltb'(_eta@0, _eta@1) ->
  'erlang':'<'(_eta@0, _eta@1).

%% (Z() -> (Z() -> bool()))
'z_leb'(_eta@0, _eta@1) ->
  'erlang':'=<'(_eta@0, _eta@1).

%% (Z() -> (Z() -> bool()))
'z_gtb'(_eta@0, _eta@1) ->
  'erlang':'>'(_eta@0, _eta@1).

%% (Z() -> (Z() -> bool()))
'z_geb'(_eta@0, _eta@1) ->
  'erlang':'>='(_eta@0, _eta@1).

%% (Z() -> (Z() -> comparison()))
'z_compare'(_eta@0, _eta@1) ->
  'rocq_shim':'z_compare'(_eta@0, _eta@1).

%% (Z() -> (Z() -> bool()))
'z_eq_dec'(_a@0, _b@1) ->
  case 'erlang':'=:='(_a@0, _b@1) of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (Z() -> (Z() -> Z()))
'z_div'(_eta@0, _eta@1) ->
  'rocq_shim':'z_div'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_modulo'(_eta@0, _eta@1) ->
  'rocq_shim':'z_mod'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_quot'(_eta@0, _eta@1) ->
  'rocq_shim':'z_quot'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_rem'(_eta@0, _eta@1) ->
  'rocq_shim':'z_rem'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_land'(_eta@0, _eta@1) ->
  'erlang':'band'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_lor'(_eta@0, _eta@1) ->
  'erlang':'bor'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_lxor'(_eta@0, _eta@1) ->
  'erlang':'bxor'(_eta@0, _eta@1).

%% (Z() -> Z())
'z_lnot'(_eta@0) ->
  'erlang':'bnot'(_eta@0).

%% (Z() -> (Z() -> Z()))
'z_shiftl'(_eta@0, _eta@1) ->
  'erlang':'bsl'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'z_shiftr'(_eta@0, _eta@1) ->
  'erlang':'bsr'(_eta@0, _eta@1).

%% (Z() -> bool())
'z_even'(_eta@0) ->
  'rocq_shim':'z_even'(_eta@0).

%% (Z() -> bool())
'z_odd'(_eta@0) ->
  'rocq_shim':'z_odd'(_eta@0).

%% (positive() -> Z())
'z_pos'(_p@0) ->
  _p@0.

%% (positive() -> Z())
'z_neg'(_p@0) ->
  'erlang':'-'(_p@0).

%% (nat() -> Z())
'z_of_nat'(_eta@0) ->
  'rocq_shim':'nat_to_z'(_eta@0).

%% (Z() -> nat())
'z_to_nat'(_eta@0) ->
  'rocq_shim':'z_to_nat'(_eta@0).

%% (Z() -> positive())
'z_to_pos'(_eta@0) ->
  'rocq_shim':'z_to_pos'(_eta@0).

%% (positive() -> (positive() -> positive()))
'pos_add'(_eta@0, _eta@1) ->
  'erlang':'+'(_eta@0, _eta@1).

%% (positive() -> (positive() -> positive()))
'pos_sub'(_eta@0, _eta@1) ->
  'rocq_shim':'pos_sub'(_eta@0, _eta@1).

%% (positive() -> positive())
'pos_xO'(_p@0) ->
  'erlang':'*'(_p@0, 2).

%% (positive() -> positive())
'pos_xI'(_p@0) ->
  'erlang':'+'('erlang':'*'(_p@0, 2), 1).

%% (positive() -> positive())
'pos_succ'(_eta@0) ->
  'rocq_shim':'pos_succ'(_eta@0).

%% (positive() -> positive())
'pos_pred'(_eta@0) ->
  'rocq_shim':'pos_pred'(_eta@0).

%% (positive() -> (positive() -> positive()))
'pos_mul'(_eta@0, _eta@1) ->
  'erlang':'*'(_eta@0, _eta@1).

%% (positive() -> (positive() -> positive()))
'pos_min'(_eta@0, _eta@1) ->
  'erlang':'min'(_eta@0, _eta@1).

%% (positive() -> (positive() -> positive()))
'pos_max'(_eta@0, _eta@1) ->
  'erlang':'max'(_eta@0, _eta@1).

%% (positive() -> (positive() -> comparison()))
'pos_compare'(_eta@0, _eta@1) ->
  'rocq_shim':'z_compare'(_eta@0, _eta@1).

%% (positive() -> (positive() -> bool()))
'pos_eqb'(_eta@0, _eta@1) ->
  'erlang':'=:='(_eta@0, _eta@1).

%% (positive() -> (positive() -> bool()))
'pos_eq_dec'(_a@0, _b@1) ->
  case 'erlang':'=:='(_a@0, _b@1) of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (positive() -> (positive() -> bool()))
'pos_ltb'(_eta@0, _eta@1) ->
  'erlang':'<'(_eta@0, _eta@1).

%% (positive() -> (positive() -> bool()))
'pos_leb'(_eta@0, _eta@1) ->
  'erlang':'=<'(_eta@0, _eta@1).

%% (positive() -> nat())
'pos_to_nat'(_eta@0) ->
  'rocq_shim':'pos_to_nat'(_eta@0).

%% (nat() -> positive())
'pos_of_succ_nat'(_eta@0) ->
  'rocq_shim':'pos_of_succ_nat'(_eta@0).

%% (nat() -> nat())
'h_add1'(_x@0) ->
  'erlang':'+'(_x@0, 1).

%% (nat() -> nat())
'h_dbl'(_x@0) ->
  'erlang':'*'(_x@0, 2).

%% (nat() -> nat())
'h_sqr'(_x@0) ->
  'erlang':'*'(_x@0, _x@0).

%% (nat() -> bool())
'h_gt10'(_x@0) ->
  'Stdlib.Arith.PeanoNat.Nat':'ltb'(10, _x@0).

%% (nat() -> (nat() -> nat()))
'h_add10'(_a@0, _b@1) ->
  'erlang':'+'('erlang':'*'(_a@0, 10), _b@1).

%% list(prod(prod(nat(), nat()), nat()))
'n_add_cases'() ->
  [{{1, 2}, 3} | [{{0, 5}, 5} | [{{7, 8}, 15} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_add'() ->
  {fun 'n_add'/2, fun 'n_add_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_sub_cases'() ->
  [{{3, 1}, 2} | [{{1, 5}, 0} | [{{0, 0}, 0} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_sub'() ->
  {fun 'n_sub'/2, fun 'n_sub_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_mul_cases'() ->
  [{{3, 4}, 12} | [{{0, 9}, 0} | [{{7, 6}, 42} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_mul'() ->
  {fun 'n_mul'/2, fun 'n_mul_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_div_cases'() ->
  [{{7, 2}, 3} | [{{0, 3}, 0} | [{{9, 3}, 3} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_div'() ->
  {fun 'n_div'/2, fun 'n_div_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_mod_cases'() ->
  [{{7, 2}, 1} | [{{9, 3}, 0} | [{{5, 4}, 1} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_mod'() ->
  {fun 'n_mod'/2, fun 'n_mod_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_max_cases'() ->
  [{{3, 9}, 9} | [{{9, 3}, 9} | [{{4, 4}, 4} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_max'() ->
  {fun 'n_max'/2, fun 'n_max_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_min_cases'() ->
  [{{3, 9}, 3} | [{{9, 3}, 3} | [{{4, 4}, 4} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_min'() ->
  {fun 'n_min'/2, fun 'n_min_cases'/0}.

%% list(prod(prod(nat(), nat()), bool()))
'n_eqb_cases'() ->
  [{{3, 3}, 'true'} | [{{3, 4}, 'false'} | [{{0, 0}, 'true'} | []]]].

%% prod((nat() -> (nat() -> bool())), list(prod(prod(nat(), nat()), bool())))
'res_n_eqb'() ->
  {fun 'n_eqb'/2, fun 'n_eqb_cases'/0}.

%% list(prod(prod(nat(), nat()), bool()))
'n_ltb_cases'() ->
  [{{3, 4}, 'true'} | [{{4, 3}, 'false'} | [{{3, 3}, 'false'} | []]]].

%% prod((nat() -> (nat() -> bool())), list(prod(prod(nat(), nat()), bool())))
'res_n_ltb'() ->
  {fun 'n_ltb'/2, fun 'n_ltb_cases'/0}.

%% list(prod(prod(nat(), nat()), comparison()))
'n_compare_cases'() ->
  [{{3, 4}, 'Lt'} | [{{4, 3}, 'Gt'} | [{{5, 5}, 'Eq'} | []]]].

%% prod((nat() -> (nat() -> comparison())),
%%      list(prod(prod(nat(), nat()), comparison())))
'res_n_compare'() ->
  {fun 'n_compare'/2, fun 'n_compare_cases'/0}.

%% list(prod(prod(nat(), nat()), bool()))
'n_eq_dec_cases'() ->
  [{{0, 0}, 'true'} |
   [{{7, 7}, 'true'} |
    [{{3, 4}, 'false'} |
     [{{1234, 4321}, 'false'} | [{{100000, 100000}, 'true'} | []]]]]].

%% prod((nat() -> (nat() -> bool())), list(prod(prod(nat(), nat()), bool())))
'res_n_eq_dec'() ->
  {fun 'n_eq_dec'/2, fun 'n_eq_dec_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_shiftl_cases'() ->
  [{{3, 2}, 12} | [{{0, 5}, 0} | [{{5, 0}, 5} | [{{1, 10}, 1024} | []]]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_shiftl'() ->
  {fun 'n_shiftl'/2, fun 'n_shiftl_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_shiftr_cases'() ->
  [{{5, 1}, 2} | [{{5, 10}, 0} | [{{0, 3}, 0} | [{{1024, 3}, 128} | []]]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_shiftr'() ->
  {fun 'n_shiftr'/2, fun 'n_shiftr_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_modulo_cases'() ->
  [{{7, 2}, 1} |
   [{{9, 3}, 0} | [{{5, 4}, 1} | [{{5, 0}, 5} | [{{0, 3}, 0} | []]]]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_modulo'() ->
  {fun 'n_modulo'/2, fun 'n_modulo_cases'/0}.

%% list(prod(nat(), nat()))
'n_sum_upto_cases'() ->
  [{0, 0} | [{1, 1} | [{10, 55} | [{100, 5050} | []]]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_n_sum_upto'() ->
  {fun 'n_sum_upto'/1, fun 'n_sum_upto_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'n_ack_cases'() ->
  [{{1, 1}, 3} | [{{2, 2}, 7} | [{{3, 3}, 61} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_n_ack'() ->
  {fun 'n_ack'/2, fun 'n_ack_cases'/0}.

%% list(prod(prod(nat(), nat()), prod(nat(), nat())))
'n_let_fix_cases'() ->
  [{{3, 4}, {8, 12}} |
   [{{0, 0}, {1, 1}} | [{{2, 0}, {3, 3}} | [{{0, 5}, {6, 11}} | []]]]].

%% prod((nat() -> (nat() -> prod(nat(), nat()))),
%%      list(prod(prod(nat(), nat()), prod(nat(), nat()))))
'res_n_let_fix'() ->
  {fun 'n_let_fix'/2, fun 'n_let_fix_cases'/0}.

%% list(prod(list(nat()), list(nat())))
'l_map_dbl_cases'() ->
  [{[], []} |
   [{[1 | []], [2 | []]} |
    [{[1 | [2 | [3 | []]]], [2 | [4 | [6 | []]]]} | []]]].

%% prod((list(nat()) -> list(nat())), list(prod(list(nat()), list(nat()))))
'res_l_map_dbl'() ->
  {fun 'l_map_dbl'/1, fun 'l_map_dbl_cases'/0}.

%% list(prod(list(nat()), nat()))
'l_len_cases'() ->
  [{[], 0} | [{[4 | []], 1} | [{[1 | [2 | [3 | []]]], 3} | []]]].

%% prod((list(nat()) -> nat()), list(prod(list(nat()), nat())))
'res_l_len'() ->
  {fun 'l_len'/1, fun 'l_len_cases'/0}.

%% list(prod(prod(list(nat()), list(nat())), list(nat())))
'l_append_cases'() ->
  [{{[], [9 | []]}, [9 | []]} |
   [{{[1 | [2 | []]], [3 | [4 | []]]}, [1 | [2 | [3 | [4 | []]]]]} | []]].

%% prod((list(nat()) -> (list(nat()) -> list(nat()))),
%%      list(prod(prod(list(nat()), list(nat())), list(nat()))))
'res_l_append'() ->
  {fun 'l_append'/2, fun 'l_append_cases'/0}.

%% list(prod(list(nat()), list(nat())))
'l_rev_via_fold_cases'() ->
  [{[], []} | [{[1 | [2 | [3 | []]]], [1 | [2 | [3 | []]]]} | []]].

%% prod((list(nat()) -> list(nat())), list(prod(list(nat()), list(nat()))))
'res_l_rev_via_fold'() ->
  {fun 'l_rev_via_fold'/1, fun 'l_rev_via_fold_cases'/0}.

%% list(prod(list(nat()), list(nat())))
'l_map_std_cases'() ->
  [{[], []} | [{[1 | [2 | [3 | []]]], [2 | [4 | [6 | []]]]} | []]].

%% prod((list(nat()) -> list(nat())), list(prod(list(nat()), list(nat()))))
'res_l_map_std'() ->
  {fun 'l_map_std'/1, fun 'l_map_std_cases'/0}.

%% list(prod(list(nat()), list(nat())))
'l_rev_cases'() ->
  [{[], []} |
   [{[1 | []], [1 | []]} |
    [{[1 | [2 | [3 | [4 | [5 | []]]]]], [5 | [4 | [3 | [2 | [1 | []]]]]]} |
     []]]].

%% prod((list(nat()) -> list(nat())), list(prod(list(nat()), list(nat()))))
'res_l_rev'() ->
  {fun 'l_rev'/1, fun 'l_rev_cases'/0}.

%% list(prod(list(nat()), list(nat())))
'l_rev\'_cases'() ->
  [{[], []} |
   [{[1 | []], [1 | []]} |
    [{[1 | [2 | [3 | [4 | [5 | []]]]]], [5 | [4 | [3 | [2 | [1 | []]]]]]} |
     []]]].

%% prod((list(nat()) -> list(nat())), list(prod(list(nat()), list(nat()))))
'res_l_rev\''() ->
  {fun 'l_rev\''/1, fun 'l_rev\'_cases'/0}.

%% list(prod(list(nat()), nat()))
'l_length_std_cases'() ->
  [{[], 0} | [{[7 | [8 | []]], 2} | []]].

%% prod((list(nat()) -> nat()), list(prod(list(nat()), nat())))
'res_l_length_std'() ->
  {fun 'l_length_std'/1, fun 'l_length_std_cases'/0}.

%% list(prod(prod(prod(nat(), list(nat())), nat()), nat()))
'l_nth_cases'() ->
  [{{{99, []}, 0}, 99} |
   [{{{99, [5 | [6 | [7 | []]]]}, 2}, 7} | [{{{99, [5 | []]}, 5}, 99} | []]]].

%% prod((nat() -> (list(nat()) -> (nat() -> nat()))),
%%      list(prod(prod(prod(nat(), list(nat())), nat()), nat())))
'res_l_nth'() ->
  {fun 'l_nth'/3, fun 'l_nth_cases'/0}.

%% list(prod(prod((nat() -> bool()), list(nat())), option(nat())))
'o_find_cases'() ->
  [{{fun(_x@46) ->
       case _x@46 of
         0 ->
           'false';
         _S@68 when erlang:is_integer(_S@68), _S@68 > 0 ->
           _x@47 = _S@68 - 1,
           case _x@47 of
             0 ->
               'false';
             _S@67 when erlang:is_integer(_S@67), _S@67 > 0 ->
               _x@48 = _S@67 - 1,
               case _x@48 of
                 0 ->
                   'false';
                 _S@66 when erlang:is_integer(_S@66), _S@66 > 0 ->
                   _x@49 = _S@66 - 1,
                   case _x@49 of
                     0 ->
                       'false';
                     _S@65 when erlang:is_integer(_S@65), _S@65 > 0 ->
                       _x@50 = _S@65 - 1,
                       case _x@50 of
                         0 ->
                           'false';
                         _S@64 when erlang:is_integer(_S@64), _S@64 > 0 ->
                           _x@51 = _S@64 - 1,
                           case _x@51 of
                             0 ->
                               'false';
                             _S@63 when erlang:is_integer(_S@63), _S@63 > 0 ->
                               _x@52 = _S@63 - 1,
                               case _x@52 of
                                 0 ->
                                   'false';
                                 _S@62 when erlang:is_integer(_S@62), _S@62 > 0 ->
                                   _x@53 = _S@62 - 1,
                                   case _x@53 of
                                     0 ->
                                       'false';
                                     _S@61 when erlang:is_integer(_S@61), _S@61 > 0 ->
                                       _x@54 = _S@61 - 1,
                                       case _x@54 of
                                         0 ->
                                           'false';
                                         _S@60 when erlang:is_integer(_S@60), _S@60 > 0 ->
                                           _x@55 = _S@60 - 1,
                                           case _x@55 of
                                             0 ->
                                               'false';
                                             _S@59 when erlang:is_integer(_S@59), _S@59 > 0 ->
                                               _x@56 = _S@59 - 1,
                                               case _x@56 of
                                                 0 ->
                                                   'false';
                                                 _S@58 when erlang:is_integer(_S@58), _S@58 > 0 ->
                                                   'true'
                                               end
                                           end
                                       end
                                   end
                               end
                           end
                       end
                   end
               end
           end
       end
     end,
     []},
    'undefined'} |
   [{{fun(_x@23) ->
        case _x@23 of
          0 ->
            'false';
          _S@45 when erlang:is_integer(_S@45), _S@45 > 0 ->
            _x@24 = _S@45 - 1,
            case _x@24 of
              0 ->
                'false';
              _S@44 when erlang:is_integer(_S@44), _S@44 > 0 ->
                _x@25 = _S@44 - 1,
                case _x@25 of
                  0 ->
                    'false';
                  _S@43 when erlang:is_integer(_S@43), _S@43 > 0 ->
                    _x@26 = _S@43 - 1,
                    case _x@26 of
                      0 ->
                        'false';
                      _S@42 when erlang:is_integer(_S@42), _S@42 > 0 ->
                        _x@27 = _S@42 - 1,
                        case _x@27 of
                          0 ->
                            'false';
                          _S@41 when erlang:is_integer(_S@41), _S@41 > 0 ->
                            _x@28 = _S@41 - 1,
                            case _x@28 of
                              0 ->
                                'false';
                              _S@40 when erlang:is_integer(_S@40), _S@40 > 0 ->
                                _x@29 = _S@40 - 1,
                                case _x@29 of
                                  0 ->
                                    'false';
                                  _S@39 when erlang:is_integer(_S@39), _S@39 > 0 ->
                                    _x@30 = _S@39 - 1,
                                    case _x@30 of
                                      0 ->
                                        'false';
                                      _S@38 when erlang:is_integer(_S@38), _S@38 > 0 ->
                                        _x@31 = _S@38 - 1,
                                        case _x@31 of
                                          0 ->
                                            'false';
                                          _S@37 when erlang:is_integer(_S@37), _S@37 > 0 ->
                                            _x@32 = _S@37 - 1,
                                            case _x@32 of
                                              0 ->
                                                'false';
                                              _S@36 when erlang:is_integer(_S@36), _S@36 > 0 ->
                                                _x@33 = _S@36 - 1,
                                                case _x@33 of
                                                  0 ->
                                                    'false';
                                                  _S@35 when erlang:is_integer(_S@35), _S@35 > 0 ->
                                                    'true'
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
      end,
      [3 | [11 | [12 | []]]]},
     {'value', 11}} |
    [{{fun(_x@0) ->
         case _x@0 of
           0 ->
             'false';
           _S@22 when erlang:is_integer(_S@22), _S@22 > 0 ->
             _x@1 = _S@22 - 1,
             case _x@1 of
               0 ->
                 'false';
               _S@21 when erlang:is_integer(_S@21), _S@21 > 0 ->
                 _x@2 = _S@21 - 1,
                 case _x@2 of
                   0 ->
                     'false';
                   _S@20 when erlang:is_integer(_S@20), _S@20 > 0 ->
                     _x@3 = _S@20 - 1,
                     case _x@3 of
                       0 ->
                         'false';
                       _S@19 when erlang:is_integer(_S@19), _S@19 > 0 ->
                         _x@4 = _S@19 - 1,
                         case _x@4 of
                           0 ->
                             'false';
                           _S@18 when erlang:is_integer(_S@18), _S@18 > 0 ->
                             _x@5 = _S@18 - 1,
                             case _x@5 of
                               0 ->
                                 'false';
                               _S@17 when erlang:is_integer(_S@17), _S@17 > 0 ->
                                 _x@6 = _S@17 - 1,
                                 case _x@6 of
                                   0 ->
                                     'false';
                                   _S@16 when erlang:is_integer(_S@16), _S@16 > 0 ->
                                     _x@7 = _S@16 - 1,
                                     case _x@7 of
                                       0 ->
                                         'false';
                                       _S@15 when erlang:is_integer(_S@15), _S@15 > 0 ->
                                         _x@8 = _S@15 - 1,
                                         case _x@8 of
                                           0 ->
                                             'false';
                                           _S@14 when erlang:is_integer(_S@14), _S@14 > 0 ->
                                             _x@9 = _S@14 - 1,
                                             case _x@9 of
                                               0 ->
                                                 'false';
                                               _S@13 when erlang:is_integer(_S@13), _S@13 > 0 ->
                                                 _x@10 = _S@13 - 1,
                                                 case _x@10 of
                                                   0 ->
                                                     'false';
                                                   _S@12 when erlang:is_integer(_S@12), _S@12 > 0 ->
                                                     'true'
                                                 end
                                             end
                                         end
                                     end
                                 end
                             end
                         end
                     end
                 end
             end
         end
       end,
       [3 | []]},
      'undefined'} |
     []]]].

%% prod(((nat() -> bool()) -> (list(nat()) -> option(nat()))),
%%      list(prod(prod((nat() -> bool()), list(nat())), option(nat()))))
'res_o_find'() ->
  {fun 'o_find'/2, fun 'o_find_cases'/0}.

%% list(prod(prod(nat(), option(nat())), nat()))
'o_get_or_cases'() ->
  [{{5, 'undefined'}, 5} | [{{5, {'value', 8}}, 8} | []]].

%% prod((nat() -> (option(nat()) -> nat())),
%%      list(prod(prod(nat(), option(nat())), nat())))
'res_o_get_or'() ->
  {fun 'o_get_or'/2, fun 'o_get_or_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'p_fst_cases'() ->
  [{{1, 2}, 1} | []].

%% prod((prod(nat(), nat()) -> nat()), list(prod(prod(nat(), nat()), nat())))
'res_p_fst'() ->
  {fun 'p_fst'/1, fun 'p_fst_cases'/0}.

%% list(prod(prod(nat(), nat()), prod(nat(), nat())))
'p_swap_cases'() ->
  [{{1, 2}, {2, 1}} | []].

%% prod((prod(nat(), nat()) -> prod(nat(), nat())),
%%      list(prod(prod(nat(), nat()), prod(nat(), nat()))))
'res_p_swap'() ->
  {fun 'p_swap'/1, fun 'p_swap_cases'/0}.

%% list(prod(prod(bool(), bool()), bool()))
'b_ops_cases'() ->
  [{{'true', 'true'}, 'false'} |
   [{{'false', 'true'}, 'true'} |
    [{{'true', 'false'}, 'false'} | [{{'false', 'false'}, 'false'} | []]]]].

%% prod((bool() -> (bool() -> bool())),
%%      list(prod(prod(bool(), bool()), bool())))
'res_b_ops'() ->
  {fun 'b_ops'/2, fun 'b_ops_cases'/0}.

%% list(prod(Z(), nat()))
'z_class_cases'() ->
  [{0, 0} | [{5, 1} | [{-7, 2} | [{18446744073709551617, 1} | []]]]].

%% prod((Z() -> nat()), list(prod(Z(), nat())))
'res_z_class'() ->
  {fun 'z_class'/1, fun 'z_class_cases'/0}.

%% list(prod(unit(), Z()))
'z_neg_lit_cases'() ->
  [{'ok', -3} | []].

%% prod((unit() -> Z()), list(prod(unit(), Z())))
'res_z_neg_lit'() ->
  {fun 'z_neg_lit'/1, fun 'z_neg_lit_cases'/0}.

%% list(prod(unit(), Z()))
'z_pos_lit_cases'() ->
  [{'ok', 18446744073709551617} | []].

%% prod((unit() -> Z()), list(prod(unit(), Z())))
'res_z_pos_lit'() ->
  {fun 'z_pos_lit'/1, fun 'z_pos_lit_cases'/0}.

%% list(prod(prod((nat() -> nat()), nat()), nat()))
'h_apply_twice_cases'() ->
  [{{fun(_x@6) ->
       (fun _fix@7(_x@8, _x@9) ->
          case _x@8 of
            0 ->
              0;
            _S@16 when erlang:is_integer(_S@16), _S@16 > 0 ->
              _x@10 = _S@16 - 1,
              (fun _fix@11(_x@12, _x@13) ->
                 case _x@12 of
                   0 ->
                     _x@13;
                   _S@15 when erlang:is_integer(_S@15), _S@15 > 0 ->
                     _x@14 = _S@15 - 1,
                     'erlang':'+'(_fix@11(_x@14, _x@13), 1)
                 end
               end)(_x@9, _fix@7(_x@10, _x@9))
          end
        end)(_x@6, _x@6)
     end,
     3},
    81} |
   [{{fun(_x@0) ->
        (fun _fix@1(_x@2, _x@3) ->
           case _x@2 of
             0 ->
               _x@3;
             _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
               _x@4 = _S@5 - 1,
               'erlang':'+'(_fix@1(_x@4, _x@3), 1)
           end
         end)(_x@0, 1)
      end,
      2},
     4} |
    []]].

%% prod(((nat() -> nat()) -> (nat() -> nat())),
%%      list(prod(prod((nat() -> nat()), nat()), nat())))
'res_h_apply_twice'() ->
  {fun 'h_apply_twice'/2, fun 'h_apply_twice_cases'/0}.

%% list(prod(prod(prod((nat() -> nat()), (nat() -> nat())), nat()), nat()))
'h_compose_cases'() ->
  [{{{fun(_x@17) ->
        (fun _fix@18(_x@19, _x@20) ->
           case _x@19 of
             0 ->
               _x@20;
             _S@22 when erlang:is_integer(_S@22), _S@22 > 0 ->
               _x@21 = _S@22 - 1,
               'erlang':'+'(_fix@18(_x@21, _x@20), 1)
           end
         end)(_x@17, 1)
      end,
      fun(_x@23) ->
        (fun _fix@24(_x@25, _x@26) ->
           case _x@25 of
             0 ->
               0;
             _S@33 when erlang:is_integer(_S@33), _S@33 > 0 ->
               _x@27 = _S@33 - 1,
               (fun _fix@28(_x@29, _x@30) ->
                  case _x@29 of
                    0 ->
                      _x@30;
                    _S@32 when erlang:is_integer(_S@32), _S@32 > 0 ->
                      _x@31 = _S@32 - 1,
                      'erlang':'+'(_fix@28(_x@31, _x@30), 1)
                  end
                end)(_x@26, _fix@24(_x@27, _x@26))
           end
         end)(_x@23, 2)
      end},
     3},
    7} |
   [{{{fun(_x@0) ->
         (fun _fix@1(_x@2, _x@3) ->
            case _x@2 of
              0 ->
                0;
              _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                _x@4 = _S@10 - 1,
                (fun _fix@5(_x@6, _x@7) ->
                   case _x@6 of
                     0 ->
                       _x@7;
                     _S@9 when erlang:is_integer(_S@9), _S@9 > 0 ->
                       _x@8 = _S@9 - 1,
                       'erlang':'+'(_fix@5(_x@8, _x@7), 1)
                   end
                 end)(_x@3, _fix@1(_x@4, _x@3))
            end
          end)(_x@0, 2)
       end,
       fun(_x@11) ->
         (fun _fix@12(_x@13, _x@14) ->
            case _x@13 of
              0 ->
                _x@14;
              _S@16 when erlang:is_integer(_S@16), _S@16 > 0 ->
                _x@15 = _S@16 - 1,
                'erlang':'+'(_fix@12(_x@15, _x@14), 1)
            end
          end)(_x@11, 1)
       end},
      5},
     12} |
    []]].

%% prod(((nat() -> nat()) -> ((nat() -> nat()) -> (nat() -> nat()))),
%%      list(prod(prod(prod((nat() -> nat()), (nat() -> nat())), nat()), nat())))
'res_h_compose'() ->
  {fun 'h_compose'/3, fun 'h_compose_cases'/0}.

%% list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat()))
'h_call2_cases'() ->
  [{{{fun(_x@0, _x@1) ->
        (fun _fix@2(_x@3, _x@4) ->
           case _x@3 of
             0 ->
               _x@4;
             _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
               _x@5 = _S@6 - 1,
               'erlang':'+'(_fix@2(_x@5, _x@4), 1)
           end
         end)((fun _fix@7(_x@8, _x@9) ->
                 case _x@8 of
                   0 ->
                     0;
                   _S@16 when erlang:is_integer(_S@16), _S@16 > 0 ->
                     _x@10 = _S@16 - 1,
                     (fun _fix@11(_x@12, _x@13) ->
                        case _x@12 of
                          0 ->
                            _x@13;
                          _S@15 when erlang:is_integer(_S@15), _S@15 > 0 ->
                            _x@14 = _S@15 - 1,
                            'erlang':'+'(_fix@11(_x@14, _x@13), 1)
                        end
                      end)(_x@9, _fix@7(_x@10, _x@9))
                 end
               end)(_x@0, 10),
              _x@1)
      end,
      1},
     2},
    33} |
   []].

%% prod(((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat()))),
%%      list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat())))
'res_h_call2'() ->
  {fun 'h_call2'/3, fun 'h_call2_cases'/0}.

%% list(prod(nat(), nat()))
'h_partial_in_body_cases'() ->
  [{0, 7} | [{4, 15} | []]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_h_partial_in_body'() ->
  {fun 'h_partial_in_body'/1, fun 'h_partial_in_body_cases'/0}.

%% list(prod(nat(), nat()))
'h_partial_call_cases'() ->
  [{0, 7} | [{4, 15} | []]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_h_partial_call'() ->
  {fun 'h_partial_call'/1, fun 'h_partial_call_cases'/0}.

%% list(prod(prod(nat(), nat()), prod(nat(), nat())))
'h_let_partial_cases'() ->
  [{{1, 2}, {245, 121}} |
   [{{3, 4}, {685, 341}} | [{{0, 0}, {5, 1}} | [{{2, 0}, {405, 201}} | []]]]].

%% prod((nat() -> (nat() -> prod(nat(), nat()))),
%%      list(prod(prod(nat(), nat()), prod(nat(), nat()))))
'res_h_let_partial'() ->
  {fun 'h_let_partial'/2, fun 'h_let_partial_cases'/0}.

%% list(prod(nat(), bool()))
'mf_even_cases'() ->
  [{0, 'true'} | [{1, 'false'} | [{2, 'true'} | [{7, 'false'} | []]]]].

%% prod((nat() -> bool()), list(prod(nat(), bool())))
'res_mf_even'() ->
  {fun 'mf_even'/1, fun 'mf_even_cases'/0}.

%% list(prod(nat(), nat()))
'pat_deep_s_cases'() ->
  [{0, 0} | [{1, 0} | [{2, 0} | [{5, 3} | []]]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_pat_deep_s'() ->
  {fun 'pat_deep_s'/1, fun 'pat_deep_s_cases'/0}.

%% list(prod(list(nat()), nat()))
'pat_cons_cons_cases'() ->
  [{[], 0} | [{[1 | []], 0} | [{[1 | [2 | [3 | []]]], 3} | []]]].

%% prod((list(nat()) -> nat()), list(prod(list(nat()), nat())))
'res_pat_cons_cons'() ->
  {fun 'pat_cons_cons'/1, fun 'pat_cons_cons_cases'/0}.

%% list(prod(prod(prod(nat(), nat()), nat()), nat()))
'pat_deep_pair_cases'() ->
  [{{{1, 2}, 3}, 6} | []].

%% prod((prod(prod(nat(), nat()), nat()) -> nat()),
%%      list(prod(prod(prod(nat(), nat()), nat()), nat())))
'res_pat_deep_pair'() ->
  {fun 'pat_deep_pair'/1, fun 'pat_deep_pair_cases'/0}.

%% list(prod(option(option(nat())), nat()))
'pat_opt_deep_cases'() ->
  [{'undefined', 0} |
   [{{'value', 'undefined'}, 1} | [{{'value', {'value', 42}}, 42} | []]]].

%% prod((option(option(nat())) -> nat()),
%%      list(prod(option(option(nat())), nat())))
'res_pat_opt_deep'() ->
  {fun 'pat_opt_deep'/1, fun 'pat_opt_deep_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'ec_add_cases'() ->
  [{{1, 2}, 3} | [{{0, 5}, 5} | []]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_ec_add'() ->
  {fun 'ec_add'/2, fun 'ec_add_cases'/0}.

%% list(prod(nat(), nat()))
'ec_caller_cases'() ->
  [{0, 1} | [{4, 5} | []]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_ec_caller'() ->
  {fun 'ec_caller'/1, fun 'ec_caller_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'ec_val_cases'() ->
  [{{1, 2}, 3} | [{{10, 20}, 30} | []]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_ec_val'() ->
  {fun 'ec_val'/2, fun 'ec_val_cases'/0}.

%% list(prod(prod(nat(), nat()), two()))
'mk_cases'() ->
  [{{1, 2}, {'mkTwo', 1, 2}} | [{{7, 9}, {'mkTwo', 7, 9}} | []]].

%% prod((nat() -> (nat() -> two())), list(prod(prod(nat(), nat()), two())))
'res_mk'() ->
  {fun 'mk'/2, fun 'mk_cases'/0}.

%% list(prod(two(), nat()))
'tm_cases'() ->
  [{{'mkTwo', 1, 2}, 12} | [{{'mkTwo', 7, 9}, 79} | [{'twoUnit', 0} | []]]].

%% prod((two() -> nat()), list(prod(two(), nat())))
'res_tm'() ->
  {fun 'tm'/1, fun 'tm_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_add_cases'() ->
  [{{5, 3}, 8} |
   [{{-5, 3}, -2} |
    [{{-5, -3}, -8} |
     [{{0, 0}, 0} | [{{18446744073709551617, -1}, 18446744073709551616} | []]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_add'() ->
  {fun 'z_add'/2, fun 'z_add_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_sub_cases'() ->
  [{{5, 3}, 2} | [{{3, 5}, -2} | [{{-3, -5}, 2} | [{{0, 0}, 0} | []]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_sub'() ->
  {fun 'z_sub'/2, fun 'z_sub_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_mul_cases'() ->
  [{{5, 3}, 15} |
   [{{-5, 3}, -15} |
    [{{-5, -3}, 15} |
     [{{0, 7}, 0} | [{{4294967296, 4294967296}, 18446744073709551616} | []]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_mul'() ->
  {fun 'z_mul'/2, fun 'z_mul_cases'/0}.

%% list(prod(Z(), Z()))
'z_opp_cases'() ->
  [{0, 0} |
   [{7, -7} |
    [{-7, 7} | [{18446744073709551617, -18446744073709551617} | []]]]].

%% prod((Z() -> Z()), list(prod(Z(), Z())))
'res_z_opp'() ->
  {fun 'z_opp'/1, fun 'z_opp_cases'/0}.

%% list(prod(Z(), Z()))
'z_abs_cases'() ->
  [{0, 0} |
   [{7, 7} | [{-7, 7} | [{-18446744073709551617, 18446744073709551617} | []]]]].

%% prod((Z() -> Z()), list(prod(Z(), Z())))
'res_z_abs'() ->
  {fun 'z_abs'/1, fun 'z_abs_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_max_cases'() ->
  [{{3, 9}, 9} | [{{-9, 3}, 3} | [{{-3, -9}, -3} | [{{4, 4}, 4} | []]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_max'() ->
  {fun 'z_max'/2, fun 'z_max_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_min_cases'() ->
  [{{3, 9}, 3} | [{{-9, 3}, -9} | [{{-3, -9}, -9} | [{{4, 4}, 4} | []]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_min'() ->
  {fun 'z_min'/2, fun 'z_min_cases'/0}.

%% list(prod(prod(Z(), Z()), bool()))
'z_eqb_cases'() ->
  [{{3, 3}, 'true'} |
   [{{3, -3}, 'false'} |
    [{{0, 0}, 'true'} |
     [{{18446744073709551617, 18446744073709551617}, 'true'} | []]]]].

%% prod((Z() -> (Z() -> bool())), list(prod(prod(Z(), Z()), bool())))
'res_z_eqb'() ->
  {fun 'z_eqb'/2, fun 'z_eqb_cases'/0}.

%% list(prod(prod(Z(), Z()), bool()))
'z_ltb_cases'() ->
  [{{3, 4}, 'true'} |
   [{{-4, -3}, 'true'} | [{{-3, 3}, 'true'} | [{{3, 3}, 'false'} | []]]]].

%% prod((Z() -> (Z() -> bool())), list(prod(prod(Z(), Z()), bool())))
'res_z_ltb'() ->
  {fun 'z_ltb'/2, fun 'z_ltb_cases'/0}.

%% list(prod(prod(Z(), Z()), bool()))
'z_leb_cases'() ->
  [{{3, 3}, 'true'} |
   [{{4, 3}, 'false'} | [{{-3, -3}, 'true'} | [{{-3, -4}, 'false'} | []]]]].

%% prod((Z() -> (Z() -> bool())), list(prod(prod(Z(), Z()), bool())))
'res_z_leb'() ->
  {fun 'z_leb'/2, fun 'z_leb_cases'/0}.

%% list(prod(prod(Z(), Z()), bool()))
'z_gtb_cases'() ->
  [{{4, 3}, 'true'} |
   [{{-3, -4}, 'true'} | [{{3, 3}, 'false'} | [{{-1, 1}, 'false'} | []]]]].

%% prod((Z() -> (Z() -> bool())), list(prod(prod(Z(), Z()), bool())))
'res_z_gtb'() ->
  {fun 'z_gtb'/2, fun 'z_gtb_cases'/0}.

%% list(prod(prod(Z(), Z()), bool()))
'z_geb_cases'() ->
  [{{3, 3}, 'true'} |
   [{{3, 4}, 'false'} | [{{-4, -4}, 'true'} | [{{1, -1}, 'true'} | []]]]].

%% prod((Z() -> (Z() -> bool())), list(prod(prod(Z(), Z()), bool())))
'res_z_geb'() ->
  {fun 'z_geb'/2, fun 'z_geb_cases'/0}.

%% list(prod(prod(Z(), Z()), comparison()))
'z_compare_cases'() ->
  [{{3, 4}, 'Lt'} |
   [{{4, 3}, 'Gt'} |
    [{{5, 5}, 'Eq'} | [{{-3, 3}, 'Lt'} | [{{-3, -4}, 'Gt'} | []]]]]].

%% prod((Z() -> (Z() -> comparison())),
%%      list(prod(prod(Z(), Z()), comparison())))
'res_z_compare'() ->
  {fun 'z_compare'/2, fun 'z_compare_cases'/0}.

%% list(prod(prod(Z(), Z()), bool()))
'z_eq_dec_cases'() ->
  [{{0, 0}, 'true'} |
   [{{-1, -1}, 'true'} |
    [{{1, -1}, 'false'} |
     [{{-7, 7}, 'false'} |
      [{{18446744073709551617, 18446744073709551617}, 'true'} |
       [{{18446744073709551617, 18446744073709551616}, 'false'} | []]]]]]].

%% prod((Z() -> (Z() -> bool())), list(prod(prod(Z(), Z()), bool())))
'res_z_eq_dec'() ->
  {fun 'z_eq_dec'/2, fun 'z_eq_dec_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_div_cases'() ->
  [{{7, 2}, 3} |
   [{{-7, 2}, -4} |
    [{{7, -2}, -4} |
     [{{-7, -2}, 3} |
      [{{-1, 4}, -1} |
       [{{0, 5}, 0} |
        [{{5, 0}, 0} |
         [{{0, 0}, 0} |
          [{{18446744073709551617, 2}, 9223372036854775808} | []]]]]]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_div'() ->
  {fun 'z_div'/2, fun 'z_div_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_modulo_cases'() ->
  [{{7, 2}, 1} |
   [{{-7, 2}, 1} |
    [{{7, -2}, -1} |
     [{{-7, -2}, -1} |
      [{{-1, 4}, 3} | [{{0, 5}, 0} | [{{5, 0}, 5} | [{{0, 0}, 0} | []]]]]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_modulo'() ->
  {fun 'z_modulo'/2, fun 'z_modulo_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_quot_cases'() ->
  [{{7, 2}, 3} |
   [{{-7, 2}, -3} |
    [{{7, -2}, -3} |
     [{{-7, -2}, 3} | [{{0, 5}, 0} | [{{5, 0}, 0} | [{{0, 0}, 0} | []]]]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_quot'() ->
  {fun 'z_quot'/2, fun 'z_quot_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_rem_cases'() ->
  [{{7, 2}, 1} |
   [{{-7, 2}, -1} |
    [{{7, -2}, 1} |
     [{{-7, -2}, -1} | [{{0, 5}, 0} | [{{5, 0}, 5} | [{{0, 0}, 0} | []]]]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_rem'() ->
  {fun 'z_rem'/2, fun 'z_rem_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_land_cases'() ->
  [{{12, 10}, 8} |
   [{{-6, 3}, 2} |
    [{{-6, -10}, -14} |
     [{{0, -5}, 0} | [{{18446744073709551617, 255}, 1} | []]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_land'() ->
  {fun 'z_land'/2, fun 'z_land_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_lor_cases'() ->
  [{{12, 10}, 14} |
   [{{-6, 3}, -5} | [{{-6, -10}, -2} | [{{0, -5}, -5} | []]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_lor'() ->
  {fun 'z_lor'/2, fun 'z_lor_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_lxor_cases'() ->
  [{{12, 10}, 6} | [{{-6, 3}, -7} | [{{-6, -10}, 12} | [{{0, -5}, -5} | []]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_lxor'() ->
  {fun 'z_lxor'/2, fun 'z_lxor_cases'/0}.

%% list(prod(Z(), Z()))
'z_lnot_cases'() ->
  [{0, -1} | [{5, -6} | [{-1, 0} | [{-6, 5} | []]]]].

%% prod((Z() -> Z()), list(prod(Z(), Z())))
'res_z_lnot'() ->
  {fun 'z_lnot'/1, fun 'z_lnot_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_shiftl_cases'() ->
  [{{3, 2}, 12} |
   [{{-5, 2}, -20} |
    [{{3, -2}, 0} |
     [{{5, -1}, 2} |
      [{{0, 7}, 0} |
       [{{1, 64}, 18446744073709551616} |
        [{{18446744073709551617, 1}, 36893488147419103234} | []]]]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_shiftl'() ->
  {fun 'z_shiftl'/2, fun 'z_shiftl_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'z_shiftr_cases'() ->
  [{{5, 1}, 2} |
   [{{-5, 1}, -3} |
    [{{-5, 2}, -2} |
     [{{5, 10}, 0} |
      [{{3, -1}, 6} |
       [{{-3, -1}, -6} |
        [{{0, 5}, 0} | [{{18446744073709551617, 64}, 1} | []]]]]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_z_shiftr'() ->
  {fun 'z_shiftr'/2, fun 'z_shiftr_cases'/0}.

%% list(prod(Z(), bool()))
'z_even_cases'() ->
  [{0, 'true'} |
   [{1, 'false'} |
    [{-1, 'false'} | [{-2, 'true'} | [{18446744073709551616, 'true'} | []]]]]].

%% prod((Z() -> bool()), list(prod(Z(), bool())))
'res_z_even'() ->
  {fun 'z_even'/1, fun 'z_even_cases'/0}.

%% list(prod(Z(), bool()))
'z_odd_cases'() ->
  [{0, 'false'} |
   [{1, 'true'} |
    [{-1, 'true'} | [{-2, 'false'} | [{18446744073709551617, 'true'} | []]]]]].

%% prod((Z() -> bool()), list(prod(Z(), bool())))
'res_z_odd'() ->
  {fun 'z_odd'/1, fun 'z_odd_cases'/0}.

%% list(prod(positive(), Z()))
'z_pos_cases'() ->
  [{1, 1} | [{3, 3} | [{9, 9} | []]]].

%% prod((positive() -> Z()), list(prod(positive(), Z())))
'res_z_pos'() ->
  {fun 'z_pos'/1, fun 'z_pos_cases'/0}.

%% list(prod(positive(), Z()))
'z_neg_cases'() ->
  [{1, -1} | [{3, -3} | [{9, -9} | []]]].

%% prod((positive() -> Z()), list(prod(positive(), Z())))
'res_z_neg'() ->
  {fun 'z_neg'/1, fun 'z_neg_cases'/0}.

%% list(prod(nat(), Z()))
'z_of_nat_cases'() ->
  [{0, 0} | [{5, 5} | [{1000, 1000} | []]]].

%% prod((nat() -> Z()), list(prod(nat(), Z())))
'res_z_of_nat'() ->
  {fun 'z_of_nat'/1, fun 'z_of_nat_cases'/0}.

%% list(prod(Z(), nat()))
'z_to_nat_cases'() ->
  [{0, 0} | [{7, 7} | [{-7, 0} | [{1000, 1000} | []]]]].

%% prod((Z() -> nat()), list(prod(Z(), nat())))
'res_z_to_nat'() ->
  {fun 'z_to_nat'/1, fun 'z_to_nat_cases'/0}.

%% list(prod(Z(), positive()))
'z_to_pos_cases'() ->
  [{1, 1} | [{3, 3} | [{0, 1} | [{-5, 1} | []]]]].

%% prod((Z() -> positive()), list(prod(Z(), positive())))
'res_z_to_pos'() ->
  {fun 'z_to_pos'/1, fun 'z_to_pos_cases'/0}.

%% list(prod(prod(positive(), positive()), positive()))
'pos_add_cases'() ->
  [{{1, 2}, 3} | [{{3, 5}, 8} | []]].

%% prod((positive() -> (positive() -> positive())),
%%      list(prod(prod(positive(), positive()), positive())))
'res_pos_add'() ->
  {fun 'pos_add'/2, fun 'pos_add_cases'/0}.

%% list(prod(positive(), positive()))
'pos_xO_cases'() ->
  [{1, 2} | [{3, 6} | []]].

%% prod((positive() -> positive()), list(prod(positive(), positive())))
'res_pos_xO'() ->
  {fun 'pos_xO'/1, fun 'pos_xO_cases'/0}.

%% list(prod(positive(), positive()))
'pos_xI_cases'() ->
  [{1, 3} | [{3, 7} | []]].

%% prod((positive() -> positive()), list(prod(positive(), positive())))
'res_pos_xI'() ->
  {fun 'pos_xI'/1, fun 'pos_xI_cases'/0}.

%% list(prod(prod(positive(), positive()), positive()))
'pos_sub_cases'() ->
  [{{5, 3}, 2} | [{{3, 5}, 1} | [{{3, 3}, 1} | [{{1, 1}, 1} | []]]]].

%% prod((positive() -> (positive() -> positive())),
%%      list(prod(prod(positive(), positive()), positive())))
'res_pos_sub'() ->
  {fun 'pos_sub'/2, fun 'pos_sub_cases'/0}.

%% list(prod(positive(), positive()))
'pos_succ_cases'() ->
  [{1, 2} | [{3, 4} | []]].

%% prod((positive() -> positive()), list(prod(positive(), positive())))
'res_pos_succ'() ->
  {fun 'pos_succ'/1, fun 'pos_succ_cases'/0}.

%% list(prod(positive(), positive()))
'pos_pred_cases'() ->
  [{1, 1} | [{2, 1} | [{3, 2} | [{9, 8} | []]]]].

%% prod((positive() -> positive()), list(prod(positive(), positive())))
'res_pos_pred'() ->
  {fun 'pos_pred'/1, fun 'pos_pred_cases'/0}.

%% list(prod(prod(positive(), positive()), positive()))
'pos_mul_cases'() ->
  [{{1, 3}, 3} | [{{3, 5}, 15} | []]].

%% prod((positive() -> (positive() -> positive())),
%%      list(prod(prod(positive(), positive()), positive())))
'res_pos_mul'() ->
  {fun 'pos_mul'/2, fun 'pos_mul_cases'/0}.

%% list(prod(prod(positive(), positive()), positive()))
'pos_min_cases'() ->
  [{{3, 9}, 3} | [{{9, 3}, 3} | []]].

%% prod((positive() -> (positive() -> positive())),
%%      list(prod(prod(positive(), positive()), positive())))
'res_pos_min'() ->
  {fun 'pos_min'/2, fun 'pos_min_cases'/0}.

%% list(prod(prod(positive(), positive()), positive()))
'pos_max_cases'() ->
  [{{3, 9}, 9} | [{{9, 3}, 9} | []]].

%% prod((positive() -> (positive() -> positive())),
%%      list(prod(prod(positive(), positive()), positive())))
'res_pos_max'() ->
  {fun 'pos_max'/2, fun 'pos_max_cases'/0}.

%% list(prod(prod(positive(), positive()), comparison()))
'pos_compare_cases'() ->
  [{{3, 4}, 'Lt'} | [{{4, 3}, 'Gt'} | [{{5, 5}, 'Eq'} | []]]].

%% prod((positive() -> (positive() -> comparison())),
%%      list(prod(prod(positive(), positive()), comparison())))
'res_pos_compare'() ->
  {fun 'pos_compare'/2, fun 'pos_compare_cases'/0}.

%% list(prod(prod(positive(), positive()), bool()))
'pos_eqb_cases'() ->
  [{{3, 3}, 'true'} | [{{3, 4}, 'false'} | [{{1, 1}, 'true'} | []]]].

%% prod((positive() -> (positive() -> bool())),
%%      list(prod(prod(positive(), positive()), bool())))
'res_pos_eqb'() ->
  {fun 'pos_eqb'/2, fun 'pos_eqb_cases'/0}.

%% list(prod(prod(positive(), positive()), bool()))
'pos_eq_dec_cases'() ->
  [{{1, 1}, 'true'} | [{{3, 3}, 'true'} | [{{3, 5}, 'false'} | []]]].

%% prod((positive() -> (positive() -> bool())),
%%      list(prod(prod(positive(), positive()), bool())))
'res_pos_eq_dec'() ->
  {fun 'pos_eq_dec'/2, fun 'pos_eq_dec_cases'/0}.

%% list(prod(prod(positive(), positive()), bool()))
'pos_ltb_cases'() ->
  [{{3, 4}, 'true'} | [{{4, 3}, 'false'} | [{{3, 3}, 'false'} | []]]].

%% prod((positive() -> (positive() -> bool())),
%%      list(prod(prod(positive(), positive()), bool())))
'res_pos_ltb'() ->
  {fun 'pos_ltb'/2, fun 'pos_ltb_cases'/0}.

%% list(prod(prod(positive(), positive()), bool()))
'pos_leb_cases'() ->
  [{{3, 3}, 'true'} | [{{4, 3}, 'false'} | [{{3, 4}, 'true'} | []]]].

%% prod((positive() -> (positive() -> bool())),
%%      list(prod(prod(positive(), positive()), bool())))
'res_pos_leb'() ->
  {fun 'pos_leb'/2, fun 'pos_leb_cases'/0}.

%% list(prod(positive(), nat()))
'pos_to_nat_cases'() ->
  [{1, 1} | [{3, 3} | [{9, 9} | []]]].

%% prod((positive() -> nat()), list(prod(positive(), nat())))
'res_pos_to_nat'() ->
  {fun 'pos_to_nat'/1, fun 'pos_to_nat_cases'/0}.

%% list(prod(nat(), positive()))
'pos_of_succ_nat_cases'() ->
  [{0, 1} | [{1, 2} | [{5, 6} | []]]].

%% prod((nat() -> positive()), list(prod(nat(), positive())))
'res_pos_of_succ_nat'() ->
  {fun 'pos_of_succ_nat'/1, fun 'pos_of_succ_nat_cases'/0}.

%% (nat() -> (nat() -> nat()))
'nat_div_safe'(_a@0, _b@1) ->
  case 'erlang':'=:='(_b@1, 0) of
    'true' ->
      0;
    'false' ->
      'erlang':'div'(_a@0, _b@1)
  end.

%% (nat() -> (nat() -> nat()))
'nat_modulo_safe'(_a@0, _b@1) ->
  case 'erlang':'=:='(_b@1, 0) of
    'true' ->
      0;
    'false' ->
      'erlang':'rem'(_a@0, _b@1)
  end.

%% (Z() -> (Z() -> Z()))
'quot_safe'(_a@0, _b@1) ->
  case 'erlang':'=:='(_b@1, 0) of
    'true' ->
      0;
    'false' ->
      'erlang':'div'(_a@0, _b@1)
  end.

%% (Z() -> (Z() -> Z()))
'rem_safe'(_a@0, _b@1) ->
  case 'erlang':'=:='(_b@1, 0) of
    'true' ->
      0;
    'false' ->
      'erlang':'rem'(_a@0, _b@1)
  end.

%% list(prod(prod(nat(), nat()), nat()))
'nat_div_safe_cases'() ->
  [{{7, 2}, 3} | [{{0, 5}, 0} | [{{10, 3}, 3} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_nat_div_safe'() ->
  {fun 'nat_div_safe'/2, fun 'nat_div_safe_cases'/0}.

%% list(prod(prod(nat(), nat()), nat()))
'nat_modulo_safe_cases'() ->
  [{{7, 2}, 1} | [{{10, 3}, 1} | [{{5, 4}, 1} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_nat_modulo_safe'() ->
  {fun 'nat_modulo_safe'/2, fun 'nat_modulo_safe_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'quot_safe_cases'() ->
  [{{7, 2}, 3} |
   [{{-7, 2}, -3} |
    [{{7, -2}, -3} |
     [{{-7, -2}, 3} |
      [{{0, 5}, 0} | [{{18446744073709551617, 1000}, 18446744073709551} | []]]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_quot_safe'() ->
  {fun 'quot_safe'/2, fun 'quot_safe_cases'/0}.

%% list(prod(prod(Z(), Z()), Z()))
'rem_safe_cases'() ->
  [{{7, 2}, 1} |
   [{{-7, 2}, -1} |
    [{{7, -2}, 1} |
     [{{-7, -2}, -1} | [{{18446744073709551617, 1000}, 617} | []]]]]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_rem_safe'() ->
  {fun 'rem_safe'/2, fun 'rem_safe_cases'/0}.

