-module('Stdlib.Vectors.Vector').
-compile([no_auto_import, nowarn_unused_function]).
-export(['cast'/3,
         'eq_dec'/4,
         'eqb'/5,
         'to_list'/2,
         'of_list'/1,
         'fold_left2'/5,
         'fold_right2'/5,
         'fold_right'/4,
         'fold_left'/4,
         'map2'/4,
         'map'/3,
         'rev'/2,
         'rev_append'/4,
         'rev_append_tail'/4,
         'splitat'/3,
         'append'/4,
         'trunc'/3,
         'take'/3,
         'shiftrepeat'/2,
         'shiftin'/3,
         'shiftout'/2,
         'uncons'/2,
         'tl'/2,
         'replace_order'/4,
         'replace'/4,
         'nth_order'/3,
         'nth'/3,
         'const'/2,
         'last'/2,
         'hd'/2,
         'rect2'/5,
         'caseS\''/3,
         'caseS'/3,
         'case0'/2,
         'rectS'/4,
         't_rec'/4,
         't_rect'/4
         ]).

%% (_2 -> ((_1 -> (nat() -> (t(_1) -> (_2 -> _2)))) -> (nat() -> (t(_1) -> _2))))
't_rect'(_nil@0, _cons@1, _dummy@2, _t@3) ->
  case _t@3 of
    'nil' ->
      _nil@0;
    {'cons', _h@4, _n0@5, _t0@6} ->
      _cons@1(_h@4, _n0@5, _t0@6, 't_rect'(_nil@0, _cons@1, _n0@5, _t0@6))
  end.

%% (_2 -> ((_1 -> (nat() -> (t(_1) -> (_2 -> _2)))) -> (nat() -> (t(_1) -> _2))))
't_rec'(_nil@0, _cons@1, _dummy@2, _t@3) ->
  case _t@3 of
    'nil' ->
      _nil@0;
    {'cons', _h@4, _n0@5, _t0@6} ->
      _cons@1(_h@4, _n0@5, _t0@6, 't_rec'(_nil@0, _cons@1, _n0@5, _t0@6))
  end.

%% ((_1 -> _2) -> ((_1 -> (nat() -> (t(_1) -> (_2 -> _2)))) -> 
%%                 (nat() -> (t(_1) -> _2))))
'rectS'(_bas@0, _rect@1, _dummy@2, _v@3) ->
  case _v@3 of
    'nil' ->
      '~ROCQ_PROP';
    {'cons', _a@4, _n0@5, _v@6} ->
      case _n0@5 of
        0 ->
          case _v@6 of
            'nil' ->
              _bas@0(_a@4);
            {'cons', _x@7, _x@8, _x@9} ->
              'erlang':'error'(<<117, 110, 114, 101, 97, 99, 104, 97, 98, 108, 101, 32, 45, 32, 100, 117, 109, 109, 121, 32, 99, 97, 108, 108, 101, 101>>)
          end;
        _S@11 when erlang:is_integer(_S@11), _S@11 > 0 ->
          _@10 = _S@11 - 1,
          _rect@1(_a@4, _@10, _v@6, 'rectS'(_bas@0, _rect@1, _@10, _v@6))
      end
  end.

%% (_2 -> (t(_1) -> _2))
'case0'(_H@0, _v@1) ->
  case _v@1 of
    'nil' ->
      _H@0;
    {'cons', _x@2, _x@3, _x@4} ->
      'erlang':'error'(<<117, 110, 114, 101, 97, 99, 104, 97, 98, 108, 101, 32, 45, 32, 100, 117, 109, 109, 121, 32, 99, 97, 108, 108, 101, 101>>)
  end.

%% ((_1 -> (nat() -> (t(_1) -> _2))) -> (nat() -> (t(_1) -> _2)))
'caseS'(_H@0, _dummy@1, _v@2) ->
  case _v@2 of
    'nil' ->
      '~ROCQ_PROP';
    {'cons', _h@3, _n0@4, _t@5} ->
      _H@0(_h@3, _n0@4, _t@5)
  end.

%% (nat() -> (t(_1) -> ((_1 -> (t(_1) -> _2)) -> _2)))
'caseS\''(_dummy@0, _v@1, _H@2) ->
  case _v@1 of
    'nil' ->
      'erlang':'error'(<<117, 110, 114, 101, 97, 99, 104, 97, 98, 108, 101, 32, 45, 32, 100, 117, 109, 109, 121, 32, 99, 97, 108, 108, 101, 101>>);
    {'cons', _h@3, _dummy@4, _t@5} ->
      _H@2(_h@3, _t@5)
  end.

