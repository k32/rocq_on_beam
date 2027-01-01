-module('Stdlib.Vectors.Fin').
-compile([no_auto_import, nowarn_unused_function]).
-export(['cast'/3,
         'eq_dec'/3,
         'eqb'/4,
         'depair'/4,
         'case_L_R'/5,
         'case_L_R\''/5,
         'R'/3,
         'L_R'/3,
         'L'/3,
         'weak'/5,
         'of_nat_lt'/2,
         'of_nat'/2,
         'to_nat'/2,
         'rect2'/7,
         'rectS'/4,
         'caseS'/4,
         'caseS\''/4,
         'case0'/1,
         't_rec'/4,
         't_rect'/4
         ]).

%% ((nat() -> _1) -> ((nat() -> (t() -> (_1 -> _1))) -> (nat() -> (t() -> _1))))
't_rect'(_F1@0, _FS@1, _dummy@2, _t@3) ->
  case _t@3 of
    {'F1', _n0@4} ->
      _F1@0(_n0@4);
    {'FS', _n0@5, _t0@6} ->
      _FS@1(_n0@5, _t0@6, 't_rect'(_F1@0, _FS@1, _n0@5, _t0@6))
  end.

%% ((nat() -> _1) -> ((nat() -> (t() -> (_1 -> _1))) -> (nat() -> (t() -> _1))))
't_rec'(_F1@0, _FS@1, _dummy@2, _t@3) ->
  case _t@3 of
    {'F1', _n0@4} ->
      _F1@0(_n0@4);
    {'FS', _n0@5, _t0@6} ->
      _FS@1(_n0@5, _t0@6, 't_rec'(_F1@0, _FS@1, _n0@5, _t0@6))
  end.

%% (t() -> _1)
'case0'(_dummy@0) ->
  fun(_dummy@1) ->
    'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>)
  end.

%% (nat() -> (t() -> (_1 -> ((t() -> _1) -> _1))))
'caseS\''(_dummy@0, _p@1, _P1@2, _PS@3) ->
  case _p@1 of
    {'F1', _dummy@4} ->
      _P1@2;
    {'FS', _dummy@5, _pp@6} ->
      _PS@3(_pp@6)
  end.

%% ((nat() -> _1) -> ((nat() -> (t() -> _1)) -> (nat() -> (t() -> _1))))
'caseS'(_P1@0, _PS@1, _n@2, _p@3) ->
  'caseS\''(_n@2, _p@3, _P1@0(_n@2), fun(_eta@4) ->
                                       _PS@1(_n@2, _eta@4)
                                     end).

%% ((nat() -> _1) -> ((nat() -> (t() -> (_1 -> _1))) -> (nat() -> (t() -> _1))))
'rectS'(_P1@0, _PS@1, _dummy@2, _p@3) ->
  case _p@3 of
    {'F1', _k@4} ->
      _P1@0(_k@4);
    {'FS', _n0@5, _pp@6} ->
      case _n0@5 of
        0 ->
          'case0'(_pp@6);
        _S@8 when erlang:is_integer(_S@8), _S@8 > 0 ->
          _k@7 = _S@8 - 1,
          _PS@1(_k@7, _pp@6, 'rectS'(_P1@0, _PS@1, _k@7, _pp@6))
      end
  end.

%% ((nat() -> _1) -> ((nat() -> (t() -> _1)) -> ((nat() -> (t() -> _1)) -> 
%%                                               ((nat
%%                                                 () -> 
%%                                                 (t
%%                                                  () -> 
%%                                                  (t() -> (_1 -> _1)))) -> 
%%                                                (nat
%%                                                 () -> 
%%                                                 (t() -> (t() -> _1)))))))
'rect2'(_H0@0, _H1@1, _H2@2, _HS@3, _dummy@4, _a@5, _b@6) ->
  case _a@5 of
    {'F1', _m@7} ->
      'caseS\''(_m@7, _b@6, _H0@0(_m@7), fun(_eta@8) ->
                                           _H1@1(_m@7, _eta@8)
                                         end);
    {'FS', _m@9, _@10} ->
      'caseS\''(_m@9, _b@6, _H2@2(_m@9, _@10),
                fun(_@11) ->
                  _HS@3(_m@9, _@10, _@11,
                        'rect2'(_H0@0, _H1@1, _H2@2, _HS@3, _m@9, _@10, _@11))
                end)
  end.

