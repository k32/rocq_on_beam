-module('my_awesome_lib.regression').
-compile([no_auto_import, nowarn_unused_function]).
-export(['res_r_ls'/0,
         'r_ls_cases'/0,
         'r_ls'/1,
         'res_r_cap'/0,
         'r_cap_cases'/0,
         'r_cap'/2,
         'res_r_ztwice'/0,
         'r_ztwice_cases'/0,
         'r_ztwice'/1,
         'res_r_zfold'/0,
         'r_zfold_cases'/0,
         'r_zfold'/1,
         'res_r_zg'/0,
         'r_zg_cases'/0,
         'r_zg'/1,
         'res_r_zf'/0,
         'r_zf_cases'/0,
         'r_zf'/2,
         'res_r_len'/0,
         'r_len_cases'/0,
         'r_len'/1,
         'res_r_sumto'/0,
         'r_sumto_cases'/0,
         'r_sumto'/1,
         'res_r_nat_std'/0,
         'r_nat_std_cases'/0,
         'r_nat_std'/1,
         'res_r_std_hof'/0,
         'r_std_hof_cases'/0,
         'r_std_hof'/1,
         'res_r_bo'/0,
         'r_bo_cases'/0,
         'r_bo'/2,
         'res_r_pick'/0,
         'r_pick_cases'/0,
         'r_pick'/1,
         'r_mf'/1,
         'res_r_sumf'/0,
         'r_sumf_cases'/0,
         'res_r_sumt'/0,
         'r_sumt_cases'/0,
         'r_sumf'/1,
         'r_sumt'/1,
         'rforest_rec'/3,
         'rforest_rect'/3,
         'rtree_rec'/3,
         'rtree_rect'/3,
         'res_r_recprop'/0,
         'r_recprop_cases'/0,
         'r_recprop'/1,
         'rn'/1,
         'res_r_use'/0,
         'r_use_cases'/0,
         'r_use'/1,
         'n'/1,
         'f'/2,
         'res_r_sg'/0,
         'r_sg_cases'/0,
         'r_sg'/1,
         'res_r_s'/0,
         'r_s_cases'/0,
         'r_s'/1,
         'S2_rec'/3,
         'S2_rect'/3,
         'res_r_pr'/0,
         'r_pr_cases'/0,
         'r_pr'/1,
         'res_r_opt'/0,
         'r_opt_cases'/0,
         'r_opt'/1,
         'res_r_zsign'/0,
         'r_zsign_cases'/0,
         'r_zsign'/1,
         'res_r_cmp'/0,
         'r_cmp_cases'/0,
         'r_cmp'/2,
         'res_r_nm'/0,
         'r_nm_cases'/0,
         'r_nm'/1,
         'res_r_suml'/0,
         'r_suml_cases'/0,
         'r_suml'/1,
         'res_r_lit3'/0,
         'r_lit3_cases'/0,
         'r_lit3'/1,
         'res_r_lit2'/0,
         'r_lit2_cases'/0,
         'r_lit2'/1,
         'res_r_lit'/0,
         'r_lit_cases'/0,
         'r_lit'/1,
         'res_r_dd'/0,
         'r_dd_cases'/0,
         'r_dd'/1,
         'res_r_pred2'/0,
         'r_pred2_cases'/0,
         'r_pred2'/1,
         'res_r_c3p'/0,
         'r_c3p_cases'/0,
         'r_c3p'/2,
         'res_r_c3'/0,
         'r_c3_cases'/0,
         'r_c3'/4,
         'res_r_mutual'/0,
         'r_mutual_cases'/0,
         'r_mutual'/1,
         'r_apply_bool'/2,
         'r_od'/1,
         'r_ev'/1,
         'res_r_mk'/0,
         'r_mk_cases'/0,
         'r_mk'/2,
         'res_r_local'/0,
         'r_local_cases'/0,
         'r_local'/2,
         'res_r_apply_addk'/0,
         'r_apply_addk_cases'/0,
         'r_apply_addk'/2,
         'res_r_addk'/0,
         'r_addk_cases'/0,
         'r_addk'/2,
         'res_r_fpr'/0,
         'r_fpr_cases'/0,
         'r_fpr'/2,
         'res_r_fp_fun'/0,
         'r_fp_fun_cases'/0,
         'r_fp_fun'/2,
         'res_r_eqd'/0,
         'r_eqd_cases'/0,
         'r_eqd'/2,
         'res_r_poly_section'/0,
         'r_poly_section_cases'/0,
         'r_poly_section'/1,
         'r_check'/1,
         'res_r_pp'/0,
         'r_pp_cases'/0,
         'r_pp'/1,
         'r_fL'/1,
         'r_k'/1,
         'res_r_div7'/0,
         'r_div7_cases'/0,
         'r_div7'/1,
         'r_h_direct'/2,
         'res_r_h'/0,
         'r_h_cases'/0,
         'r_h'/1,
         'res_r_poly_id'/0,
         'r_poly_id_cases'/0,
         'r_poly_id'/1,
         'res_r_poly_field'/0,
         'r_poly_field_cases'/0,
         'r_poly_field'/1,
         'Tp_rec'/3,
         'Tp_rect'/3,
         'res_r_use2_mono'/0,
         'r_use2_mono_cases'/0,
         'r_use2_mono'/2,
         'res_r_use3'/0,
         'r_use3_cases'/0,
         'r_use3'/2,
         'res_r_use2'/0,
         'r_use2_cases'/0,
         'r_use2'/2,
         'id2'/1,
         'lenp'/1,
         'todo_res_r_map_partial'/0,
         'r_map_partial_cases'/0,
         'mulv'/2,
         'addv'/2,
         'r_map_partial'/1,
         'todo_res_r_pass'/0,
         'r_pass_cases'/0,
         'r_pass'/2,
         'res_r_tw_lambda'/0,
         'r_tw_lambda_cases'/0,
         'r_tw_lambda'/1,
         'res_r_fp'/0,
         'r_fp_cases'/0,
         'r_fp'/2,
         'Tr_rec'/3,
         'Tr_rect'/3,
         'res_r_np'/0,
         'r_np_cases'/0,
         'r_np'/2,
         'res_r_tw_let'/0,
         'r_tw_let_cases'/0,
         'r_tw_let'/1,
         'res_r_tw'/0,
         'r_tw_cases'/0,
         'r_tw'/1,
         'res_r_d'/0,
         'r_d_cases'/0,
         'r_d'/3,
         'res_r_sh2'/0,
         'r_sh2_cases'/0,
         'r_sh2'/3,
         'res_r_sh'/0,
         'r_sh_cases'/0,
         'r_sh'/3,
         'res_r_twice'/0,
         'r_twice_cases'/0,
         'r_twice'/2,
         'r_compose'/3,
         'res_r_apply'/0,
         'r_apply_cases'/0,
         'r_apply'/2,
         'res_r_pa'/0,
         'r_pa_cases'/0,
         'r_pa'/2,
         'res_r_apply3'/0,
         'r_apply3_cases'/0,
         'r_apply3'/3,
         'res_r_apply2'/0,
         'r_apply2_cases'/0,
         'r_apply2'/3,
         'oracle'/2
         ]).

%% ((_1 -> _2) -> (list(_1) -> list(prod(_1, _2))))
'oracle'(_f@0, _args@1) ->
  'Corelib.Lists.ListDef':'map'(fun(_a@2) ->
                                  {_a@2, _f@0(_a@2)}
                                end, _args@1).

%% ((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat())))
'r_apply2'(_g@0, _eta@1, _eta@2) ->
  _g@0(_eta@1, _eta@2).

%% list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat()))
'r_apply2_cases'() ->
  [{{{fun(_x@21, _x@22) ->
        (fun _fix@23(_x@24, _x@25) ->
           case _x@24 of
             0 ->
               _x@25;
             _S@27 when erlang:is_integer(_S@27), _S@27 > 0 ->
               _x@26 = _S@27 - 1,
               'erlang':'+'(_fix@23(_x@26, _x@25), 1)
           end
         end)(_x@21, _x@22)
      end,
      3},
     7},
    10} |
   [{{{fun(_x@9, _x@10) ->
         (fun _fix@11(_x@12, _x@13) ->
            case _x@12 of
              0 ->
                0;
              _S@20 when erlang:is_integer(_S@20), _S@20 > 0 ->
                _x@14 = _S@20 - 1,
                (fun _fix@15(_x@16, _x@17) ->
                   case _x@16 of
                     0 ->
                       _x@17;
                     _S@19 when erlang:is_integer(_S@19), _S@19 > 0 ->
                       _x@18 = _S@19 - 1,
                       'erlang':'+'(_fix@15(_x@18, _x@17), 1)
                   end
                 end)(_x@13, _fix@11(_x@14, _x@13))
            end
          end)(_x@9, _x@10)
       end,
       2},
      5},
     10} |
    [{{{fun(_x@0, _x@1) ->
          (fun _fix@2(_x@3, _x@4) ->
             case _x@3 of
               0 ->
                 _x@3;
               _S@8 when erlang:is_integer(_S@8), _S@8 > 0 ->
                 _x@5 = _S@8 - 1,
                 case _x@4 of
                   0 ->
                     _x@3;
                   _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
                     _x@6 = _S@7 - 1,
                     _fix@2(_x@5, _x@6)
                 end
             end
           end)(_x@0, _x@1)
        end,
        10},
       4},
      6} |
     []]]].

%% prod(((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat()))),
%%      list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat())))
'res_r_apply2'() ->
  {fun 'r_apply2'/3, 'r_apply2_cases'()}.

%% ((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat())))
'r_apply3'(_g@0, _x@1, _y@2) ->
  'erlang':'+'(_g@0(_x@1, _y@2), 0).

%% list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat()))
'r_apply3_cases'() ->
  [{{{fun(_x@12, _x@13) ->
        (fun _fix@14(_x@15, _x@16) ->
           case _x@15 of
             0 ->
               _x@16;
             _S@18 when erlang:is_integer(_S@18), _S@18 > 0 ->
               _x@17 = _S@18 - 1,
               'erlang':'+'(_fix@14(_x@17, _x@16), 1)
           end
         end)(_x@12, _x@13)
      end,
      3},
     7},
    10} |
   [{{{fun(_x@0, _x@1) ->
         (fun _fix@2(_x@3, _x@4) ->
            case _x@3 of
              0 ->
                0;
              _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
                _x@5 = _S@11 - 1,
                (fun _fix@6(_x@7, _x@8) ->
                   case _x@7 of
                     0 ->
                       _x@8;
                     _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                       _x@9 = _S@10 - 1,
                       'erlang':'+'(_fix@6(_x@9, _x@8), 1)
                   end
                 end)(_x@4, _fix@2(_x@5, _x@4))
            end
          end)(_x@0, _x@1)
       end,
       2},
      5},
     10} |
    []]].