%% (_3 -> ((nat() -> (t(_1) -> (t(_2) -> (_3 -> (_1 -> (_2 -> _3)))))) -> 
%%         (nat() -> (t(_1) -> (t(_2) -> _3)))))
'rect2'(_bas@0, _rect@1, _dummy@2, _v1@3, _v2@4) ->
  case _v1@3 of
    'nil' ->
      'case0'(_bas@0, _v2@4);
    {'cons', _h1@5, _@6, _t1@7} ->
      'caseS\''(_@6, _v2@4,
                fun(_h2@8, _t2@9) ->
                  _rect@1(_@6, _t1@7, _t2@9,
                          'rect2'(_bas@0, _rect@1, _@6, _t1@7, _t2@9), 
                          _h1@5, _h2@8)
                end)
  end.

%% (nat() -> (t(_1) -> _1))
'hd'(_eta@0, _eta@1) ->
  'caseS'(fun(_h@2, _dummy@3, _dummy@4) ->
            _h@2
          end, _eta@0, _eta@1).

%% (nat() -> (t(_1) -> _1))
'last'(_eta@0, _eta@1) ->
  'rectS'(fun(_a@2) ->
            _a@2
          end, fun(_dummy@3, _dummy@4, _dummy@5, _H@6) ->
                 _H@6
               end,
          _eta@0, _eta@1).

%% (_1 -> (nat() -> t(_1)))
'const'(_a@0, _n@1) ->
  case _n@1 of
    0 ->
      'nil';
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n0@2 = _S@3 - 1,
      {'cons', _a@0, _n0@2, 'const'(_a@0, _n0@2)}
  end.

%% (nat() -> (t(_1) -> (t() -> _1)))
'nth'(_dummy@0, _v@1, _p@2) ->
  case _v@1 of
    'nil' ->
      'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
    {'cons', _x@3, _dummy@4, _@5} ->
      case _p@2 of
        {'F1', _dummy@6} ->
          _x@3;
        {'FS', _n0@7, _@8} ->
          'nth'('Corelib.Init.Nat':'pred'('erlang':'+'(_n0@7, 1)), _@5, _@8)
      end
  end.

%% (nat() -> (t(_1) -> (nat() -> _1)))
'nth_order'(_n@0, _v@1, _p@2) ->
  'nth'(_n@0, _v@1, 'Stdlib.Vectors.Fin':'of_nat_lt'(_p@2, _n@0)).

%% (nat() -> (t(_1) -> (t() -> (_1 -> t(_1)))))
'replace'(_dummy@0, _v@1, _p@2, _a@3) ->
  case _p@2 of
    {'F1', _k@4} ->
      'caseS\''(_k@4, _v@1,
                fun(_dummy@5, _t@6) ->
                  {'cons', _a@3, _k@4, _t@6}
                end);
    {'FS', _k@7, _@8} ->
      'caseS\''(_k@7, _v@1,
                fun(_h@9, _t@10) ->
                  {'cons', _h@9, _k@7, 'replace'(_k@7, _t@10, _@8, _a@3)}
                end)
  end.

%% (nat() -> (t(_1) -> (nat() -> (_1 -> t(_1)))))
'replace_order'(_n@0, _v@1, _p@2, _eta@3) ->
  'replace'(_n@0, _v@1, 'Stdlib.Vectors.Fin':'of_nat_lt'(_p@2, _n@0), _eta@3).

%% (nat() -> (t(_1) -> t(_1)))
'tl'(_eta@0, _eta@1) ->
  'caseS'(fun(_dummy@2, _dummy@3, _t@4) ->
            _t@4
          end, _eta@0, _eta@1).

%% (nat() -> (t(_1) -> prod(_1, t(_1))))
'uncons'(_n@0, _v@1) ->
  {'hd'(_n@0, _v@1), 'tl'(_n@0, _v@1)}.

%% (nat() -> (t(_1) -> t(_1)))
'shiftout'(_eta@0, _eta@1) ->
  'rectS'(fun(_dummy@2) ->
            'nil'
          end,
          fun(_h@3, _n@4, _dummy@5, _H@6) ->
            {'cons', _h@3, _n@4, _H@6}
          end, _eta@0, _eta@1).

%% (nat() -> (_1 -> (t(_1) -> t(_1))))
'shiftin'(_dummy@0, _a@1, _v@2) ->
  case _v@2 of
    'nil' ->
      {'cons', _a@1, 0, 'nil'};
    {'cons', _h@3, _n0@4, _t@5} ->
      {'cons', _h@3, 'erlang':'+'(_n0@4, 1), 'shiftin'(_n0@4, _a@1, _t@5)}
  end.