%% (nat() -> (t() -> sig(nat())))
'to_nat'(_dummy@0, _n@1) ->
  case _n@1 of
    {'F1', _dummy@2} ->
      0;
    {'FS', _n0@3, _p@4} ->
      'erlang':'+'('to_nat'(_n0@3, _p@4), 1)
  end.

%% (nat() -> (nat() -> sumor(t())))
'of_nat'(_p@0, _n@1) ->
  case _n@1 of
    0 ->
      'inright';
    _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
      _@2 = _S@6 - 1,
      case _p@0 of
        0 ->
          {'inleft', {'F1', _@2}};
        _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
          _@3 = _S@5 - 1,
          case 'of_nat'(_@3, _@2) of
            {'inleft', _f@4} ->
              {'inleft', {'FS', _@2, _f@4}};
            'inright' ->
              'inright'
          end
      end
  end.

%% (nat() -> (nat() -> t()))
'of_nat_lt'(_p@0, _n@1) ->
  case _n@1 of
    0 ->
      'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _@2 = _S@5 - 1,
      case _p@0 of
        0 ->
          {'F1', _@2};
        _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
          _@3 = _S@4 - 1,
          {'FS', _@2, 'of_nat_lt'(_@3, _@2)}
      end
  end.

%% (nat() -> (nat() -> (nat() -> ((t() -> t()) -> (t() -> t())))))
'weak'(_m@0, _n@1, _p@2, _f@3, _eta@4) ->
  case _p@2 of
    0 ->
      _f@3(_eta@4);
    _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
      _@5 = _S@10 - 1,
      (fun(_x@6) ->
         case _x@6 of
           {'F1', _dummy@7} ->
             {'F1', 'erlang':'+'(_@5, _n@1)};
           {'FS', _dummy@8, _y@9} ->
             {'FS',
              'erlang':'+'(_@5, _n@1),
              'weak'(_m@0, _n@1, _@5, _f@3, _y@9)}
         end
       end)(_eta@4)
  end.

%% (nat() -> (nat() -> (t() -> t())))
'L'(_dummy@0, _n@1, _p@2) ->
  case _p@2 of
    {'F1', _n0@3} ->
      {'F1',
       (fun _fix@4(_n@5, _m@6) ->
          case _n@5 of
            0 ->
              _m@6;
            _S@8 when erlang:is_integer(_S@8), _S@8 > 0 ->
              _p@7 = _S@8 - 1,
              'erlang':'+'(_fix@4(_p@7, _m@6), 1)
          end
        end)(_n0@3, _n@1)};
    {'FS', _n0@9, _@10} ->
      {'FS', 'erlang':'+'(_n0@9, _n@1), 'L'(_n0@9, _n@1, _@10)}
  end.

%% (nat() -> (nat() -> (t() -> t())))
'L_R'(_m@0, _n@1, _p@2) ->
  case _n@1 of
    0 ->
      _p@2;
    _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
      _n0@3 = _S@10 - 1,
      (fun _fix@4(_dummy@5, _p@6) ->
         case _p@6 of
           {'F1', _@7} ->
             {'F1', 'erlang':'+'(_@7, 1)};
           {'FS', _n0@8, _@9} ->
             {'FS', 'erlang':'+'(_n0@8, 1), _fix@4(_n0@8, _@9)}
         end
       end)('erlang':'+'(_n0@3, _m@0), 'L_R'(_m@0, _n0@3, _p@2))
  end.

