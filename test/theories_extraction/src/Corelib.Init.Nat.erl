-module('Corelib.Init.Nat').
-compile([no_auto_import, nowarn_unused_function]).
-export(['ldiff'/2,
         'bitwise'/4,
         'testbit'/2,
         'iter'/3,
         'log2'/1,
         'log2_iter'/4,
         'sqrt'/1,
         'sqrt_iter'/4,
         'square'/1,
         'gcd'/2,
         'divmod'/4,
         'to_num_int'/1,
         'to_hex_int'/1,
         'to_int'/1,
         'of_num_int'/1,
         'of_hex_int'/1,
         'of_int'/1,
         'to_num_hex_uint'/1,
         'to_num_uint'/1,
         'to_hex_uint'/1,
         'to_little_hex_uint'/2,
         'to_uint'/1,
         'to_little_uint'/2,
         'of_num_uint'/1,
         'of_hex_uint'/1,
         'of_hex_uint_acc'/2,
         'of_uint'/1,
         'of_uint_acc'/2,
         'tail_addmul'/3,
         'pow'/2,
         'odd'/1,
         'even'/1,
         'double'/1,
         'pred'/1,
         'succ'/1,
         'two'/0,
         'one'/0,
         'zero'/0
         ]).

%% nat()
'zero'() ->
  0.

%% nat()
'one'() ->
  1.

%% nat()
'two'() ->
  2.

%% (nat() -> nat())
'succ'(_x@0) ->
  'erlang':'+'(_x@0, 1).

%% (nat() -> nat())
'pred'(_n@0) ->
  case _n@0 of
    0 ->
      _n@0;
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _u@1 = _S@2 - 1,
      _u@1
  end.

%% (nat() -> nat())
'double'(_n@0) ->
  'erlang':'+'(_n@0, _n@0).

%% (nat() -> bool())
'even'(_n@0) ->
  case _n@0 of
    0 ->
      'true';
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@1 = _S@4 - 1,
      case _n0@1 of
        0 ->
          'false';
        _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
          _@2 = _S@3 - 1,
          'even'(_@2)
      end
  end.

%% (nat() -> bool())
'odd'(_n@0) ->
  'erlang':'not'('even'(_n@0)).

%% (nat() -> (nat() -> nat()))
'pow'(_n@0, _m@1) ->
  case _m@1 of
    0 ->
      1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _m@2 = _S@3 - 1,
      'erlang':'*'(_n@0, 'pow'(_n@0, _m@2))
  end.

%% (nat() -> (nat() -> (nat() -> nat())))
'tail_addmul'(_r@0, _n@1, _m@2) ->
  case _n@1 of
    0 ->
      _r@0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n@3 = _S@4 - 1,
      'tail_addmul'('erlang':'+'(_m@2, _r@0), _n@3, _m@2)
  end.

%% (uint() -> (nat() -> nat()))
'of_uint_acc'(_d@0, _acc@1) ->
  case _d@0 of
    'Nil' ->
      _acc@1;
    {'D0', _d@2} ->
      'of_uint_acc'(_d@2, 'erlang':'*'(10, _acc@1));
    {'D1', _d@3} ->
      'of_uint_acc'(_d@3, 'erlang':'+'('erlang':'*'(10, _acc@1), 1));
    {'D2', _d@4} ->
      'of_uint_acc'(_d@4, 'erlang':'+'('erlang':'*'(10, _acc@1), 2));
    {'D3', _d@5} ->
      'of_uint_acc'(_d@5, 'erlang':'+'('erlang':'*'(10, _acc@1), 3));
    {'D4', _d@6} ->
      'of_uint_acc'(_d@6, 'erlang':'+'('erlang':'*'(10, _acc@1), 4));
    {'D5', _d@7} ->
      'of_uint_acc'(_d@7, 'erlang':'+'('erlang':'*'(10, _acc@1), 5));
    {'D6', _d@8} ->
      'of_uint_acc'(_d@8, 'erlang':'+'('erlang':'*'(10, _acc@1), 6));
    {'D7', _d@9} ->
      'of_uint_acc'(_d@9, 'erlang':'+'('erlang':'*'(10, _acc@1), 7));
    {'D8', _d@10} ->
      'of_uint_acc'(_d@10, 'erlang':'+'('erlang':'*'(10, _acc@1), 8));
    {'D9', _d@11} ->
      'of_uint_acc'(_d@11, 'erlang':'+'('erlang':'*'(10, _acc@1), 9))
  end.

%% (uint() -> nat())
'of_uint'(_d@0) ->
  'of_uint_acc'(_d@0, 0).