%% (nat() -> (t(_1) -> t(_1)))
'shiftrepeat'(_eta@0, _eta@1) ->
  'rectS'(fun(_h@2) ->
            {'cons', _h@2, 1, {'cons', _h@2, 0, 'nil'}}
          end,
          fun(_h@3, _n@4, _dummy@5, _H@6) ->
            {'cons', _h@3, 'erlang':'+'(_n@4, 2), _H@6}
          end, _eta@0, _eta@1).

%% (nat() -> (nat() -> (t(_1) -> t(_1))))
'take'(_dummy@0, _p@1, _v@2) ->
  case _p@1 of
    0 ->
      'nil';
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _@3 = _S@7 - 1,
      case _v@2 of
        'nil' ->
          'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
        {'cons', _x@4, _n0@5, _xs@6} ->
          {'cons', _x@4, _@3, 'take'(_n0@5, _@3, _xs@6)}
      end
  end.

%% (nat() -> (nat() -> (t(_1) -> t(_1))))
'trunc'(_n@0, _p@1, _x@2) ->
  case _p@1 of
    0 ->
      _x@2;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@3 = _S@4 - 1,
      'shiftout'('rocq_shim':'nat_sub'(_n@0, 'erlang':'+'(_n0@3, 1)),
                 'trunc'(_n@0, _n0@3, _x@2))
  end.

%% (nat() -> (nat() -> (t(_1) -> (t(_1) -> t(_1)))))
'append'(_dummy@0, _p@1, _v@2, _w@3) ->
  case _v@2 of
    'nil' ->
      _w@3;
    {'cons', _a@4, _n0@5, _@6} ->
      {'cons',
       _a@4,
       'erlang':'+'(_n0@5, _p@1),
       'append'(_n0@5, _p@1, _@6, _w@3)}
  end.

%% (nat() -> (nat() -> (t(_1) -> prod(t(_1), t(_1)))))
'splitat'(_l@0, _r@1, _v@2) ->
  case _l@0 of
    0 ->
      {'nil', _v@2};
    _S@16 when erlang:is_integer(_S@16), _S@16 > 0 ->
      _@3 = _S@16 - 1,
      {_v1@4, _v2@5} = 'splitat'(_@3, _r@1,
                                 'tl'((fun _fix@11(_n@12, _m@13) ->
                                         case _n@12 of
                                           0 ->
                                             _m@13;
                                           _S@15 when erlang:is_integer(_S@15), _S@15 > 0 ->
                                             _p@14 = _S@15 - 1,
                                             'erlang':'+'(_fix@11(_p@14,
                                                                  _m@13),
                                                          1)
                                         end
                                       end)(_@3, _r@1),
                                      _v@2)),
      {{'cons',
        'hd'((fun _fix@6(_n@7, _m@8) ->
                case _n@7 of
                  0 ->
                    _m@8;
                  _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                    _p@9 = _S@10 - 1,
                    'erlang':'+'(_fix@6(_p@9, _m@8), 1)
                end
              end)(_@3, _r@1),
             _v@2),
        _@3,
        _v1@4},
       _v2@5}
  end.

%% (nat() -> (nat() -> (t(_1) -> (t(_1) -> t(_1)))))
'rev_append_tail'(_dummy@0, _p@1, _v@2, _w@3) ->
  case _v@2 of
    'nil' ->
      _w@3;
    {'cons', _a@4, _n0@5, _@6} ->
      'rev_append_tail'(_n0@5, 'erlang':'+'(_p@1, 1), _@6,
                        {'cons', _a@4, _p@1, _w@3})
  end.

%% (nat() -> (nat() -> (t(_1) -> (t(_1) -> t(_1)))))
'rev_append'(_eta@0, _eta@1, _eta@2, _eta@3) ->
  'rev_append_tail'(_eta@0, _eta@1, _eta@2, _eta@3).

%% (nat() -> (t(_1) -> t(_1)))
'rev'(_n@0, _v@1) ->
  'rev_append'(_n@0, 0, _v@1, 'nil').

%% ((_1 -> _2) -> (nat() -> (t(_1) -> t(_2))))
'map'(_f@0, _dummy@1, _v@2) ->
  case _v@2 of
    'nil' ->
      'nil';
    {'cons', _a@3, _n0@4, _@5} ->
      {'cons', _f@0(_a@3), _n0@4, 'map'(_f@0, _n0@4, _@5)}
  end.

%% ((_1 -> (_2 -> _3)) -> (nat() -> (t(_1) -> (t(_2) -> t(_3)))))
'map2'(_g@0, _eta@1, _eta@2, _eta@3) ->
  'rect2'('nil',
          fun(_n@4, _dummy@5, _dummy@6, _H@7, _a@8, _b@9) ->
            {'cons', _g@0(_a@8, _b@9), _n@4, _H@7}
          end, _eta@1, _eta@2, _eta@3).