%% prod(((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat()))),
%%      list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat())))
'res_r_apply3'() ->
  {fun 'r_apply3'/3, 'r_apply3_cases'()}.

%% ((nat() -> (nat() -> nat())) -> (nat() -> nat()))
'r_pa'(_g@0, _x@1) ->
  _h@2 = fun(_eta@3) ->
           _g@0(_x@1, _eta@3)
         end,
  'erlang':'+'(_h@2(1), _h@2(2)).

%% list(prod(prod((nat() -> (nat() -> nat())), nat()), nat()))
'r_pa_cases'() ->
  [{{fun(_x@12, _x@13) ->
       (fun _fix@14(_x@15, _x@16) ->
          case _x@15 of
            0 ->
              _x@16;
            _S@18 when erlang:is_integer(_S@18), _S@18 > 0 ->
              _x@17 = _S@18 - 1,
              'erlang':'+'(_fix@14(_x@17, _x@16), 1)
          end
        end)(_x@12, _x@13)
     end,
     10},
    23} |
   [{{fun(_x@0, _x@1) ->
        (fun _fix@2(_x@3, _x@4) ->
           case _x@3 of
             0 ->
               0;
             _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
               _x@5 = _S@11 - 1,
               (fun _fix@6(_x@7, _x@8) ->
                  case _x@7 of
                    0 ->
                      _x@8;
                    _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                      _x@9 = _S@10 - 1,
                      'erlang':'+'(_fix@6(_x@9, _x@8), 1)
                  end
                end)(_x@4, _fix@2(_x@5, _x@4))
           end
         end)(_x@0, _x@1)
      end,
      3},
     9} |
    []]].

%% prod(((nat() -> (nat() -> nat())) -> (nat() -> nat())),
%%      list(prod(prod((nat() -> (nat() -> nat())), nat()), nat())))
'res_r_pa'() ->
  {fun 'r_pa'/2, 'r_pa_cases'()}.

%% ((nat() -> nat()) -> (nat() -> nat()))
'r_apply'(_f@0, _eta@1) ->
  _f@0(_eta@1).

%% list(prod(prod((nat() -> nat()), nat()), nat()))
'r_apply_cases'() ->
  [{{fun(_x@12) ->
       (fun _fix@13(_x@14, _x@15) ->
          case _x@14 of
            0 ->
              _x@15;
            _S@17 when erlang:is_integer(_S@17), _S@17 > 0 ->
              _x@16 = _S@17 - 1,
              'erlang':'+'(_fix@13(_x@16, _x@15), 1)
          end
        end)(_x@12, 3)
     end,
     4},
    7} |
   [{{fun(_x@11) ->
        'erlang':'+'(_x@11, 1)
      end, 0}, 1} |
    [{{fun(_x@0) ->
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
       5},
      10} |
     []]]].

%% prod(((nat() -> nat()) -> (nat() -> nat())),
%%      list(prod(prod((nat() -> nat()), nat()), nat())))
'res_r_apply'() ->
  {fun 'r_apply'/2, 'r_apply_cases'()}.

%% ((nat() -> nat()) -> ((nat() -> nat()) -> (nat() -> nat())))
'r_compose'(_f@0, _g@1, _x@2) ->
  _f@0(_g@1(_x@2)).

%% ((nat() -> nat()) -> (nat() -> nat()))
'r_twice'(_f@0, _eta@1) ->
  'r_compose'(_f@0, _f@0, _eta@1).

%% list(prod(prod((nat() -> nat()), nat()), nat()))
'r_twice_cases'() ->
  [{{fun(_x@12) ->
       (fun _fix@13(_x@14, _x@15) ->
          case _x@14 of
            0 ->
              _x@15;
            _S@17 when erlang:is_integer(_S@17), _S@17 > 0 ->
              _x@16 = _S@17 - 1,
              'erlang':'+'(_fix@13(_x@16, _x@15), 1)
          end
        end)(_x@12, 3)
     end,
     1},
    7} |
   [{{fun(_x@11) ->
        'erlang':'+'(_x@11, 1)
      end, 0}, 2} |
    [{{fun(_x@0) ->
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
       3},
      12} |
     []]]].

%% prod(((nat() -> nat()) -> (nat() -> nat())),
%%      list(prod(prod((nat() -> nat()), nat()), nat())))
'res_r_twice'() ->
  {fun 'r_twice'/2, 'r_twice_cases'()}.

%% ((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat())))
'r_sh'(_g@0, _eta@1, _eta@2) ->
  _g@0(_eta@1, _eta@2).

%% list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat()))
'r_sh_cases'() ->
  [{{{fun(_x@12, _x@13) ->
        (fun _fix@14(_x@15, _x@16) ->
           case _x@15 of
             0 ->
               _x@16;
             _S@18 when erlang:is_integer(_S@18), _S@18 > 0 ->
               _x@17 = _S@18 - 1,
               'erlang':'+'(_fix@14(_x@17, _x@16), 1)
           end
         end)(_x@12, _x@13)
      end,
      3},
     7},
    10} |
   [{{{fun(_x@0, _x@1) ->
         (fun _fix@2(_x@3, _x@4) ->
            case _x@3 of
              0 ->
                0;
              _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
                _x@5 = _S@11 - 1,
                (fun _fix@6(_x@7, _x@8) ->
                   case _x@7 of
                     0 ->
                       _x@8;
                     _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                       _x@9 = _S@10 - 1,
                       'erlang':'+'(_fix@6(_x@9, _x@8), 1)
                   end
                 end)(_x@4, _fix@2(_x@5, _x@4))
            end
          end)(_x@0, _x@1)
       end,
       3},
      7},
     21} |
    []]].

%% prod(((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat()))),
%%      list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat())))
'res_r_sh'() ->
  {fun 'r_sh'/3, 'r_sh_cases'()}.

%% ((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat())))
'r_sh2'(_g@0, _eta@1, _eta@2) ->
  _g@0(_eta@1, _eta@2).

%% list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat()))
'r_sh2_cases'() ->
  [{{{fun(_x@12, _x@13) ->
        (fun _fix@14(_x@15, _x@16) ->
           case _x@15 of
             0 ->
               _x@16;
             _S@18 when erlang:is_integer(_S@18), _S@18 > 0 ->
               _x@17 = _S@18 - 1,
               'erlang':'+'(_fix@14(_x@17, _x@16), 1)
           end
         end)(_x@12, _x@13)
      end,
      3},
     7},
    10} |
   [{{{fun(_x@0, _x@1) ->
         (fun _fix@2(_x@3, _x@4) ->
            case _x@3 of
              0 ->
                0;
              _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
                _x@5 = _S@11 - 1,
                (fun _fix@6(_x@7, _x@8) ->
                   case _x@7 of
                     0 ->
                       _x@8;
                     _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                       _x@9 = _S@10 - 1,
                       'erlang':'+'(_fix@6(_x@9, _x@8), 1)
                   end
                 end)(_x@4, _fix@2(_x@5, _x@4))
            end
          end)(_x@0, _x@1)
       end,
       3},
      7},
     21} |
    []]].

%% prod(((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat()))),
%%      list(prod(prod(prod((nat() -> (nat() -> nat())), nat()), nat()), nat())))
'res_r_sh2'() ->
  {fun 'r_sh2'/3, 'r_sh2_cases'()}.

%% (bool() -> (nat() -> (nat() -> nat())))
'r_d'(_b@0, _x@1, _y@2) ->
  case _b@0 of
    'true' ->
      'erlang':'+'(_x@1, _y@2);
    'false' ->
      'rocq_shim':'nat_sub'(_x@1, _y@2)
  end.

%% list(prod(prod(prod(bool(), nat()), nat()), nat()))
'r_d_cases'() ->
  [{{{'true', 10}, 3}, 13} |
   [{{{'false', 3}, 10}, 0} | [{{{'true', 2}, 9}, 11} | []]]].

%% prod((bool() -> (nat() -> (nat() -> nat()))),
%%      list(prod(prod(prod(bool(), nat()), nat()), nat())))
'res_r_d'() ->
  {fun 'r_d'/3, 'r_d_cases'()}.