%% (uint() -> (nat() -> nat()))
'of_hex_uint_acc'(_d@0, _acc@1) ->
  case _d@0 of
    'Nil' ->
      _acc@1;
    {'D0', _d@2} ->
      'of_hex_uint_acc'(_d@2, 'erlang':'*'(16, _acc@1));
    {'D1', _d@3} ->
      'of_hex_uint_acc'(_d@3, 'erlang':'+'('erlang':'*'(16, _acc@1), 1));
    {'D2', _d@4} ->
      'of_hex_uint_acc'(_d@4, 'erlang':'+'('erlang':'*'(16, _acc@1), 2));
    {'D3', _d@5} ->
      'of_hex_uint_acc'(_d@5, 'erlang':'+'('erlang':'*'(16, _acc@1), 3));
    {'D4', _d@6} ->
      'of_hex_uint_acc'(_d@6, 'erlang':'+'('erlang':'*'(16, _acc@1), 4));
    {'D5', _d@7} ->
      'of_hex_uint_acc'(_d@7, 'erlang':'+'('erlang':'*'(16, _acc@1), 5));
    {'D6', _d@8} ->
      'of_hex_uint_acc'(_d@8, 'erlang':'+'('erlang':'*'(16, _acc@1), 6));
    {'D7', _d@9} ->
      'of_hex_uint_acc'(_d@9, 'erlang':'+'('erlang':'*'(16, _acc@1), 7));
    {'D8', _d@10} ->
      'of_hex_uint_acc'(_d@10, 'erlang':'+'('erlang':'*'(16, _acc@1), 8));
    {'D9', _d@11} ->
      'of_hex_uint_acc'(_d@11, 'erlang':'+'('erlang':'*'(16, _acc@1), 9));
    {'Da', _d@12} ->
      'of_hex_uint_acc'(_d@12, 'erlang':'+'('erlang':'*'(16, _acc@1), 10));
    {'Db', _d@13} ->
      'of_hex_uint_acc'(_d@13, 'erlang':'+'('erlang':'*'(16, _acc@1), 11));
    {'Dc', _d@14} ->
      'of_hex_uint_acc'(_d@14, 'erlang':'+'('erlang':'*'(16, _acc@1), 12));
    {'Dd', _d@15} ->
      'of_hex_uint_acc'(_d@15, 'erlang':'+'('erlang':'*'(16, _acc@1), 13));
    {'De', _d@16} ->
      'of_hex_uint_acc'(_d@16, 'erlang':'+'('erlang':'*'(16, _acc@1), 14));
    {'Df', _d@17} ->
      'of_hex_uint_acc'(_d@17, 'erlang':'+'('erlang':'*'(16, _acc@1), 15))
  end.

%% (uint() -> nat())
'of_hex_uint'(_d@0) ->
  'of_hex_uint_acc'(_d@0, 0).

%% (uint() -> nat())
'of_num_uint'(_d@0) ->
  case _d@0 of
    {'UIntDecimal', _d@1} ->
      'of_uint'(_d@1);
    {'UIntHexadecimal', _d@2} ->
      'of_hex_uint'(_d@2)
  end.

%% (nat() -> (uint() -> uint()))
'to_little_uint'(_n@0, _acc@1) ->
  case _n@0 of
    0 ->
      _acc@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n@2 = _S@3 - 1,
      'to_little_uint'(_n@2, 'Corelib.Init.Decimal.Little':'succ'(_acc@1))
  end.

%% (nat() -> uint())
'to_uint'(_n@0) ->
  'Corelib.Init.Decimal':'rev'('to_little_uint'(_n@0, {'D0', 'Nil'})).

%% (nat() -> (uint() -> uint()))
'to_little_hex_uint'(_n@0, _acc@1) ->
  case _n@0 of
    0 ->
      _acc@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n@2 = _S@3 - 1,
      'to_little_hex_uint'(_n@2,
                           'Corelib.Init.Hexadecimal.Little':'succ'(_acc@1))
  end.

%% (nat() -> uint())
'to_hex_uint'(_n@0) ->
  'Corelib.Init.Hexadecimal':'rev'('to_little_hex_uint'(_n@0, {'D0', 'Nil'})).

%% (nat() -> uint())
'to_num_uint'(_n@0) ->
  {'UIntDecimal', 'to_uint'(_n@0)}.

%% (nat() -> uint())
'to_num_hex_uint'(_n@0) ->
  {'UIntHexadecimal', 'to_hex_uint'(_n@0)}.

%% (signed_int() -> option(nat()))
'of_int'(_d@0) ->
  case 'Corelib.Init.Decimal':'norm'(_d@0) of
    {'Pos', _u@1} ->
      {'value', 'of_uint'(_u@1)};
    {'Neg', _dummy@2} ->
      'undefined'
  end.

%% (signed_int() -> option(nat()))
'of_hex_int'(_d@0) ->
  case 'Corelib.Init.Hexadecimal':'norm'(_d@0) of
    {'Pos', _u@1} ->
      {'value', 'of_hex_uint'(_u@1)};
    {'Neg', _dummy@2} ->
      'undefined'
  end.