%% ((_2 -> (_1 -> _2)) -> (_2 -> (nat() -> (t(_1) -> _2))))
'fold_left'(_f@0, _b@1, _dummy@2, _v@3) ->
  case _v@3 of
    'nil' ->
      _b@1;
    {'cons', _a@4, _n0@5, _w@6} ->
      'fold_left'(_f@0, _f@0(_b@1, _a@4), _n0@5, _w@6)
  end.

%% ((_1 -> (_2 -> _2)) -> (nat() -> (t(_1) -> (_2 -> _2))))
'fold_right'(_f@0, _dummy@1, _v@2, _b@3) ->
  case _v@2 of
    'nil' ->
      _b@3;
    {'cons', _a@4, _n0@5, _w@6} ->
      _f@0(_a@4, 'fold_right'(_f@0, _n0@5, _w@6, _b@3))
  end.

%% ((_1 -> (_2 -> (_3 -> _3))) -> (_3 -> (nat() -> (t(_1) -> (t(_2) -> _3)))))
'fold_right2'(_g@0, _c@1, _eta@2, _eta@3, _eta@4) ->
  'rect2'(_c@1,
          fun(_dummy@5, _dummy@6, _dummy@7, _H@8, _a@9, _b@10) ->
            _g@0(_a@9, _b@10, _H@8)
          end, _eta@2, _eta@3, _eta@4).

%% ((_1 -> (_2 -> (_3 -> _1))) -> (_1 -> (nat() -> (t(_2) -> (t(_3) -> _1)))))
'fold_left2'(_f@0, _a@1, _dummy@2, _v@3, _w@4) ->
  case _v@3 of
    'nil' ->
      'case0'(_a@1, _w@4);
    {'cons', _vh@5, _vn@6, _vt@7} ->
      'caseS\''(_vn@6, _w@4,
                fun(_wh@8, _wt@9) ->
                  'fold_left2'(_f@0, _f@0(_a@1, _vh@5, _wh@8), _vn@6, 
                               _vt@7, _wt@9)
                end)
  end.

%% (list(_1) -> t(_1))
'of_list'(_l@0) ->
  case _l@0 of
    [] ->
      'nil';
    [_h@1 | _tail@2] ->
      {'cons', _h@1, 'erlang':'length'(_tail@2), 'of_list'(_tail@2)}
  end.

%% (nat() -> (t(_1) -> list(_1)))
'to_list'(_n@0, _v@1) ->
  (fun _fix@2(_dummy@3, _v@4, _b@5) ->
     case _v@4 of
       'nil' ->
         _b@5;
       {'cons', _a@6, _n0@7, _w@8} ->
         [_a@6 | _fix@2(_n0@7, _w@8, _b@5)]
     end
   end)(_n@0, _v@1, []).

%% ((_1 -> (_1 -> bool())) -> (nat() -> (nat() -> (t(_1) -> (t(_1) -> bool())))))
'eqb'(_A_beq@0, _dummy@1, _dummy@2, _v1@3, _v2@4) ->
  case _v1@3 of
    'nil' ->
      case _v2@4 of
        'nil' ->
          'true';
        {'cons', _dummy@5, _dummy@6, _dummy@7} ->
          'false'
      end;
    {'cons', _h1@8, _n0@9, _t1@10} ->
      case _v2@4 of
        'nil' ->
          'false';
        {'cons', _h2@11, _n1@12, _t2@13} ->
          (_A_beq@0(_h1@8, _h2@11))
            andalso
            ('eqb'(_A_beq@0, _n0@9, _n1@12, _t1@10, _t2@13))
      end
  end.

%% ((_1 -> (_1 -> bool())) -> (nat() -> (t(_1) -> (t(_1) -> sumbool()))))
'eq_dec'(_A_beq@0, _n@1, _v1@2, _v2@3) ->
  case 'eqb'(_A_beq@0, _n@1, _n@1, _v1@2, _v2@3) of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (nat() -> (t(_1) -> (nat() -> t(_1))))
'cast'(_dummy@0, _v@1, _n@2) ->
  case _v@1 of
    'nil' ->
      case _n@2 of
        0 ->
          'nil';
        _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
          'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>)
      end;
    {'cons', _h@5, _n@6, _w@7} ->
      case _n@2 of
        0 ->
          'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
        _S@9 when erlang:is_integer(_S@9), _S@9 > 0 ->
          _@8 = _S@9 - 1,
          {'cons', _h@5, _@8, 'cast'(_n@6, _w@7, _@8)}
      end
  end.