%% ((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> nat())
'r_tw'(_k@0) ->
  _k@0(fun(_g@1) ->
         'erlang':'+'(_g@1(1, 2), _g@1(3, 4))
       end).

%% list(prod((((nat() -> (nat() -> nat())) -> nat()) -> nat()), nat()))
'r_tw_cases'() ->
  [{fun(_x@8) ->
      _x@8(fun(_x@9, _x@10) ->
             (fun _fix@11(_x@12, _x@13) ->
                case _x@12 of
                  0 ->
                    _x@13;
                  _S@15 when erlang:is_integer(_S@15), _S@15 > 0 ->
                    _x@14 = _S@15 - 1,
                    'erlang':'+'(_fix@11(_x@14, _x@13), 1)
                end
              end)((fun _fix@16(_x@17, _x@18) ->
                      case _x@17 of
                        0 ->
                          0;
                        _S@25 when erlang:is_integer(_S@25), _S@25 > 0 ->
                          _x@19 = _S@25 - 1,
                          (fun _fix@20(_x@21, _x@22) ->
                             case _x@21 of
                               0 ->
                                 _x@22;
                               _S@24 when erlang:is_integer(_S@24), _S@24 > 0 ->
                                 _x@23 = _S@24 - 1,
                                 'erlang':'+'(_fix@20(_x@23, _x@22), 1)
                             end
                           end)(_x@18, _fix@16(_x@19, _x@18))
                      end
                    end)(_x@9, 10),
                   _x@10)
           end)
    end,
    46} |
   [{fun(_x@0) ->
       _x@0(fun(_x@1, _x@2) ->
              (fun _fix@3(_x@4, _x@5) ->
                 case _x@4 of
                   0 ->
                     _x@5;
                   _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
                     _x@6 = _S@7 - 1,
                     'erlang':'+'(_fix@3(_x@6, _x@5), 1)
                 end
               end)(_x@1, _x@2)
            end)
     end,
     10} |
    []]].

%% prod(((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> nat()),
%%      list(prod((((nat() -> (nat() -> nat())) -> nat()) -> nat()), nat())))
'res_r_tw'() ->
  {fun 'r_tw'/1, 'r_tw_cases'()}.

%% ((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> nat())
'r_tw_let'(_k@0) ->
  _k@0(fun(_g@1) ->
         _h@2 = _g@1(1, 2),
         'erlang':'+'(_h@2, _h@2)
       end).

%% list(prod((((nat() -> (nat() -> nat())) -> nat()) -> nat()), nat()))
'r_tw_let_cases'() ->
  [{fun(_x@8) ->
      _x@8(fun(_x@9, _x@10) ->
             (fun _fix@11(_x@12, _x@13) ->
                case _x@12 of
                  0 ->
                    _x@13;
                  _S@15 when erlang:is_integer(_S@15), _S@15 > 0 ->
                    _x@14 = _S@15 - 1,
                    'erlang':'+'(_fix@11(_x@14, _x@13), 1)
                end
              end)((fun _fix@16(_x@17, _x@18) ->
                      case _x@17 of
                        0 ->
                          0;
                        _S@25 when erlang:is_integer(_S@25), _S@25 > 0 ->
                          _x@19 = _S@25 - 1,
                          (fun _fix@20(_x@21, _x@22) ->
                             case _x@21 of
                               0 ->
                                 _x@22;
                               _S@24 when erlang:is_integer(_S@24), _S@24 > 0 ->
                                 _x@23 = _S@24 - 1,
                                 'erlang':'+'(_fix@20(_x@23, _x@22), 1)
                             end
                           end)(_x@18, _fix@16(_x@19, _x@18))
                      end
                    end)(_x@9, 10),
                   _x@10)
           end)
    end,
    24} |
   [{fun(_x@0) ->
       _x@0(fun(_x@1, _x@2) ->
              (fun _fix@3(_x@4, _x@5) ->
                 case _x@4 of
                   0 ->
                     _x@5;
                   _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
                     _x@6 = _S@7 - 1,
                     'erlang':'+'(_fix@3(_x@6, _x@5), 1)
                 end
               end)(_x@1, _x@2)
            end)
     end,
     6} |
    []]].

%% prod(((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> nat()),
%%      list(prod((((nat() -> (nat() -> nat())) -> nat()) -> nat()), nat())))
'res_r_tw_let'() ->
  {fun 'r_tw_let'/1, 'r_tw_let_cases'()}.

%% ((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> 
%%  ((nat() -> (nat() -> nat())) -> nat()))
'r_np'(_k@0, _g@1) ->
  _k@0(fun(_f@2) ->
         'erlang':'+'(_f@2(1, 2), _g@1(3, 4))
       end).

%% list(prod(prod((((nat() -> (nat() -> nat())) -> nat()) -> nat()),
%%                (nat() -> (nat() -> nat()))),
%%           nat()))
'r_np_cases'() ->
  [{{fun(_x@20) ->
       _x@20(fun(_x@21, _x@22) ->
               (fun _fix@23(_x@24, _x@25) ->
                  case _x@24 of
                    0 ->
                      _x@25;
                    _S@27 when erlang:is_integer(_S@27), _S@27 > 0 ->
                      _x@26 = _S@27 - 1,
                      'erlang':'+'(_fix@23(_x@26, _x@25), 1)
                  end
                end)(_x@21, _x@22)
             end)
     end,
     fun(_x@28, _x@29) ->
       (fun _fix@30(_x@31, _x@32) ->
          case _x@31 of
            0 ->
              0;
            _S@39 when erlang:is_integer(_S@39), _S@39 > 0 ->
              _x@33 = _S@39 - 1,
              (fun _fix@34(_x@35, _x@36) ->
                 case _x@35 of
                   0 ->
                     _x@36;
                   _S@38 when erlang:is_integer(_S@38), _S@38 > 0 ->
                     _x@37 = _S@38 - 1,
                     'erlang':'+'(_fix@34(_x@37, _x@36), 1)
                 end
               end)(_x@32, _fix@30(_x@33, _x@32))
          end
        end)(_x@28, _x@29)
     end},
    15} |
   [{{fun(_x@0) ->
        _x@0(fun(_x@1, _x@2) ->
               (fun _fix@3(_x@4, _x@5) ->
                  case _x@4 of
                    0 ->
                      0;
                    _S@12 when erlang:is_integer(_S@12), _S@12 > 0 ->
                      _x@6 = _S@12 - 1,
                      (fun _fix@7(_x@8, _x@9) ->
                         case _x@8 of
                           0 ->
                             _x@9;
                           _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
                             _x@10 = _S@11 - 1,
                             'erlang':'+'(_fix@7(_x@10, _x@9), 1)
                         end
                       end)(_x@5, _fix@3(_x@6, _x@5))
                  end
                end)(_x@1, _x@2)
             end)
      end,
      fun(_x@13, _x@14) ->
        (fun _fix@15(_x@16, _x@17) ->
           case _x@16 of
             0 ->
               _x@17;
             _S@19 when erlang:is_integer(_S@19), _S@19 > 0 ->
               _x@18 = _S@19 - 1,
               'erlang':'+'(_fix@15(_x@18, _x@17), 1)
           end
         end)(_x@13, _x@14)
      end},
     9} |
    []]].

%% prod(((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> 
%%       ((nat() -> (nat() -> nat())) -> nat())),
%%      list(prod(prod((((nat() -> (nat() -> nat())) -> nat()) -> nat()),
%%                     (nat() -> (nat() -> nat()))),
%%                nat())))
'res_r_np'() ->
  {fun 'r_np'/2, 'r_np_cases'()}.

%% (((nat() -> (nat() -> nat())) -> _1) -> (_1 -> (Tr() -> _1)))
'Tr_rect'(_cr@0, _cr0@1, _t@2) ->
  case _t@2 of
    {'cr', _n@3} ->
      _cr@0(_n@3);
    'cr0' ->
      _cr0@1
  end.

%% (((nat() -> (nat() -> nat())) -> _1) -> (_1 -> (Tr() -> _1)))
'Tr_rec'(_cr@0, _cr0@1, _t@2) ->
  case _t@2 of
    {'cr', _n@3} ->
      _cr@0(_n@3);
    'cr0' ->
      _cr0@1
  end.

%% (Tr() -> ((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> nat()))
'r_fp'(_t@0, _k@1) ->
  case _t@0 of
    {'cr', _g@2} ->
      _k@1(fun(_f@3) ->
             'erlang':'+'(_g@2(1, 2), _f@3(3, 4))
           end);
    'cr0' ->
      0
  end.

%% list(prod(prod(Tr(), (((nat() -> (nat() -> nat())) -> nat()) -> nat())),
%%           nat()))
'r_fp_cases'() ->
  [{{{'cr',
      fun(_x@8, _x@9) ->
        (fun _fix@10(_x@11, _x@12) ->
           case _x@11 of
             0 ->
               0;
             _S@19 when erlang:is_integer(_S@19), _S@19 > 0 ->
               _x@13 = _S@19 - 1,
               (fun _fix@14(_x@15, _x@16) ->
                  case _x@15 of
                    0 ->
                      _x@16;
                    _S@18 when erlang:is_integer(_S@18), _S@18 > 0 ->
                      _x@17 = _S@18 - 1,
                      'erlang':'+'(_fix@14(_x@17, _x@16), 1)
                  end
                end)(_x@12, _fix@10(_x@13, _x@12))
           end
         end)(_x@8, _x@9)
      end},
     fun(_x@20) ->
       _x@20(fun(_x@21, _x@22) ->
               (fun _fix@23(_x@24, _x@25) ->
                  case _x@24 of
                    0 ->
                      _x@25;
                    _S@27 when erlang:is_integer(_S@27), _S@27 > 0 ->
                      _x@26 = _S@27 - 1,
                      'erlang':'+'(_fix@23(_x@26, _x@25), 1)
                  end
                end)(_x@21, _x@22)
             end)
     end},
    9} |
   [{{'cr0',
      fun(_x@0) ->
        _x@0(fun(_x@1, _x@2) ->
               (fun _fix@3(_x@4, _x@5) ->
                  case _x@4 of
                    0 ->
                      _x@5;
                    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
                      _x@6 = _S@7 - 1,
                      'erlang':'+'(_fix@3(_x@6, _x@5), 1)
                  end
                end)(_x@1, _x@2)
             end)
      end},
     0} |
    []]].

%% prod((Tr() -> ((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> nat())),
%%      list(prod(prod(Tr(), (((nat() -> (nat() -> nat())) -> nat()) -> nat())),
%%                nat())))
'res_r_fp'() ->
  {fun 'r_fp'/2, 'r_fp_cases'()}.

%% ((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> nat())
'r_tw_lambda'(_k@0) ->
  _k@0(fun(_g@1) ->
         _y@2 = 5,
         _g@1(_y@2, 2)
       end).

%% list(prod((((nat() -> (nat() -> nat())) -> nat()) -> nat()), nat()))
'r_tw_lambda_cases'() ->
  [{fun(_x@13) ->
      _x@13(fun(_x@14, _x@15) ->
              (fun _fix@16(_x@17, _x@18) ->
                 case _x@17 of
                   0 ->
                     _x@18;
                   _S@20 when erlang:is_integer(_S@20), _S@20 > 0 ->
                     _x@19 = _S@20 - 1,
                     'erlang':'+'(_fix@16(_x@19, _x@18), 1)
                 end
               end)(_x@14, _x@15)
            end)
    end,
    7} |
   [{fun(_x@0) ->
       _x@0(fun(_x@1, _x@2) ->
              (fun _fix@3(_x@4, _x@5) ->
                 case _x@4 of
                   0 ->
                     0;
                   _S@12 when erlang:is_integer(_S@12), _S@12 > 0 ->
                     _x@6 = _S@12 - 1,
                     (fun _fix@7(_x@8, _x@9) ->
                        case _x@8 of
                          0 ->
                            _x@9;
                          _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
                            _x@10 = _S@11 - 1,
                            'erlang':'+'(_fix@7(_x@10, _x@9), 1)
                        end
                      end)(_x@5, _fix@3(_x@6, _x@5))
                 end
               end)(_x@1, _x@2)
            end)
     end,
     10} |
    []]].

%% prod(((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> nat()),
%%      list(prod((((nat() -> (nat() -> nat())) -> nat()) -> nat()), nat())))
'res_r_tw_lambda'() ->
  {fun 'r_tw_lambda'/1, 'r_tw_lambda_cases'()}.

%% (((nat() -> nat()) -> nat()) -> ((((nat() -> (nat() -> nat())) -> nat()) -> nat
%%                                   ()) -> nat()))
'r_pass'(_h@0, _k@1) ->
  _k@1(fun(_g@2) ->
         _h@0(_g@2(3))
       end).

%% list(prod(prod(((nat() -> nat()) -> nat()),
%%                (((nat() -> (nat() -> nat())) -> nat()) -> nat())),
%%           nat()))
'r_pass_cases'() ->
  [{{fun(_x@14) ->
       _x@14(4)
     end,
     fun(_x@15) ->
       _x@15(fun(_x@16, _x@17) ->
               (fun _fix@18(_x@19, _x@20) ->
                  case _x@19 of
                    0 ->
                      _x@20;
                    _S@22 when erlang:is_integer(_S@22), _S@22 > 0 ->
                      _x@21 = _S@22 - 1,
                      'erlang':'+'(_fix@18(_x@21, _x@20), 1)
                  end
                end)(_x@16, _x@17)
             end)
     end},
    7} |
   [{{fun(_x@0) ->
        _x@0(10)
      end,
      fun(_x@1) ->
        _x@1(fun(_x@2, _x@3) ->
               (fun _fix@4(_x@5, _x@6) ->
                  case _x@5 of
                    0 ->
                      0;
                    _S@13 when erlang:is_integer(_S@13), _S@13 > 0 ->
                      _x@7 = _S@13 - 1,
                      (fun _fix@8(_x@9, _x@10) ->
                         case _x@9 of
                           0 ->
                             _x@10;
                           _S@12 when erlang:is_integer(_S@12), _S@12 > 0 ->
                             _x@11 = _S@12 - 1,
                             'erlang':'+'(_fix@8(_x@11, _x@10), 1)
                         end
                       end)(_x@6, _fix@4(_x@7, _x@6))
                  end
                end)(_x@2, _x@3)
             end)
      end},
     30} |
    []]].

%% prod((((nat() -> nat()) -> nat()) -> ((((nat() -> (nat() -> nat())) -> nat()) -> nat
%%                                        ()) -> nat())),
%%      list(prod(prod(((nat() -> nat()) -> nat()),
%%                     (((nat() -> (nat() -> nat())) -> nat()) -> nat())),
%%                nat())))
'todo_res_r_pass'() ->
  {fun 'r_pass'/2, 'r_pass_cases'()}.

%% (list((nat() -> (nat() -> nat()))) -> nat())
'r_map_partial'(_fs@0) ->
  'Stdlib.Lists.List':'fold_left'(fun(_acc@1, _f@2) ->
                                    'erlang':'+'(_acc@1, _f@2(10))
                                  end,
                                  'Corelib.Lists.ListDef':'map'(fun(_g@3) ->
                                                                  _g@3(3)
                                                                end, 
                                                                _fs@0),
                                  0).

%% (nat() -> (nat() -> nat()))
'addv'(_eta@0, _eta@1) ->
  'erlang':'+'(_eta@0, _eta@1).

%% (nat() -> (nat() -> nat()))
'mulv'(_eta@0, _eta@1) ->
  'erlang':'*'(_eta@0, _eta@1).

%% list(prod(list((nat() -> (nat() -> nat()))), nat()))
'r_map_partial_cases'() ->
  [{[fun(_x@24, _x@25) ->
       (fun _fix@26(_x@27, _x@28) ->
          case _x@27 of
            0 ->
              _x@28;
            _S@30 when erlang:is_integer(_S@30), _S@30 > 0 ->
              _x@29 = _S@30 - 1,
              'erlang':'+'(_fix@26(_x@29, _x@28), 1)
          end
        end)(_x@24, _x@25)
     end |
     [fun(_x@12, _x@13) ->
        (fun _fix@14(_x@15, _x@16) ->
           case _x@15 of
             0 ->
               0;
             _S@23 when erlang:is_integer(_S@23), _S@23 > 0 ->
               _x@17 = _S@23 - 1,
               (fun _fix@18(_x@19, _x@20) ->
                  case _x@19 of
                    0 ->
                      _x@20;
                    _S@22 when erlang:is_integer(_S@22), _S@22 > 0 ->
                      _x@21 = _S@22 - 1,
                      'erlang':'+'(_fix@18(_x@21, _x@20), 1)
                  end
                end)(_x@16, _fix@14(_x@17, _x@16))
           end
         end)(_x@12, _x@13)
      end |
      []]],
    43} |
   [{[fun(_x@0, _x@1) ->
        (fun _fix@2(_x@3, _x@4) ->
           case _x@3 of
             0 ->
               0;
             _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
               _x@5 = _S@11 - 1,
               (fun _fix@6(_x@7, _x@8) ->
                  case _x@7 of
                    0 ->
                      _x@8;
                    _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                      _x@9 = _S@10 - 1,
                      'erlang':'+'(_fix@6(_x@9, _x@8), 1)
                  end
                end)(_x@4, _fix@2(_x@5, _x@4))
           end
         end)(_x@0, _x@1)
      end |
      []],
     30} |
    []]].

%% prod((list((nat() -> (nat() -> nat()))) -> nat()),
%%      list(prod(list((nat() -> (nat() -> nat()))), nat())))
'todo_res_r_map_partial'() ->
  {fun 'r_map_partial'/1, 'r_map_partial_cases'()}.

%% (list(_1) -> nat())
'lenp'(_eta@0) ->
  'erlang':'length'(_eta@0).

%% (_1 -> _1)
'id2'(_x@0) ->
  _x@0.

%% ((`Tdummy -> (list(`Tunknown) -> nat())) -> (list(nat()) -> nat()))
'r_use2'(_g@0, _l@1) ->
  _g@0('~ROCQ_TYPE', _l@1).

%% list(prod(prod((`Tdummy -> (list(`Tunknown) -> nat())), list(nat())), nat()))
'r_use2_cases'() ->
  [{{fun(_@6, _x@7) ->
       (fun _fix@8(_x@9) ->
          case _x@9 of
            [] ->
              0;
            [_@10 | _x@11] ->
              'erlang':'+'(_fix@8(_x@11), 1)
          end
        end)(_x@7)
     end,
     [1 | [2 | [3 | []]]]},
    3} |
   [{{fun(_@0, _x@1) ->
        (fun _fix@2(_x@3) ->
           case _x@3 of
             [] ->
               0;
             [_@4 | _x@5] ->
               'erlang':'+'(_fix@2(_x@5), 1)
           end
         end)(_x@1)
      end,
      []},
     0} |
    []]].

%% prod(((`Tdummy -> (list(`Tunknown) -> nat())) -> (list(nat()) -> nat())),
%%      list(prod(prod((`Tdummy -> (list(`Tunknown) -> nat())), list(nat())),
%%                nat())))
'res_r_use2'() ->
  {fun 'r_use2'/2, 'r_use2_cases'()}.

%% ((`Tdummy -> (list(`Tunknown) -> nat())) -> (list(nat()) -> nat()))
'r_use3'(_g@0, _l@1) ->
  _g@0('~ROCQ_TYPE', _l@1).

