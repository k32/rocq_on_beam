-module('Corelib.Init.Decimal').
-compile([no_auto_import, nowarn_unused_function]).
-export(['del_tail_int'/2,
         'del_tail'/2,
         'del_head_int'/2,
         'del_head'/2,
         'nztail_int'/1,
         'nztail'/1,
         'app_int'/2,
         'app'/2,
         'rev'/1,
         'revapp'/2,
         'abs'/1,
         'opp'/1,
         'norm'/1,
         'unorm'/1,
         'nzhead'/1,
         'nb_digits'/1,
         'decimal_eq_dec'/2,
         'decimal_beq'/2,
         'signed_int_eq_dec'/2,
         'signed_int_beq'/2,
         'uint_eq_dec'/2,
         'uint_beq'/2,
         'uint_rec'/12,
         'uint_rect'/12
         ]).

%% (_1 -> ((uint() -> (_1 -> _1)) -> ((uint() -> (_1 -> _1)) -> 
%%                                    ((uint() -> (_1 -> _1)) -> 
%%                                     ((uint() -> (_1 -> _1)) -> 
%%                                      ((uint() -> (_1 -> _1)) -> 
%%                                       ((uint() -> (_1 -> _1)) -> 
%%                                        ((uint() -> (_1 -> _1)) -> 
%%                                         ((uint() -> (_1 -> _1)) -> 
%%                                          ((uint() -> (_1 -> _1)) -> 
%%                                           ((uint() -> (_1 -> _1)) -> 
%%                                            (uint() -> _1))))))))))))
'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6, _D6@7, 
            _D7@8, _D8@9, _D9@10, _u@11) ->
  case _u@11 of
    'Nil' ->
      _Nil@0;
    {'D0', _u0@12} ->
      _D0@1(_u0@12,
            'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@12));
    {'D1', _u0@13} ->
      _D1@2(_u0@13,
            'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@13));
    {'D2', _u0@14} ->
      _D2@3(_u0@14,
            'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@14));
    {'D3', _u0@15} ->
      _D3@4(_u0@15,
            'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@15));
    {'D4', _u0@16} ->
      _D4@5(_u0@16,
            'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@16));
    {'D5', _u0@17} ->
      _D5@6(_u0@17,
            'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@17));
    {'D6', _u0@18} ->
      _D6@7(_u0@18,
            'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@18));
    {'D7', _u0@19} ->
      _D7@8(_u0@19,
            'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@19));
    {'D8', _u0@20} ->
      _D8@9(_u0@20,
            'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@20));
    {'D9', _u0@21} ->
      _D9@10(_u0@21,
             'uint_rect'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                         _D6@7, _D7@8, _D8@9, _D9@10, _u0@21))
  end.

%% (_1 -> ((uint() -> (_1 -> _1)) -> ((uint() -> (_1 -> _1)) -> 
%%                                    ((uint() -> (_1 -> _1)) -> 
%%                                     ((uint() -> (_1 -> _1)) -> 
%%                                      ((uint() -> (_1 -> _1)) -> 
%%                                       ((uint() -> (_1 -> _1)) -> 
%%                                        ((uint() -> (_1 -> _1)) -> 
%%                                         ((uint() -> (_1 -> _1)) -> 
%%                                          ((uint() -> (_1 -> _1)) -> 
%%                                           ((uint() -> (_1 -> _1)) -> 
%%                                            (uint() -> _1))))))))))))
'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6, _D6@7, _D7@8,
           _D8@9, _D9@10, _u@11) ->
  case _u@11 of
    'Nil' ->
      _Nil@0;
    {'D0', _u0@12} ->
      _D0@1(_u0@12,
            'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                       _D6@7, _D7@8, _D8@9, _D9@10, _u0@12));
    {'D1', _u0@13} ->
      _D1@2(_u0@13,
            'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                       _D6@7, _D7@8, _D8@9, _D9@10, _u0@13));
    {'D2', _u0@14} ->
      _D2@3(_u0@14,
            'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                       _D6@7, _D7@8, _D8@9, _D9@10, _u0@14));
    {'D3', _u0@15} ->
      _D3@4(_u0@15,
            'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                       _D6@7, _D7@8, _D8@9, _D9@10, _u0@15));
    {'D4', _u0@16} ->
      _D4@5(_u0@16,
            'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                       _D6@7, _D7@8, _D8@9, _D9@10, _u0@16));
    {'D5', _u0@17} ->
      _D5@6(_u0@17,
            'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                       _D6@7, _D7@8, _D8@9, _D9@10, _u0@17));
    {'D6', _u0@18} ->
      _D6@7(_u0@18,
            'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                       _D6@7, _D7@8, _D8@9, _D9@10, _u0@18));
    {'D7', _u0@19} ->
      _D7@8(_u0@19,
            'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                       _D6@7, _D7@8, _D8@9, _D9@10, _u0@19));
    {'D8', _u0@20} ->
      _D8@9(_u0@20,
            'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                       _D6@7, _D7@8, _D8@9, _D9@10, _u0@20));
    {'D9', _u0@21} ->
      _D9@10(_u0@21,
             'uint_rec'(_Nil@0, _D0@1, _D1@2, _D2@3, _D3@4, _D4@5, _D5@6,
                        _D6@7, _D7@8, _D8@9, _D9@10, _u0@21))
  end.

%% (uint() -> (uint() -> bool()))
'uint_beq'(_X@0, _Y@1) ->
  case _X@0 of
    'Nil' ->
      case _Y@1 of
        'Nil' ->
          'true';
        _ ->
          'false'
      end;
    {'D0', _x@2} ->
      case _Y@1 of
        {'D0', _x@3} ->
          'uint_beq'(_x@2, _x@3);
        _ ->
          'false'
      end;
    {'D1', _x@4} ->
      case _Y@1 of
        {'D1', _x@5} ->
          'uint_beq'(_x@4, _x@5);
        _ ->
          'false'
      end;
    {'D2', _x@6} ->
      case _Y@1 of
        {'D2', _x@7} ->
          'uint_beq'(_x@6, _x@7);
        _ ->
          'false'
      end;
    {'D3', _x@8} ->
      case _Y@1 of
        {'D3', _x@9} ->
          'uint_beq'(_x@8, _x@9);
        _ ->
          'false'
      end;
    {'D4', _x@10} ->
      case _Y@1 of
        {'D4', _x@11} ->
          'uint_beq'(_x@10, _x@11);
        _ ->
          'false'
      end;
    {'D5', _x@12} ->
      case _Y@1 of
        {'D5', _x@13} ->
          'uint_beq'(_x@12, _x@13);
        _ ->
          'false'
      end;
    {'D6', _x@14} ->
      case _Y@1 of
        {'D6', _x@15} ->
          'uint_beq'(_x@14, _x@15);
        _ ->
          'false'
      end;
    {'D7', _x@16} ->
      case _Y@1 of
        {'D7', _x@17} ->
          'uint_beq'(_x@16, _x@17);
        _ ->
          'false'
      end;
    {'D8', _x@18} ->
      case _Y@1 of
        {'D8', _x@19} ->
          'uint_beq'(_x@18, _x@19);
        _ ->
          'false'
      end;
    {'D9', _x@20} ->
      case _Y@1 of
        {'D9', _x@21} ->
          'uint_beq'(_x@20, _x@21);
        _ ->
          'false'
      end
  end.

%% (uint() -> (uint() -> sumbool()))
'uint_eq_dec'(_x@0, _y@1) ->
  _b@2 = 'uint_beq'(_x@0, _y@1),
  case _b@2 of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (signed_int() -> (signed_int() -> bool()))
'signed_int_beq'(_X@0, _Y@1) ->
  case _X@0 of
    {'Pos', _d@2} ->
      case _Y@1 of
        {'Pos', _d@3} ->
          'uint_beq'(_d@2, _d@3);
        {'Neg', _dummy@4} ->
          'false'
      end;
    {'Neg', _d@5} ->
      case _Y@1 of
        {'Pos', _dummy@6} ->
          'false';
        {'Neg', _d@7} ->
          'uint_beq'(_d@5, _d@7)
      end
  end.

%% (signed_int() -> (signed_int() -> sumbool()))
'signed_int_eq_dec'(_x@0, _y@1) ->
  _b@2 = 'signed_int_beq'(_x@0, _y@1),
  case _b@2 of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (decimal() -> (decimal() -> bool()))
'decimal_beq'(_X@0, _Y@1) ->
  case _X@0 of
    {'Decimal', _i@2, _f@3} ->
      case _Y@1 of
        {'Decimal', _i@4, _f@5} ->
          ('signed_int_beq'(_i@2, _i@4)) andalso ('uint_beq'(_f@3, _f@5));
        {'DecimalExp', _dummy@6, _dummy@7, _dummy@8} ->
          'false'
      end;
    {'DecimalExp', _i@9, _f@10, _e@11} ->
      case _Y@1 of
        {'Decimal', _dummy@12, _dummy@13} ->
          'false';
        {'DecimalExp', _i@14, _f@15, _e@16} ->
          ('signed_int_beq'(_i@9, _i@14))
            andalso
            (('uint_beq'(_f@10, _f@15))
               andalso
               ('signed_int_beq'(_e@11, _e@16)))
      end
  end.

%% (decimal() -> (decimal() -> sumbool()))
'decimal_eq_dec'(_x@0, _y@1) ->
  _b@2 = 'decimal_beq'(_x@0, _y@1),
  case _b@2 of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (uint() -> nat())
'nb_digits'(_d@0) ->
  case _d@0 of
    'Nil' ->
      0;
    {'D0', _d@1} ->
      'erlang':'+'('nb_digits'(_d@1), 1);
    {'D1', _d@2} ->
      'erlang':'+'('nb_digits'(_d@2), 1);
    {'D2', _d@3} ->
      'erlang':'+'('nb_digits'(_d@3), 1);
    {'D3', _d@4} ->
      'erlang':'+'('nb_digits'(_d@4), 1);
    {'D4', _d@5} ->
      'erlang':'+'('nb_digits'(_d@5), 1);
    {'D5', _d@6} ->
      'erlang':'+'('nb_digits'(_d@6), 1);
    {'D6', _d@7} ->
      'erlang':'+'('nb_digits'(_d@7), 1);
    {'D7', _d@8} ->
      'erlang':'+'('nb_digits'(_d@8), 1);
    {'D8', _d@9} ->
      'erlang':'+'('nb_digits'(_d@9), 1);
    {'D9', _d@10} ->
      'erlang':'+'('nb_digits'(_d@10), 1)
  end.

%% (uint() -> uint())
'nzhead'(_d@0) ->
  case _d@0 of
    {'D0', _d@1} ->
      'nzhead'(_d@1);
    _ ->
      _d@0
  end.

%% (uint() -> uint())
'unorm'(_d@0) ->
  case 'nzhead'(_d@0) of
    'Nil' ->
      {'D0', 'Nil'};
    _x@1 ->
      _x@1
  end.

%% (signed_int() -> signed_int())
'norm'(_d@0) ->
  case _d@0 of
    {'Pos', _d@1} ->
      {'Pos', 'unorm'(_d@1)};
    {'Neg', _d@2} ->
      case 'nzhead'(_d@2) of
        'Nil' ->
          {'Pos', {'D0', 'Nil'}};
        _x@3 ->
          {'Neg', _x@3}
      end
  end.

%% (signed_int() -> signed_int())
'opp'(_d@0) ->
  case _d@0 of
    {'Pos', _d@1} ->
      {'Neg', _d@1};
    {'Neg', _d@2} ->
      {'Pos', _d@2}
  end.

%% (signed_int() -> uint())
'abs'(_d@0) ->
  case _d@0 of
    {'Pos', _d@1} ->
      _d@1;
    {'Neg', _d@2} ->
      _d@2
  end.

%% (uint() -> (uint() -> uint()))
'revapp'(_d@0, _@1) ->
  case _d@0 of
    'Nil' ->
      _@1;
    {'D0', _d@2} ->
      'revapp'(_d@2, {'D0', _@1});
    {'D1', _d@3} ->
      'revapp'(_d@3, {'D1', _@1});
    {'D2', _d@4} ->
      'revapp'(_d@4, {'D2', _@1});
    {'D3', _d@5} ->
      'revapp'(_d@5, {'D3', _@1});
    {'D4', _d@6} ->
      'revapp'(_d@6, {'D4', _@1});
    {'D5', _d@7} ->
      'revapp'(_d@7, {'D5', _@1});
    {'D6', _d@8} ->
      'revapp'(_d@8, {'D6', _@1});
    {'D7', _d@9} ->
      'revapp'(_d@9, {'D7', _@1});
    {'D8', _d@10} ->
      'revapp'(_d@10, {'D8', _@1});
    {'D9', _d@11} ->
      'revapp'(_d@11, {'D9', _@1})
  end.

%% (uint() -> uint())
'rev'(_d@0) ->
  'revapp'(_d@0, 'Nil').

%% (uint() -> (uint() -> uint()))
'app'(_d@0, _@1) ->
  'revapp'('rev'(_d@0), _@1).

%% (signed_int() -> (uint() -> signed_int()))
'app_int'(_d1@0, _d2@1) ->
  case _d1@0 of
    {'Pos', _d1@2} ->
      {'Pos', 'app'(_d1@2, _d2@1)};
    {'Neg', _d1@3} ->
      {'Neg', 'app'(_d1@3, _d2@1)}
  end.

%% (uint() -> prod(uint(), nat()))
'nztail'(_d@0) ->
  _aux@1 = fun _fix@2(_d_rev@3) ->
             case _d_rev@3 of
               {'D0', _d_rev@4} ->
                 {_r@5, _n@6} = _fix@2(_d_rev@4),
                 {_r@5, 'erlang':'+'(_n@6, 1)};
               _ ->
                 {_d_rev@3, 0}
             end
           end,
  {_r@7, _n@8} = _aux@1('rev'(_d@0)),
  {'rev'(_r@7), _n@8}.

%% (signed_int() -> prod(signed_int(), nat()))
'nztail_int'(_d@0) ->
  case _d@0 of
    {'Pos', _d@1} ->
      {_r@2, _n@3} = 'nztail'(_d@1),
      {{'Pos', _r@2}, _n@3};
    {'Neg', _d@4} ->
      {_r@5, _n@6} = 'nztail'(_d@4),
      {{'Neg', _r@5}, _n@6}
  end.

%% (nat() -> (uint() -> uint()))
'del_head'(_n@0, _d@1) ->
  case _n@0 of
    0 ->
      _d@1;
    _S@13 when erlang:is_integer(_S@13), _S@13 > 0 ->
      _n@2 = _S@13 - 1,
      case _d@1 of
        'Nil' ->
          {'D0', 'Nil'};
        {'D0', _d@3} ->
          'del_head'(_n@2, _d@3);
        {'D1', _d@4} ->
          'del_head'(_n@2, _d@4);
        {'D2', _d@5} ->
          'del_head'(_n@2, _d@5);
        {'D3', _d@6} ->
          'del_head'(_n@2, _d@6);
        {'D4', _d@7} ->
          'del_head'(_n@2, _d@7);
        {'D5', _d@8} ->
          'del_head'(_n@2, _d@8);
        {'D6', _d@9} ->
          'del_head'(_n@2, _d@9);
        {'D7', _d@10} ->
          'del_head'(_n@2, _d@10);
        {'D8', _d@11} ->
          'del_head'(_n@2, _d@11);
        {'D9', _d@12} ->
          'del_head'(_n@2, _d@12)
      end
  end.

%% (nat() -> (signed_int() -> uint()))
'del_head_int'(_n@0, _d@1) ->
  case _d@1 of
    {'Pos', _d@2} ->
      'del_head'(_n@0, _d@2);
    {'Neg', _d@3} ->
      'del_head'(_n@0, _d@3)
  end.

%% (nat() -> (uint() -> uint()))
'del_tail'(_n@0, _d@1) ->
  'rev'('del_head'(_n@0, 'rev'(_d@1))).

%% (nat() -> (signed_int() -> signed_int()))
'del_tail_int'(_n@0, _d@1) ->
  case _d@1 of
    {'Pos', _d@2} ->
      {'Pos', 'del_tail'(_n@0, _d@2)};
    {'Neg', _d@3} ->
      {'Neg', 'del_tail'(_n@0, _d@3)}
  end.