%% (nat() -> (nat() -> (t() -> t())))
'R'(_m@0, _n@1, _p@2) ->
  case _n@1 of
    0 ->
      _p@2;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _@3 = _S@4 - 1,
      {'FS', 'erlang':'+'(_@3, _m@0), 'R'(_m@0, _@3, _p@2)}
  end.

%% (nat() -> (nat() -> (t() -> ((t() -> _1) -> ((t() -> _1) -> _1)))))
'case_L_R\''(_n@0, _m@1, _p@2, _x@3, _x@4) ->
  case _n@0 of
    0 ->
      _x@4(_p@2);
    _S@13 when erlang:is_integer(_S@13), _S@13 > 0 ->
      _@5 = _S@13 - 1,
      'caseS\''((fun _fix@6(_n@7, _m@8) ->
                   case _n@7 of
                     0 ->
                       _m@8;
                     _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
                       _p@9 = _S@10 - 1,
                       'erlang':'+'(_fix@6(_p@9, _m@8), 1)
                   end
                 end)(_@5, _m@1),
                _p@2, _x@3({'F1', _@5}),
                fun(_@11) ->
                  'case_L_R\''(_@5, _m@1, _@11,
                               fun(_q@12) ->
                                 _x@3({'FS', _@5, _q@12})
                               end, _x@4)
                end)
  end.

%% (nat() -> (nat() -> (t() -> ((nat() -> (nat() -> (t() -> _1))) -> 
%%                              ((nat() -> (nat() -> (t() -> _1))) -> _1)))))
'case_L_R'(_n@0, _m@1, _p@2, _HL@3, _HR@4) ->
  'case_L_R\''(_n@0, _m@1, _p@2, fun(_eta@5) ->
                                   _HL@3(_n@0, _m@1, _eta@5)
                                 end,
               fun(_eta@6) ->
                 _HR@4(_n@0, _m@1, _eta@6)
               end).

%% (nat() -> (nat() -> (t() -> (t() -> t()))))
'depair'(_dummy@0, _n@1, _o@2, _p@3) ->
  case _o@2 of
    {'F1', _@4} ->
      'L'(_n@1, 'erlang':'*'(_@4, _n@1), _p@3);
    {'FS', _n0@5, _@6} ->
      'R'('erlang':'*'(_n0@5, _n@1), _n@1, 'depair'(_n0@5, _n@1, _@6, _p@3))
  end.

%% (nat() -> (nat() -> (t() -> (t() -> bool()))))
'eqb'(_dummy@0, _dummy@1, _p@2, _q@3) ->
  case _p@2 of
    {'F1', _@4} ->
      case _q@3 of
        {'F1', _@5} ->
          'Stdlib.Arith.PeanoNat.Nat':'eqb'(_@4, _@5);
        {'FS', _dummy@6, _dummy@7} ->
          'false'
      end;
    {'FS', _n0@8, _@9} ->
      case _q@3 of
        {'F1', _dummy@10} ->
          'false';
        {'FS', _n1@11, _@12} ->
          'eqb'(_n0@8, _n1@11, _@9, _@12)
      end
  end.

%% (nat() -> (t() -> (t() -> sumbool())))
'eq_dec'(_n@0, _x@1, _y@2) ->
  case 'eqb'(_n@0, _n@0, _x@1, _y@2) of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (nat() -> (t() -> (nat() -> t())))
'cast'(_dummy@0, _v@1, _n@2) ->
  case _v@1 of
    {'F1', _dummy@3} ->
      case _n@2 of
        0 ->
          'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
        _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
          _@4 = _S@5 - 1,
          {'F1', _@4}
      end;
    {'FS', _n@6, _f@7} ->
      case _n@2 of
        0 ->
          'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
        _S@9 when erlang:is_integer(_S@9), _S@9 > 0 ->
          _@8 = _S@9 - 1,
          {'FS', _@8, 'cast'(_n@6, _f@7, _@8)}
      end
  end.