%% list(prod(prod((`Tdummy -> (list(`Tunknown) -> nat())), list(nat())), nat()))
'r_use3_cases'() ->
  [{{fun(_@11, _x@12) ->
       (fun _fix@13(_x@14) ->
          case _x@14 of
            [] ->
              0;
            [_@15 | _x@16] ->
              'erlang':'+'(_fix@13(_x@16), 1)
          end
        end)(_x@12)
     end,
     [1 | [2 | [3 | []]]]},
    3} |
   [{{fun(_@0, _x@1) ->
        (fun _fix@2(_x@3, _x@4) ->
           case _x@3 of
             0 ->
               _x@4;
             _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
               _x@5 = _S@6 - 1,
               'erlang':'+'(_fix@2(_x@5, _x@4), 1)
           end
         end)((fun _fix@7(_x@8) ->
                 case _x@8 of
                   [] ->
                     0;
                   [_@9 | _x@10] ->
                     'erlang':'+'(_fix@7(_x@10), 1)
                 end
               end)(_x@1),
              1)
      end,
      [4 | []]},
     2} |
    []]].

%% prod(((`Tdummy -> (list(`Tunknown) -> nat())) -> (list(nat()) -> nat())),
%%      list(prod(prod((`Tdummy -> (list(`Tunknown) -> nat())), list(nat())),
%%                nat())))
'res_r_use3'() ->
  {fun 'r_use3'/2, 'r_use3_cases'()}.

%% ((list(nat()) -> nat()) -> (list(nat()) -> nat()))
'r_use2_mono'(_g@0, _eta@1) ->
  _g@0(_eta@1).

%% list(prod(prod((list(nat()) -> nat()), list(nat())), nat()))
'r_use2_mono_cases'() ->
  [{{fun _fix@4(_x@5) ->
       case _x@5 of
         [] ->
           0;
         [_@6 | _x@7] ->
           'erlang':'+'(_fix@4(_x@7), 1)
       end
     end,
     [1 | [2 | [3 | []]]]},
    3} |
   [{{fun _fix@0(_x@1) ->
        case _x@1 of
          [] ->
            0;
          [_@2 | _x@3] ->
            'erlang':'+'(_fix@0(_x@3), 1)
        end
      end,
      []},
     0} |
    []]].

%% prod(((list(nat()) -> nat()) -> (list(nat()) -> nat())),
%%      list(prod(prod((list(nat()) -> nat()), list(nat())), nat())))
'res_r_use2_mono'() ->
  {fun 'r_use2_mono'/2, 'r_use2_mono_cases'()}.

%% (((`Tdummy -> (list(`Tunknown) -> nat())) -> _1) -> (_1 -> (Tp() -> _1)))
'Tp_rect'(_cp@0, _cp0@1, _t@2) ->
  case _t@2 of
    {'cp', _n@3} ->
      _cp@0(_n@3);
    'cp0' ->
      _cp0@1
  end.

%% (((`Tdummy -> (list(`Tunknown) -> nat())) -> _1) -> (_1 -> (Tp() -> _1)))
'Tp_rec'(_cp@0, _cp0@1, _t@2) ->
  case _t@2 of
    {'cp', _n@3} ->
      _cp@0(_n@3);
    'cp0' ->
      _cp0@1
  end.

%% (Tp() -> nat())
'r_poly_field'(_t@0) ->
  case _t@0 of
    {'cp', _g@1} ->
      _g@1('~ROCQ_TYPE', [1 | [2 | [3 | []]]]);
    'cp0' ->
      0
  end.

%% list(prod(Tp(), nat()))
'r_poly_field_cases'() ->
  [{{'cp',
     fun(_@0, _x@1) ->
       (fun _fix@2(_x@3) ->
          case _x@3 of
            [] ->
              0;
            [_@4 | _x@5] ->
              'erlang':'+'(_fix@2(_x@5), 1)
          end
        end)(_x@1)
     end},
    3} |
   [{'cp0', 0} | []]].