%% (signed_int() -> option(nat()))
'of_num_int'(_d@0) ->
  case _d@0 of
    {'IntDecimal', _d@1} ->
      'of_int'(_d@1);
    {'IntHexadecimal', _d@2} ->
      'of_hex_int'(_d@2)
  end.

%% (nat() -> signed_int())
'to_int'(_n@0) ->
  {'Pos', 'to_uint'(_n@0)}.

%% (nat() -> signed_int())
'to_hex_int'(_n@0) ->
  {'Pos', 'to_hex_uint'(_n@0)}.

%% (nat() -> signed_int())
'to_num_int'(_n@0) ->
  {'IntDecimal', 'to_int'(_n@0)}.

%% (nat() -> (nat() -> (nat() -> (nat() -> prod(nat(), nat())))))
'divmod'(_x@0, _y@1, _q@2, _u@3) ->
  case _x@0 of
    0 ->
      {_q@2, _u@3};
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _@4 = _S@7 - 1,
      case _u@3 of
        0 ->
          'divmod'(_@4, _y@1, 'erlang':'+'(_q@2, 1), _y@1);
        _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
          _@5 = _S@6 - 1,
          'divmod'(_@4, _y@1, _q@2, _@5)
      end
  end.

%% (nat() -> (nat() -> nat()))
'gcd'(_a@0, _b@1) ->
  case _a@0 of
    0 ->
      _b@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _@2 = _S@3 - 1,
      'gcd'('rocq_shim':'nat_mod'(_b@1, 'erlang':'+'(_@2, 1)),
            'erlang':'+'(_@2, 1))
  end.

%% (nat() -> nat())
'square'(_n@0) ->
  'erlang':'*'(_n@0, _n@0).

%% (nat() -> (nat() -> (nat() -> (nat() -> nat()))))
'sqrt_iter'(_k@0, _p@1, _q@2, _r@3) ->
  case _k@0 of
    0 ->
      _p@1;
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _@4 = _S@7 - 1,
      case _r@3 of
        0 ->
          'sqrt_iter'(_@4, 'erlang':'+'(_p@1, 1), 'erlang':'+'(_q@2, 2),
                      'erlang':'+'(_q@2, 2));
        _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
          _@5 = _S@6 - 1,
          'sqrt_iter'(_@4, _p@1, _q@2, _@5)
      end
  end.

%% (nat() -> nat())
'sqrt'(_n@0) ->
  'sqrt_iter'(_n@0, 0, 0, 0).

%% (nat() -> (nat() -> (nat() -> (nat() -> nat()))))
'log2_iter'(_k@0, _p@1, _q@2, _r@3) ->
  case _k@0 of
    0 ->
      _p@1;
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _@4 = _S@7 - 1,
      case _r@3 of
        0 ->
          'log2_iter'(_@4, 'erlang':'+'(_p@1, 1), 'erlang':'+'(_q@2, 1), _q@2);
        _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
          _@5 = _S@6 - 1,
          'log2_iter'(_@4, _p@1, 'erlang':'+'(_q@2, 1), _@5)
      end
  end.

%% (nat() -> nat())
'log2'(_n@0) ->
  'log2_iter'('pred'(_n@0), 0, 1, 0).

%% (nat() -> ((_1 -> _1) -> (_1 -> _1)))
'iter'(_n@0, _f@1, _x@2) ->
  case _n@0 of
    0 ->
      _x@2;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@3 = _S@4 - 1,
      _f@1('iter'(_n0@3, _f@1, _x@2))
  end.

%% (nat() -> (nat() -> bool()))
'testbit'(_a@0, _n@1) ->
  case _n@1 of
    0 ->
      'odd'(_a@0);
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n@2 = _S@3 - 1,
      'testbit'('rocq_shim':'nat_div2'(_a@0), _n@2)
  end.

%% ((bool() -> (bool() -> bool())) -> (nat() -> (nat() -> (nat() -> nat()))))
'bitwise'(_op@0, _n@1, _a@2, _b@3) ->
  case _n@1 of
    0 ->
      0;
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _@4 = _S@5 - 1,
      'erlang':'+'(case _op@0('odd'(_a@2), 'odd'(_b@3)) of
                     'true' ->
                       1;
                     'false' ->
                       0
                   end,
                   'erlang':'*'(2,
                                'bitwise'(_op@0, _@4,
                                          'rocq_shim':'nat_div2'(_a@2),
                                          'rocq_shim':'nat_div2'(_b@3))))
  end.

%% (nat() -> (nat() -> nat()))
'ldiff'(_a@0, _b@1) ->
  'bitwise'(fun(_b@2, _@3) ->
              (_b@2) andalso ('erlang':'not'(_@3))
            end, _a@0, _a@0, _b@1).