%% prod((Tp() -> nat()), list(prod(Tp(), nat())))
'res_r_poly_field'() ->
  {fun 'r_poly_field'/1, 'r_poly_field_cases'()}.

%% (nat() -> nat())
'r_poly_id'(_n@0) ->
  'erlang':'+'('erlang':'+'('id2'(_n@0),
                            ('id2'(fun(_x@1) ->
                                     'erlang':'+'(_x@1, 1)
                                   end))(1)),
               ('id2'(fun(_@2, _@3) ->
                        'lenp'(_@3)
                      end))('~ROCQ_TYPE', [4 | []])).

%% list(prod(nat(), nat()))
'r_poly_id_cases'() ->
  [{7, 10} | [{0, 3} | []]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_poly_id'() ->
  {fun 'r_poly_id'/1, 'r_poly_id_cases'()}.

%% ((nat() -> (nat() -> (`Tdummy -> nat()))) -> nat())
'r_h'(_q@0) ->
  _q@0(7, 2, '~ROCQ_PROP').

%% list(prod(prod((nat() -> (nat() -> (`Tdummy -> nat()))), `Tdummy), nat()))
'r_h_cases'() ->
  [{{fun(_x@0, _b@1, _@2) ->
       case _b@1 of
         0 ->
           _b@1;
         _S@15 when erlang:is_integer(_S@15), _S@15 > 0 ->
           _x@3 = _S@15 - 1,
           {_x@4, _@5} = (fun _fix@6(_x@7, _x@8, _x@9, _x@10) ->
                            case _x@7 of
                              0 ->
                                {_x@9, _x@10};
                              _S@14 when erlang:is_integer(_S@14), _S@14 > 0 ->
                                _x@11 = _S@14 - 1,
                                case _x@10 of
                                  0 ->
                                    _fix@6(_x@11, _x@8, 'erlang':'+'(_x@9, 1),
                                           _x@8);
                                  _S@13 when erlang:is_integer(_S@13), _S@13 > 0 ->
                                    _x@12 = _S@13 - 1,
                                    _fix@6(_x@11, _x@8, _x@9, _x@12)
                                end
                            end
                          end)(_x@0, _x@3, 0, _x@3),
           _x@4
       end
     end,
     '~ROCQ_PROP'},
    3} |
   []].

%% prod(((nat() -> (nat() -> (`Tdummy -> nat()))) -> (`Tdummy -> nat())),
%%      list(prod(prod((nat() -> (nat() -> (`Tdummy -> nat()))), `Tdummy),
%%                nat())))
'res_r_h'() ->
  {fun(_x@0, _@1) ->
     'r_h'(_x@0)
   end, 'r_h_cases'()}.

%% (nat() -> (nat() -> nat()))
'r_h_direct'(_eta@0, _eta@1) ->
  'erlang':'div'(_eta@0, _eta@1).

%% (nat() -> nat())
'r_div7'(_a@0) ->
  'erlang':'div'(_a@0, 2).

%% list(prod(nat(), nat()))
'r_div7_cases'() ->
  [{7, 3} | [{0, 0} | [{9, 4} | []]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_div7'() ->
  {fun 'r_div7'/1, 'r_div7_cases'()}.

%% ((`Tdummy -> nat()) -> nat())
'r_k'(_g@0) ->
  _g@0('~ROCQ_PROP').

%% (nat() -> nat())
'r_fL'(_x@0) ->
  _x@0.

%% (nat() -> nat())
'r_pp'(_n@0) ->
  'erlang':'+'('r_k'(fun(_@1) ->
                       _n@0
                     end), 'r_fL'(5)).

%% list(prod(nat(), nat()))
'r_pp_cases'() ->
  [{1, 6} | [{10, 15} | []]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_pp'() ->
  {fun 'r_pp'/1, 'r_pp_cases'()}.

%% (_1 -> nat())
'r_check'(_@0) ->
  1.

%% (nat() -> nat())
'r_poly_section'(_eta@0) ->
  'r_check'(_eta@0).

%% list(prod(nat(), nat()))
'r_poly_section_cases'() ->
  [{5, 1} | [{0, 1} | []]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_poly_section'() ->
  {fun 'r_poly_section'/1, 'r_poly_section_cases'()}.

%% (nat() -> (nat() -> nat()))
'r_eqd'(_a@0, _b@1) ->
  case 'erlang':'=:='(_a@0, _b@1) of
    'true' ->
      1;
    'false' ->
      0
  end.

%% list(prod(prod(nat(), nat()), nat()))
'r_eqd_cases'() ->
  [{{3, 3}, 1} | [{{3, 4}, 0} | []]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_r_eqd'() ->
  {fun 'r_eqd'/2, 'r_eqd_cases'()}.

%% (nat() -> (nat() -> nat()))
'r_fp_fun'(_n@0, _eta@1) ->
  case _n@0 of
    0 ->
      (fun(_k@2) ->
         _k@2
       end)(_eta@1);
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _m@3 = _S@4 - 1,
      'r_fp_fun'(_m@3, _eta@1)
  end.

%% list(prod(prod(nat(), nat()), nat()))
'r_fp_fun_cases'() ->
  [{{2, 7}, 7} | [{{0, 9}, 9} | [{{3, 1}, 1} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_r_fp_fun'() ->
  {fun 'r_fp_fun'/2, 'r_fp_fun_cases'()}.

%% (nat() -> (nat() -> nat()))
'r_fpr'(_n@0, _k@1) ->
  case _n@0 of
    0 ->
      _k@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _m@2 = _S@3 - 1,
      'r_fpr'(_m@2, 'erlang':'+'(_k@1, 1))
  end.

%% list(prod(prod(nat(), nat()), nat()))
'r_fpr_cases'() ->
  [{{3, 4}, 7} | [{{0, 4}, 4} | [{{2, 0}, 2} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_r_fpr'() ->
  {fun 'r_fpr'/2, 'r_fpr_cases'()}.

%% (nat() -> (nat() -> nat()))
'r_addk'(_k@0, _x@1) ->
  case _k@0 of
    0 ->
      _x@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _@2 = _S@3 - 1,
      'erlang':'+'('r_addk'(_@2, _x@1), 1)
  end.

%% list(prod(prod(nat(), nat()), nat()))
'r_addk_cases'() ->
  [{{3, 4}, 7} | [{{2, 5}, 7} | [{{0, 7}, 7} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_r_addk'() ->
  {fun 'r_addk'/2, 'r_addk_cases'()}.

%% ((nat() -> nat()) -> (nat() -> nat()))
'r_apply_addk'(_f@0, _eta@1) ->
  _f@0(_eta@1).

%% list(prod(prod((nat() -> nat()), nat()), nat()))
'r_apply_addk_cases'() ->
  [{{fun(_x@1) ->
       'erlang':'+'(_x@1, 3)
     end, 4}, 7} |
   [{{fun(_x@0) ->
        'erlang':'+'(_x@0, 2)
      end, 5}, 7} | []]].

%% prod(((nat() -> nat()) -> (nat() -> nat())),
%%      list(prod(prod((nat() -> nat()), nat()), nat())))
'res_r_apply_addk'() ->
  {fun 'r_apply_addk'/2, 'r_apply_addk_cases'()}.

%% ((nat() -> (nat() -> nat())) -> (nat() -> nat()))
'r_local'(_h@0, _n@1) ->
  case _n@1 of
    0 ->
      _h@0(1, 2);
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _@2 = _S@3 - 1,
      'r_local'(_h@0, _@2)
  end.

%% list(prod(prod((nat() -> (nat() -> nat())), nat()), nat()))
'r_local_cases'() ->
  [{{fun(_x@12, _x@13) ->
       (fun _fix@14(_x@15, _x@16) ->
          case _x@15 of
            0 ->
              _x@16;
            _S@18 when erlang:is_integer(_S@18), _S@18 > 0 ->
              _x@17 = _S@18 - 1,
              'erlang':'+'(_fix@14(_x@17, _x@16), 1)
          end
        end)(_x@12, _x@13)
     end,
     3},
    3} |
   [{{fun(_x@0, _x@1) ->
        (fun _fix@2(_x@3, _x@4) ->
           case _x@3 of
             0 ->
               0;
             _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
               _x@5 = _S@11 - 1,
               (fun _fix@6(_x@7, _x@8) ->
                  case _x@7 of
                    0 ->
                      _x@8;
                    _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                      _x@9 = _S@10 - 1,
                      'erlang':'+'(_fix@6(_x@9, _x@8), 1)
                  end
                end)(_x@4, _fix@2(_x@5, _x@4))
           end
         end)(_x@0, _x@1)
      end,
      0},
     2} |
    []]].

%% prod(((nat() -> (nat() -> nat())) -> (nat() -> nat())),
%%      list(prod(prod((nat() -> (nat() -> nat())), nat()), nat())))
'res_r_local'() ->
  {fun 'r_local'/2, 'r_local_cases'()}.

%% (nat() -> (nat() -> nat()))
'r_mk'(_eta@0, _eta@1) ->
  'erlang':'+'(_eta@0, _eta@1).

%% list(prod(prod(nat(), nat()), nat()))
'r_mk_cases'() ->
  [{{10, 7}, 17} | [{{0, 0}, 0} | []]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_r_mk'() ->
  {fun 'r_mk'/2, 'r_mk_cases'()}.

%% (nat() -> bool())
'r_ev'(_n@0) ->
  case _n@0 of
    0 ->
      'true';
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _m@1 = _S@2 - 1,
      'r_od'(_m@1)
  end.

%% (nat() -> bool())
'r_od'(_n@0) ->
  case _n@0 of
    0 ->
      'false';
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _m@1 = _S@2 - 1,
      'r_ev'(_m@1)
  end.

%% ((nat() -> bool()) -> (nat() -> bool()))
'r_apply_bool'(_f@0, _eta@1) ->
  _f@0(_eta@1).

%% (nat() -> nat())
'r_mutual'(_n@0) ->
  'erlang':'+'(case 'r_apply_bool'(fun 'r_ev'/1, _n@0) of
                 'true' ->
                   1;
                 'false' ->
                   0
               end,
               case 'r_apply_bool'(fun 'r_od'/1, _n@0) of
                 'true' ->
                   10;
                 'false' ->
                   0
               end).

%% list(prod(nat(), nat()))
'r_mutual_cases'() ->
  [{10, 1} | [{7, 10} | [{0, 1} | [{1, 10} | []]]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_mutual'() ->
  {fun 'r_mutual'/1, 'r_mutual_cases'()}.

%% ((nat() -> (nat() -> (nat() -> nat()))) -> (nat() -> 
%%                                             (nat() -> 
%%                                              (nat() -> nat()))))
'r_c3'(_f@0, _eta@1, _eta@2, _eta@3) ->
  _f@0(_eta@1, _eta@2, _eta@3).

%% list(prod(prod(prod(prod((nat() -> (nat() -> (nat() -> nat()))), nat()),
%%                     nat()),
%%                nat()),
%%           nat()))
'r_c3_cases'() ->
  [{{{{fun(_x@13, _x@14, _x@15) ->
         (fun _fix@16(_x@17, _x@18) ->
            case _x@17 of
              0 ->
                _x@18;
              _S@20 when erlang:is_integer(_S@20), _S@20 > 0 ->
                _x@19 = _S@20 - 1,
                'erlang':'+'(_fix@16(_x@19, _x@18), 1)
            end
          end)((fun _fix@21(_x@22, _x@23) ->
                  case _x@22 of
                    0 ->
                      _x@23;
                    _S@25 when erlang:is_integer(_S@25), _S@25 > 0 ->
                      _x@24 = _S@25 - 1,
                      'erlang':'+'(_fix@21(_x@24, _x@23), 1)
                  end
                end)((fun _fix@26(_x@27, _x@28) ->
                        case _x@27 of
                          0 ->
                            0;
                          _S@35 when erlang:is_integer(_S@35), _S@35 > 0 ->
                            _x@29 = _S@35 - 1,
                            (fun _fix@30(_x@31, _x@32) ->
                               case _x@31 of
                                 0 ->
                                   _x@32;
                                 _S@34 when erlang:is_integer(_S@34), _S@34 > 0 ->
                                   _x@33 = _S@34 - 1,
                                   'erlang':'+'(_fix@30(_x@33, _x@32), 1)
                               end
                             end)(_x@28, _fix@26(_x@29, _x@28))
                        end
                      end)(_x@13, 100),
                     (fun _fix@36(_x@37, _x@38) ->
                        case _x@37 of
                          0 ->
                            0;
                          _S@45 when erlang:is_integer(_S@45), _S@45 > 0 ->
                            _x@39 = _S@45 - 1,
                            (fun _fix@40(_x@41, _x@42) ->
                               case _x@41 of
                                 0 ->
                                   _x@42;
                                 _S@44 when erlang:is_integer(_S@44), _S@44 > 0 ->
                                   _x@43 = _S@44 - 1,
                                   'erlang':'+'(_fix@40(_x@43, _x@42), 1)
                               end
                             end)(_x@38, _fix@36(_x@39, _x@38))
                        end
                      end)(_x@14, 10)),
               _x@15)
       end,
       1},
      2},
     3},
    123} |
   [{{{{fun(_x@0, _x@1, _x@2) ->
          (fun _fix@3(_x@4, _x@5) ->
             case _x@4 of
               0 ->
                 _x@5;
               _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
                 _x@6 = _S@7 - 1,
                 'erlang':'+'(_fix@3(_x@6, _x@5), 1)
             end
           end)((fun _fix@8(_x@9, _x@10) ->
                   case _x@9 of
                     0 ->
                       _x@10;
                     _S@12 when erlang:is_integer(_S@12), _S@12 > 0 ->
                       _x@11 = _S@12 - 1,
                       'erlang':'+'(_fix@8(_x@11, _x@10), 1)
                   end
                 end)(_x@0, _x@1),
                _x@2)
        end,
        1},
       2},
      3},
     6} |
    []]].

%% prod(((nat() -> (nat() -> (nat() -> nat()))) -> (nat
%%                                                  () -> 
%%                                                  (nat
%%                                                  () -> 
%%                                                  (nat() -> nat())))),
%%      list(prod(prod(prod(prod((nat() -> (nat() -> (nat() -> nat()))), nat()),
%%                          nat()),
%%                     nat()),
%%                nat())))
'res_r_c3'() ->
  {fun 'r_c3'/4, 'r_c3_cases'()}.

%% (nat() -> (nat() -> nat()))
'r_c3p'(_y@0, _z@1) ->
  'r_c3'(fun(_a@2, _b@3, _c@4) ->
           'erlang':'+'('erlang':'+'(_a@2, _b@3), _c@4)
         end, 1, _y@0, _z@1).

%% list(prod(prod(nat(), nat()), nat()))
'r_c3p_cases'() ->
  [{{2, 3}, 6} | [{{0, 0}, 1} | []]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_r_c3p'() ->
  {fun 'r_c3p'/2, 'r_c3p_cases'()}.

%% (nat() -> nat())
'r_pred2'(_n@0) ->
  case _n@0 of
    0 ->
      0;
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _m@1 = _S@2 - 1,
      _m@1
  end.

%% list(prod(nat(), nat()))
'r_pred2_cases'() ->
  [{5, 4} | [{0, 0} | [{1, 0} | []]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_pred2'() ->
  {fun 'r_pred2'/1, 'r_pred2_cases'()}.

%% (nat() -> nat())
'r_dd'(_n@0) ->
  case _n@0 of
    0 ->
      0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@1 = _S@4 - 1,
      case _n0@1 of
        0 ->
          0;
        _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
          _m@2 = _S@3 - 1,
          _m@2
      end
  end.

%% list(prod(nat(), nat()))
'r_dd_cases'() ->
  [{7, 5} | [{1, 0} | [{0, 0} | [{2, 0} | []]]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_dd'() ->
  {fun 'r_dd'/1, 'r_dd_cases'()}.

%% (nat() -> nat())
'r_lit'(_n@0) ->
  case _n@0 of
    0 ->
      100;
    _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
      _n0@1 = _S@6 - 1,
      case _n0@1 of
        0 ->
          200;
        _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
          _n1@2 = _S@5 - 1,
          case _n1@2 of
            0 ->
              300;
            _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
              400
          end
      end
  end.

%% list(prod(nat(), nat()))
'r_lit_cases'() ->
  [{0, 100} | [{1, 200} | [{2, 300} | [{5, 400} | []]]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_lit'() ->
  {fun 'r_lit'/1, 'r_lit_cases'()}.

%% (nat() -> nat())
'r_lit2'(_n@0) ->
  case _n@0 of
    0 ->
      400;
    _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
      _n0@1 = _S@6 - 1,
      case _n0@1 of
        0 ->
          400;
        _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
          _n1@2 = _S@5 - 1,
          case _n1@2 of
            0 ->
              1000;
            _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
              _m@3 = _S@4 - 1,
              _m@3
          end
      end
  end.

%% list(prod(nat(), nat()))
'r_lit2_cases'() ->
  [{0, 400} | [{1, 400} | [{2, 1000} | [{5, 2} | [{3, 0} | []]]]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_lit2'() ->
  {fun 'r_lit2'/1, 'r_lit2_cases'()}.

%% (list(nat()) -> nat())
'r_lit3'(_l@0) ->
  case _l@0 of
    [] ->
      3;
    [_x@1 | _l0@2] ->
      case _x@1 of
        0 ->
          case _l0@2 of
            [] ->
              1;
            [_@3 | _@4] ->
              3
          end;
        _S@8 when erlang:is_integer(_S@8), _S@8 > 0 ->
          case _l0@2 of
            [] ->
              'erlang':'+'(2, _x@1);
            [_@6 | _@7] ->
              3
          end
      end
  end.

%% list(prod(list(nat()), nat()))
'r_lit3_cases'() ->
  [{[0 | []], 1} | [{[7 | []], 9} | [{[0 | [1 | []]], 3} | [{[], 3} | []]]]].

%% prod((list(nat()) -> nat()), list(prod(list(nat()), nat())))
'res_r_lit3'() ->
  {fun 'r_lit3'/1, 'r_lit3_cases'()}.

%% (list(nat()) -> nat())
'r_suml'(_l@0) ->
  case _l@0 of
    [] ->
      0;
    [_a@1 | _l0@2] ->
      case _l0@2 of
        [] ->
          _a@1;
        [_b@3 | _l1@4] ->
          case _l1@4 of
            [] ->
              'erlang':'+'(_a@1, _b@3);
            [_@5 | _@6] ->
              _a@1
          end
      end
  end.

%% list(prod(list(nat()), nat()))
'r_suml_cases'() ->
  [{[], 0} |
   [{[4 | []], 4} | [{[4 | [9 | []]], 13} | [{[4 | [9 | [1 | []]]], 4} | []]]]].

%% prod((list(nat()) -> nat()), list(prod(list(nat()), nat())))
'res_r_suml'() ->
  {fun 'r_suml'/1, 'r_suml_cases'()}.

%% (list(option(nat())) -> nat())
'r_nm'(_l@0) ->
  case _l@0 of
    [] ->
      0;
    [_o@1 | _rest@2] ->
      case _o@1 of
        {'value', _x@3} ->
          case _rest@2 of
            [] ->
              _x@3;
            [_o@4 | _@5] ->
              case _o@4 of
                {'value', _y@6} ->
                  'erlang':'+'(_x@3, _y@6);
                'undefined' ->
                  _x@3
              end
          end;
        'undefined' ->
          100
      end
  end.

%% list(prod(list(option(nat())), nat()))
'r_nm_cases'() ->
  [{[{'value', 3} | [{'value', 4} | []]], 7} |
   [{[{'value', 3} | ['undefined' | []]], 3} |
    [{['undefined' | [{'value', 1} | []]], 100} |
     [{[], 0} | [{[{'value', 9} | []], 9} | []]]]]].

%% prod((list(option(nat())) -> nat()), list(prod(list(option(nat())), nat())))
'res_r_nm'() ->
  {fun 'r_nm'/1, 'r_nm_cases'()}.

%% (nat() -> (nat() -> nat()))
'r_cmp'(_a@0, _b@1) ->
  case 'Stdlib.Arith.PeanoNat.Nat':'compare'(_a@0, _b@1) of
    'Eq' ->
      0;
    'Lt' ->
      1;
    'Gt' ->
      2
  end.

%% list(prod(prod(nat(), nat()), nat()))
'r_cmp_cases'() ->
  [{{3, 5}, 1} | [{{5, 3}, 2} | [{{4, 4}, 0} | []]]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_r_cmp'() ->
  {fun 'r_cmp'/2, 'r_cmp_cases'()}.

%% (Z() -> nat())
'r_zsign'(_z@0) ->
  (rocq_shim:z_match)(fun() ->
                        0
                      end, fun(_@1) ->
                             1
                           end, fun(_@2) ->
                                  2
                                end, _z@0).

%% list(prod(Z(), nat()))
'r_zsign_cases'() ->
  [{0, 0} | [{5, 1} | [{-5, 2} | []]]].

%% prod((Z() -> nat()), list(prod(Z(), nat())))
'res_r_zsign'() ->
  {fun 'r_zsign'/1, 'r_zsign_cases'()}.

%% (option(nat()) -> nat())
'r_opt'(_o@0) ->
  case _o@0 of
    {'value', _x@1} ->
      _x@1;
    'undefined' ->
      0
  end.

%% list(prod(option(nat()), nat()))
'r_opt_cases'() ->
  [{{'value', 3}, 3} | [{'undefined', 0} | []]].

%% prod((option(nat()) -> nat()), list(prod(option(nat()), nat())))
'res_r_opt'() ->
  {fun 'r_opt'/1, 'r_opt_cases'()}.

%% (prod(nat(), nat()) -> nat())
'r_pr'(_p@0) ->
  {_a@1, _b@2} = _p@0,
  'erlang':'+'('erlang':'*'(_a@1, 10), _b@2).

%% list(prod(prod(nat(), nat()), nat()))
'r_pr_cases'() ->
  [{{4, 7}, 47} | [{{0, 0}, 0} | []]].

%% prod((prod(nat(), nat()) -> nat()), list(prod(prod(nat(), nat()), nat())))
'res_r_pr'() ->
  {fun 'r_pr'/1, 'r_pr_cases'()}.

%% ((nat() -> _1) -> ((bool() -> _1) -> (S2() -> _1)))
'S2_rect'(_inl@0, _inr@1, _s@2) ->
  case _s@2 of
    {'inl', _n@3} ->
      _inl@0(_n@3);
    {'inr', _b@4} ->
      _inr@1(_b@4)
  end.

%% ((nat() -> _1) -> ((bool() -> _1) -> (S2() -> _1)))
'S2_rec'(_inl@0, _inr@1, _s@2) ->
  case _s@2 of
    {'inl', _n@3} ->
      _inl@0(_n@3);
    {'inr', _b@4} ->
      _inr@1(_b@4)
  end.

%% (S2() -> nat())
'r_s'(_x@0) ->
  case _x@0 of
    {'inl', _n@1} ->
      _n@1;
    {'inr', _b@2} ->
      case _b@2 of
        'true' ->
          100;
        'false' ->
          200
      end
  end.

%% list(prod(S2(), nat()))
'r_s_cases'() ->
  [{{'inl', 4}, 4} |
   [{{'inr', 'true'}, 100} | [{{'inr', 'false'}, 200} | []]]].

%% prod((S2() -> nat()), list(prod(S2(), nat())))
'res_r_s'() ->
  {fun 'r_s'/1, 'r_s_cases'()}.

%% (sig(nat()) -> nat())
'r_sg'(_x@0) ->
  _x@0.

%% list(prod(sig(nat()), nat()))
'r_sg_cases'() ->
  [{3, 3} | []].

%% prod((sig(nat()) -> nat()), list(prod(sig(nat()), nat())))
'res_r_sg'() ->
  {fun 'r_sg'/1, 'r_sg_cases'()}.

%% (R() -> (nat() -> nat()))
'f'(_r@0, _eta@1) ->
  {'mkR', _f@2, _@3} = _r@0,
  _f@2(_eta@1).

%% (R() -> nat())
'n'(_r@0) ->
  {'mkR', _@1, _n@2} = _r@0,
  _n@2.

%% (R() -> nat())
'r_use'(_r@0) ->
  'erlang':'+'(begin
                 {'mkR', _f@1, _@2} = _r@0,
                 _f@1(1)
               end,
               begin
                 {'mkR', _f@3, _@4} = _r@0,
                 _f@3(begin
                        {'mkR', _@5, _n@6} = _r@0,
                        _n@6
                      end)
               end).

%% list(prod(R(), nat()))
'r_use_cases'() ->
  [{{'mkR',
     fun(_x@1) ->
       (fun _fix@2(_x@3, _x@4) ->
          case _x@3 of
            0 ->
              0;
            _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
              _x@5 = _S@11 - 1,
              (fun _fix@6(_x@7, _x@8) ->
                 case _x@7 of
                   0 ->
                     _x@8;
                   _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                     _x@9 = _S@10 - 1,
                     'erlang':'+'(_fix@6(_x@9, _x@8), 1)
                 end
               end)(_x@4, _fix@2(_x@5, _x@4))
          end
        end)(_x@1, 3)
     end,
     7},
    24} |
   [{{'mkR', fun(_x@0) ->
               'erlang':'+'(_x@0, 1)
             end, 0}, 3} | []]].

%% prod((R() -> nat()), list(prod(R(), nat())))
'res_r_use'() ->
  {fun 'r_use'/1, 'r_use_cases'()}.

%% (Rr() -> nat())
'rn'(_r@0) ->
  _r@0.

%% (Rr() -> nat())
'r_recprop'(_r@0) ->
  'erlang':'+'(_r@0, _r@0).

%% list(prod(Rr(), nat()))
'r_recprop_cases'() ->
  [{5, 10} | []].

%% prod((Rr() -> nat()), list(prod(Rr(), nat())))
'res_r_recprop'() ->
  {fun 'r_recprop'/1, 'r_recprop_cases'()}.

%% ((nat() -> _1) -> ((rtree() -> _1) -> (rtree() -> _1)))
'rtree_rect'(_leaf@0, _node@1, _r@2) ->
  case _r@2 of
    {'leaf', _n@3} ->
      _leaf@0(_n@3);
    {'node', _r0@4} ->
      _node@1(_r0@4)
  end.

%% ((nat() -> _1) -> ((rtree() -> _1) -> (rtree() -> _1)))
'rtree_rec'(_leaf@0, _node@1, _r@2) ->
  case _r@2 of
    {'leaf', _n@3} ->
      _leaf@0(_n@3);
    {'node', _r0@4} ->
      _node@1(_r0@4)
  end.

%% (_1 -> ((rtree() -> (rtree() -> (_1 -> _1))) -> (rtree() -> _1)))
'rforest_rect'(_fnil@0, _fcons@1, _r@2) ->
  case _r@2 of
    'fnil' ->
      _fnil@0;
    {'fcons', _r0@3, _r1@4} ->
      _fcons@1(_r0@3, _r1@4, 'rforest_rect'(_fnil@0, _fcons@1, _r1@4))
  end.

%% (_1 -> ((rtree() -> (rtree() -> (_1 -> _1))) -> (rtree() -> _1)))
'rforest_rec'(_fnil@0, _fcons@1, _r@2) ->
  case _r@2 of
    'fnil' ->
      _fnil@0;
    {'fcons', _r0@3, _r1@4} ->
      _fcons@1(_r0@3, _r1@4, 'rforest_rec'(_fnil@0, _fcons@1, _r1@4))
  end.

%% (rtree() -> nat())
'r_sumt'(_t@0) ->
  case _t@0 of
    {'leaf', _n@1} ->
      _n@1;
    {'node', _f@2} ->
      'r_sumf'(_f@2)
  end.

%% (rtree() -> nat())
'r_sumf'(_f@0) ->
  case _f@0 of
    'fnil' ->
      0;
    {'fcons', _t@1, _@2} ->
      'erlang':'+'('r_sumt'(_t@1), 'r_sumf'(_@2))
  end.

%% list(prod(rtree(), nat()))
'r_sumt_cases'() ->
  [{{'node',
     {'fcons',
      {'leaf', 1},
      {'fcons', {'leaf', 2}, {'fcons', {'node', 'fnil'}, 'fnil'}}}},
    3} |
   [{{'leaf', 7}, 7} | []]].

%% prod((rtree() -> nat()), list(prod(rtree(), nat())))
'res_r_sumt'() ->
  {fun 'r_sumt'/1, 'r_sumt_cases'()}.

%% list(prod(rtree(), nat()))
'r_sumf_cases'() ->
  [{'fnil', 0} | [{{'fcons', {'leaf', 3}, 'fnil'}, 3} | []]].

%% prod((rtree() -> nat()), list(prod(rtree(), nat())))
'res_r_sumf'() ->
  {fun 'r_sumf'/1, 'r_sumf_cases'()}.

%% (bool() -> option((nat() -> nat())))
'r_mf'(_b@0) ->
  case _b@0 of
    'true' ->
      {'value', fun(_x@1) ->
                  'erlang':'+'(_x@1, 1)
                end};
    'false' ->
      'undefined'
  end.

%% (bool() -> nat())
'r_pick'(_b@0) ->
  case 'r_mf'(_b@0) of
    {'value', _f@1} ->
      _f@1(1);
    'undefined' ->
      0
  end.

%% list(prod(bool(), nat()))
'r_pick_cases'() ->
  [{'true', 2} | [{'false', 0} | []]].

%% prod((bool() -> nat()), list(prod(bool(), nat())))
'res_r_pick'() ->
  {fun 'r_pick'/1, 'r_pick_cases'()}.

%% (bool() -> (bool() -> bool()))
'r_bo'(_a@0, _b@1) ->
  (((_a@0) andalso (_b@1)) orelse ((_a@0) andalso ('erlang':'not'(_b@1)))) orelse ('erlang':'not'
                                                                    ((_a@0) orelse (_b@1))).

%% list(prod(prod(bool(), bool()), bool()))
'r_bo_cases'() ->
  [{{'true', 'true'}, 'true'} |
   [{{'true', 'false'}, 'true'} |
    [{{'false', 'false'}, 'true'} | [{{'false', 'true'}, 'false'} | []]]]].

%% prod((bool() -> (bool() -> bool())),
%%      list(prod(prod(bool(), bool()), bool())))
'res_r_bo'() ->
  {fun 'r_bo'/2, 'r_bo_cases'()}.

%% (list(nat()) -> nat())
'r_std_hof'(_l@0) ->
  'erlang':'+'('erlang':'+'('erlang':'+'('erlang':'+'('erlang':'+'('erlang':'+'
                                                                    ('Stdlib.Lists.List':'fold_left'
                                                                    (fun 'Stdlib.Arith.PeanoNat.Nat':'add'/2,
                                                                    _l@0, 0),
                                                                    'Stdlib.Lists.List':'fold_left'
                                                                    (fun 'Stdlib.Arith.PeanoNat.Nat':'add'/2,
                                                                    'Corelib.Lists.ListDef':'map'
                                                                    (fun
                                                                    (_x@1) ->
                                                                    'erlang':'*'
                                                                    (_x@1, 2)
                                                                    end, 
                                                                    _l@0), 0)),
                                                                   'Stdlib.Lists.List':'fold_right'
                                                                    (fun 'Stdlib.Arith.PeanoNat.Nat':'add'/2,
                                                                    0, 
                                                                    _l@0)),
                                                      'erlang':'length'
                                                        ('Stdlib.Lists.List':'filter'
                                                           (fun(_x@2) ->
                                                              'Stdlib.Arith.PeanoNat.Nat':'eqb'
                                                                (_x@2, 2)
                                                            end, _l@0))),
                                         case 'Stdlib.Lists.List':'nth_error'
                                                (_l@0, 1) of
                                           {'value', _x@3} ->
                                             _x@3;
                                           'undefined' ->
                                             0
                                         end),
                            'erlang':'length'('Stdlib.Lists.List':'concat'
                                                ([[1 | [2 | []]] |
                                                  [[3 | []] |
                                                   [[4 | [5 | []]] | []]]]))),
               case 'lists':'reverse'([1 | [2 | [3 | []]]]) of
                 [] ->
                   0;
                 [_n@4 | _l0@5] ->
                   case _n@4 of
                     0 ->
                       0;
                     _S@29 when erlang:is_integer(_S@29), _S@29 > 0 ->
                       _n0@6 = _S@29 - 1,
                       case _n0@6 of
                         0 ->
                           0;
                         _S@28 when erlang:is_integer(_S@28), _S@28 > 0 ->
                           _n1@7 = _S@28 - 1,
                           case _n1@7 of
                             0 ->
                               0;
                             _S@27 when erlang:is_integer(_S@27), _S@27 > 0 ->
                               _n2@8 = _S@27 - 1,
                               case _n2@8 of
                                 0 ->
                                   case _l0@5 of
                                     [] ->
                                       0;
                                     [_n3@9 | _l1@10] ->
                                       case _n3@9 of
                                         0 ->
                                           0;
                                         _S@24 when erlang:is_integer(_S@24), _S@24 > 0 ->
                                           _n4@11 = _S@24 - 1,
                                           case _n4@11 of
                                             0 ->
                                               0;
                                             _S@23 when erlang:is_integer(_S@23), _S@23 > 0 ->
                                               _n5@12 = _S@23 - 1,
                                               case _n5@12 of
                                                 0 ->
                                                   case _l1@10 of
                                                     [] ->
                                                       0;
                                                     [_n6@13 | _l2@14] ->
                                                       case _n6@13 of
                                                         0 ->
                                                           0;
                                                         _S@20 when erlang:is_integer(_S@20), _S@20 > 0 ->
                                                           _n7@15 = _S@20 - 1,
                                                           case _n7@15 of
                                                             0 ->
                                                               case _l2@14 of
                                                                 [] ->
                                                                   100;
                                                                 [_@16 |
                                                                  _@17] ->
                                                                   0
                                                               end;
                                                             _S@19 when erlang:is_integer(_S@19), _S@19 > 0 ->
                                                               0
                                                           end
                                                       end
                                                   end;
                                                 _S@22 when erlang:is_integer(_S@22), _S@22 > 0 ->
                                                   0
                                               end
                                           end
                                       end
                                   end;
                                 _S@26 when erlang:is_integer(_S@26), _S@26 > 0 ->
                                   0
                               end
                           end
                       end
                   end
               end).

%% list(prod(list(nat()), nat()))
'r_std_hof_cases'() ->
  [{[1 | [2 | [3 | []]]], 132} | [{[], 105} | [{[5 | []], 125} | []]]].

%% prod((list(nat()) -> nat()), list(prod(list(nat()), nat())))
'res_r_std_hof'() ->
  {fun 'r_std_hof'/1, 'r_std_hof_cases'()}.

%% (nat() -> nat())
'r_nat_std'(_n@0) ->
  'erlang':'+'('erlang':'+'('erlang':'+'('erlang':'+'('erlang':'+'('erlang':'+'
                                                                    ('Stdlib.Arith.PeanoNat.Nat':'iter'
                                                                    (3,
                                                                    fun
                                                                    (_x@1) ->
                                                                    'erlang':'+'
                                                                    (_x@1, 1)
                                                                    end, 0),
                                                                    'Stdlib.Arith.PeanoNat.Nat':'pred'
                                                                    (_n@0)),
                                                                   'Stdlib.Arith.PeanoNat.Nat':'double'
                                                                    (3)),
                                                      'Stdlib.Arith.PeanoNat.Nat':'pow'
                                                        (2, 3)),
                                         'Stdlib.Arith.PeanoNat.Nat':'log2'(8)),
                            'Stdlib.Arith.PeanoNat.Nat':'max'(3, _n@0)),
               'Stdlib.Arith.PeanoNat.Nat':'min'(3, _n@0)).

%% list(prod(nat(), nat()))
'r_nat_std_cases'() ->
  [{4, 30} | [{9, 40} | [{3, 28} | []]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_nat_std'() ->
  {fun 'r_nat_std'/1, 'r_nat_std_cases'()}.

%% (nat() -> nat())
'r_sumto'(_n@0) ->
  case _n@0 of
    0 ->
      0;
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _n0@1 = _S@2 - 1,
      'erlang':'+'('erlang':'+'(_n0@1, 1), 'r_sumto'(_n0@1))
  end.

%% list(prod(nat(), nat()))
'r_sumto_cases'() ->
  [{4, 10} | [{0, 0} | [{10, 55} | []]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_sumto'() ->
  {fun 'r_sumto'/1, 'r_sumto_cases'()}.

%% (list(nat()) -> nat())
'r_len'(_l@0) ->
  case _l@0 of
    [] ->
      0;
    [_@1 | _l0@2] ->
      'erlang':'+'('r_len'(_l0@2), 1)
  end.

%% list(prod(list(nat()), nat()))
'r_len_cases'() ->
  [{[1 | [2 | [3 | []]]], 3} | [{[], 0} | [{[5 | []], 1} | []]]].

%% prod((list(nat()) -> nat()), list(prod(list(nat()), nat())))
'res_r_len'() ->
  {fun 'r_len'/1, 'r_len_cases'()}.

%% (Z() -> (Z() -> Z()))
'r_zf'(_a@0, _b@1) ->
  'erlang':'-'('rocq_shim':'z_div'('erlang':'+'('erlang':'*'(_a@0, _b@1),
                                                'rocq_shim':'nat_to_z'(3)),
                                   'rocq_shim':'nat_to_z'(2)),
               'rocq_shim':'z_mod'(_a@0, _b@1)).

%% list(prod(prod(Z(), Z()), Z()))
'r_zf_cases'() ->
  [{{-17, 5}, -44} | [{{100, -7}, -344} | []]].

%% prod((Z() -> (Z() -> Z())), list(prod(prod(Z(), Z()), Z())))
'res_r_zf'() ->
  {fun 'r_zf'/2, 'r_zf_cases'()}.

%% (Z() -> Z())
'r_zg'(_z@0) ->
  'erlang':'+'('erlang':'+'('erlang':'+'('erlang':'+'('erlang':'max'('erlang':'min'
                                                                    (_z@0,
                                                                    'rocq_shim':'nat_to_z'
                                                                    (5)),
                                                                    'erlang':'abs'
                                                                    (_z@0)),
                                                      'rocq_shim':'nat_to_z'
                                                        (3)),
                                         'rocq_shim':'nat_to_z'('rocq_shim':'z_to_nat'
                                                                  (_z@0))),
                            case 'erlang':'<'(_z@0, 'rocq_shim':'nat_to_z'(0)) of
                              'true' ->
                                10;
                              'false' ->
                                20
                            end),
               case 'rocq_shim':'z_compare'(_z@0, 'rocq_shim':'nat_to_z'(5)) of
                 'Eq' ->
                   100;
                 'Lt' ->
                   200;
                 'Gt' ->
                   300
               end).

%% list(prod(Z(), Z()))
'r_zg_cases'() ->
  [{0, 223} | [{-3, 216} | [{5, 133} | [{9, 341} | []]]]].

%% prod((Z() -> Z()), list(prod(Z(), Z())))
'res_r_zg'() ->
  {fun 'r_zg'/1, 'r_zg_cases'()}.

%% (list(Z()) -> Z())
'r_zfold'(_l@0) ->
  'Stdlib.Lists.List':'fold_left'(fun 'erlang':'+'/2, _l@0,
                                  'rocq_shim':'nat_to_z'(0)).

%% list(prod(list(Z()), Z()))
'r_zfold_cases'() ->
  [{[1 | [2 | [3 | []]]], 6} | [{[], 0} | [{[5 | []], 5} | []]]].

%% prod((list(Z()) -> Z()), list(prod(list(Z()), Z())))
'res_r_zfold'() ->
  {fun 'r_zfold'/1, 'r_zfold_cases'()}.

%% (Z() -> Z())
'r_ztwice'(_z@0) ->
  (rocq_shim:z_match)(fun() ->
                        'rocq_shim':'nat_to_z'(0)
                      end, fun(_@1) ->
                             'erlang':'+'(_z@0, _z@0)
                           end,
                      fun(_@2) ->
                        'erlang':'*'(_z@0, 'rocq_shim':'nat_to_z'(2))
                      end, _z@0).

%% list(prod(Z(), Z()))
'r_ztwice_cases'() ->
  [{3, 6} | [{-5, -10} | [{0, 0} | []]]].

%% prod((Z() -> Z()), list(prod(Z(), Z())))
'res_r_ztwice'() ->
  {fun 'r_ztwice'/1, 'r_ztwice_cases'()}.

%% (nat() -> (nat() -> nat()))
'r_cap'(_eta@0, _@1) ->
  _eta@2 = 'erlang':'+'(_eta@0, 1),
  _w@3 = 'erlang':'*'(_eta@2, 2),
  'erlang':'+'(_w@3, _w@3).

%% list(prod(prod(nat(), nat()), nat()))
'r_cap_cases'() ->
  [{{3, 4}, 16} | [{{0, 0}, 4} | []]].

%% prod((nat() -> (nat() -> nat())), list(prod(prod(nat(), nat()), nat())))
'res_r_cap'() ->
  {fun 'r_cap'/2, 'r_cap_cases'()}.

%% (nat() -> nat())
'r_ls'(_a@0) ->
  _x@1 = 'erlang':'+'(_a@0, 1),
  _f@2 = fun(_x@3) ->
           'erlang':'*'(_x@3, 2)
         end,
  _x@4 = _f@2(_x@1),
  'erlang':'+'(_x@4, _a@0).

%% list(prod(nat(), nat()))
'r_ls_cases'() ->
  [{3, 11} | [{0, 2} | []]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_r_ls'() ->
  {fun 'r_ls'/1, 'r_ls_cases'()}.

