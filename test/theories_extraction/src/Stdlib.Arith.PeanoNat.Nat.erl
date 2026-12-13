-module('Stdlib.Arith.PeanoNat.Nat').
-compile([no_auto_import, nowarn_unused_function]).
-export(['EvenT_OddT_rect'/5,
         'OddT_EvenT_rect'/5,
         'EvenT_OddT_dec'/1,
         'Odd_OddT'/1,
         'Even_EvenT'/1,
         'odd_OddT'/1,
         'even_EvenT'/1,
         'OddT_S_EvenT'/2,
         'EvenT_S_OddT'/2,
         'OddT_2'/2,
         'OddT_1'/0,
         'EvenT_2'/2,
         'EvenT_0'/0,
         'Even_Odd_dec'/1,
         'lnot'/2,
         'ones'/1,
         'clearbit'/2,
         'setbit'/2,
         'b2n'/1,
         'eqb_spec'/2,
         'lcm'/2,
         'log2_up'/1,
         'sqrt_up'/1,
         'iter_rect'/5,
         'min_dec'/2,
         'min_case'/4,
         'min_case_strong'/4,
         'max_dec'/2,
         'max_case'/4,
         'max_case_strong'/4,
         'measure_induction'/3,
         'measure_left_induction'/4,
         'measure_right_induction'/4,
         'ltb_spec0'/2,
         'leb_spec0'/2,
         'eq_dec'/2,
         'Decidable_le_nat'/2,
         'Decidable_eq_nat'/2,
         'recursion'/3,
         'lxor'/2,
         'ldiff'/2,
         'lor'/2,
         'land'/2,
         'bitwise'/4,
         'shiftr'/2,
         'shiftl'/2,
         'testbit'/2,
         'div2'/1,
         'iter'/3,
         'log2'/1,
         'log2_iter'/4,
         'sqrt'/1,
         'sqrt_iter'/4,
         'square'/1,
         'gcd'/2,
         'modulo'/2,
         'div'/2,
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
         'tail_mul'/2,
         'tail_addmul'/3,
         'tail_add'/2,
         'pow'/2,
         'odd'/1,
         'even'/1,
         'min'/2,
         'max'/2,
         'compare'/2,
         'ltb'/2,
         'leb'/2,
         'eqb'/2,
         'sub'/2,
         'mul'/2,
         'double'/1,
         'add'/2,
         'pred'/1,
         'succ'/1,
         'two'/0,
         'one'/0,
         'zero'/0
         ]).

'zero'() ->
  0.

'one'() ->
  1.

'two'() ->
  2.

'succ'(_x@0) ->
  'erlang':'+'(_x@0, 1).

'pred'(_n@0) ->
  case _n@0 of
    0 ->
      _n@0;
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _u@1 = _S@2 - 1,
      _u@1
  end.

'add'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      _m@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _p@2 = _S@3 - 1,
      'erlang':'+'('add'(_p@2, _m@1), 1)
  end.

'double'(_n@0) ->
  'add'(_n@0, _n@0).

'mul'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      0;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _p@2 = _S@3 - 1,
      'add'(_m@1, 'mul'(_p@2, _m@1))
  end.

'sub'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      _n@0;
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _k@2 = _S@5 - 1,
      case _m@1 of
        0 ->
          _n@0;
        _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
          _l@3 = _S@4 - 1,
          'sub'(_k@2, _l@3)
      end
  end.

'eqb'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      case _m@1 of
        0 ->
          'true';
        _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
          'false'
      end;
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _@4 = _S@7 - 1,
      case _m@1 of
        0 ->
          'false';
        _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
          _@5 = _S@6 - 1,
          'eqb'(_@4, _@5)
      end
  end.

'leb'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      'true';
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _@2 = _S@5 - 1,
      case _m@1 of
        0 ->
          'false';
        _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
          _@3 = _S@4 - 1,
          'leb'(_@2, _@3)
      end
  end.

'ltb'(_n@0, _m@1) ->
  'leb'('erlang':'+'(_n@0, 1), _m@1).

'compare'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      case _m@1 of
        0 ->
          'Eq';
        _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
          'Lt'
      end;
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _@4 = _S@7 - 1,
      case _m@1 of
        0 ->
          'Gt';
        _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
          _@5 = _S@6 - 1,
          'compare'(_@4, _@5)
      end
  end.

'max'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      _m@1;
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _@2 = _S@5 - 1,
      case _m@1 of
        0 ->
          _n@0;
        _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
          _@3 = _S@4 - 1,
          'erlang':'+'('max'(_@2, _@3), 1)
      end
  end.

'min'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      0;
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _@2 = _S@5 - 1,
      case _m@1 of
        0 ->
          0;
        _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
          _@3 = _S@4 - 1,
          'erlang':'+'('min'(_@2, _@3), 1)
      end
  end.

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

'odd'(_n@0) ->
  'erlang':'not'('even'(_n@0)).

'pow'(_n@0, _m@1) ->
  case _m@1 of
    0 ->
      1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _m@2 = _S@3 - 1,
      'mul'(_n@0, 'pow'(_n@0, _m@2))
  end.

'tail_add'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      _m@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n@2 = _S@3 - 1,
      'tail_add'(_n@2, 'erlang':'+'(_m@1, 1))
  end.

'tail_addmul'(_r@0, _n@1, _m@2) ->
  case _n@1 of
    0 ->
      _r@0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n@3 = _S@4 - 1,
      'tail_addmul'('tail_add'(_m@2, _r@0), _n@3, _m@2)
  end.

'tail_mul'(_n@0, _m@1) ->
  'tail_addmul'(0, _n@0, _m@1).

'of_uint_acc'(_d@0, _acc@1) ->
  case _d@0 of
    'Nil' ->
      _acc@1;
    {'D0', _d@2} ->
      'of_uint_acc'(_d@2, 'tail_mul'(10, _acc@1));
    {'D1', _d@3} ->
      'of_uint_acc'(_d@3, 'erlang':'+'('tail_mul'(10, _acc@1), 1));
    {'D2', _d@4} ->
      'of_uint_acc'(_d@4, 'erlang':'+'('tail_mul'(10, _acc@1), 2));
    {'D3', _d@5} ->
      'of_uint_acc'(_d@5, 'erlang':'+'('tail_mul'(10, _acc@1), 3));
    {'D4', _d@6} ->
      'of_uint_acc'(_d@6, 'erlang':'+'('tail_mul'(10, _acc@1), 4));
    {'D5', _d@7} ->
      'of_uint_acc'(_d@7, 'erlang':'+'('tail_mul'(10, _acc@1), 5));
    {'D6', _d@8} ->
      'of_uint_acc'(_d@8, 'erlang':'+'('tail_mul'(10, _acc@1), 6));
    {'D7', _d@9} ->
      'of_uint_acc'(_d@9, 'erlang':'+'('tail_mul'(10, _acc@1), 7));
    {'D8', _d@10} ->
      'of_uint_acc'(_d@10, 'erlang':'+'('tail_mul'(10, _acc@1), 8));
    {'D9', _d@11} ->
      'of_uint_acc'(_d@11, 'erlang':'+'('tail_mul'(10, _acc@1), 9))
  end.

'of_uint'(_d@0) ->
  'of_uint_acc'(_d@0, 0).

'of_hex_uint_acc'(_d@0, _acc@1) ->
  case _d@0 of
    'Nil' ->
      _acc@1;
    {'D0', _d@2} ->
      'of_hex_uint_acc'(_d@2, 'tail_mul'(16, _acc@1));
    {'D1', _d@3} ->
      'of_hex_uint_acc'(_d@3, 'erlang':'+'('tail_mul'(16, _acc@1), 1));
    {'D2', _d@4} ->
      'of_hex_uint_acc'(_d@4, 'erlang':'+'('tail_mul'(16, _acc@1), 2));
    {'D3', _d@5} ->
      'of_hex_uint_acc'(_d@5, 'erlang':'+'('tail_mul'(16, _acc@1), 3));
    {'D4', _d@6} ->
      'of_hex_uint_acc'(_d@6, 'erlang':'+'('tail_mul'(16, _acc@1), 4));
    {'D5', _d@7} ->
      'of_hex_uint_acc'(_d@7, 'erlang':'+'('tail_mul'(16, _acc@1), 5));
    {'D6', _d@8} ->
      'of_hex_uint_acc'(_d@8, 'erlang':'+'('tail_mul'(16, _acc@1), 6));
    {'D7', _d@9} ->
      'of_hex_uint_acc'(_d@9, 'erlang':'+'('tail_mul'(16, _acc@1), 7));
    {'D8', _d@10} ->
      'of_hex_uint_acc'(_d@10, 'erlang':'+'('tail_mul'(16, _acc@1), 8));
    {'D9', _d@11} ->
      'of_hex_uint_acc'(_d@11, 'erlang':'+'('tail_mul'(16, _acc@1), 9));
    {'Da', _d@12} ->
      'of_hex_uint_acc'(_d@12, 'erlang':'+'('tail_mul'(16, _acc@1), 10));
    {'Db', _d@13} ->
      'of_hex_uint_acc'(_d@13, 'erlang':'+'('tail_mul'(16, _acc@1), 11));
    {'Dc', _d@14} ->
      'of_hex_uint_acc'(_d@14, 'erlang':'+'('tail_mul'(16, _acc@1), 12));
    {'Dd', _d@15} ->
      'of_hex_uint_acc'(_d@15, 'erlang':'+'('tail_mul'(16, _acc@1), 13));
    {'De', _d@16} ->
      'of_hex_uint_acc'(_d@16, 'erlang':'+'('tail_mul'(16, _acc@1), 14));
    {'Df', _d@17} ->
      'of_hex_uint_acc'(_d@17, 'erlang':'+'('tail_mul'(16, _acc@1), 15))
  end.

'of_hex_uint'(_d@0) ->
  'of_hex_uint_acc'(_d@0, 0).

'of_num_uint'(_d@0) ->
  case _d@0 of
    {'UIntDecimal', _d@1} ->
      'of_uint'(_d@1);
    {'UIntHexadecimal', _d@2} ->
      'of_hex_uint'(_d@2)
  end.

'to_little_uint'(_n@0, _acc@1) ->
  case _n@0 of
    0 ->
      _acc@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n@2 = _S@3 - 1,
      'to_little_uint'(_n@2, 'Corelib.Init.Decimal.Little':'succ'(_acc@1))
  end.

'to_uint'(_n@0) ->
  'Corelib.Init.Decimal':'rev'('to_little_uint'(_n@0, {'D0', 'Nil'})).

'to_little_hex_uint'(_n@0, _acc@1) ->
  case _n@0 of
    0 ->
      _acc@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n@2 = _S@3 - 1,
      'to_little_hex_uint'(_n@2,
                           'Corelib.Init.Hexadecimal.Little':'succ'(_acc@1))
  end.

'to_hex_uint'(_n@0) ->
  'Corelib.Init.Hexadecimal':'rev'('to_little_hex_uint'(_n@0, {'D0', 'Nil'})).

'to_num_uint'(_n@0) ->
  {'UIntDecimal', 'to_uint'(_n@0)}.

'to_num_hex_uint'(_n@0) ->
  {'UIntHexadecimal', 'to_hex_uint'(_n@0)}.

'of_int'(_d@0) ->
  case 'Corelib.Init.Decimal':'norm'(_d@0) of
    {'Pos', _u@1} ->
      {'value', 'of_uint'(_u@1)};
    {'Neg', _@2} ->
      'undefined'
  end.

'of_hex_int'(_d@0) ->
  case 'Corelib.Init.Hexadecimal':'norm'(_d@0) of
    {'Pos', _u@1} ->
      {'value', 'of_hex_uint'(_u@1)};
    {'Neg', _@2} ->
      'undefined'
  end.

'of_num_int'(_d@0) ->
  case _d@0 of
    {'IntDecimal', _d@1} ->
      'of_int'(_d@1);
    {'IntHexadecimal', _d@2} ->
      'of_hex_int'(_d@2)
  end.

'to_int'(_n@0) ->
  {'Pos', 'to_uint'(_n@0)}.

'to_hex_int'(_n@0) ->
  {'Pos', 'to_hex_uint'(_n@0)}.

'to_num_int'(_n@0) ->
  {'IntDecimal', 'to_int'(_n@0)}.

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

'div'(_x@0, _y@1) ->
  case _y@1 of
    0 ->
      _y@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _@2 = _S@3 - 1,
      'Corelib.Init.Datatypes':'fst'('divmod'(_x@0, _@2, 0, _@2))
  end.

'modulo'(_x@0, _y@1) ->
  case _y@1 of
    0 ->
      _x@0;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _@2 = _S@3 - 1,
      'sub'(_@2, 'Corelib.Init.Datatypes':'snd'('divmod'(_x@0, _@2, 0, _@2)))
  end.

'gcd'(_a@0, _b@1) ->
  case _a@0 of
    0 ->
      _b@1;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _@2 = _S@3 - 1,
      'gcd'('modulo'(_b@1, 'erlang':'+'(_@2, 1)), 'erlang':'+'(_@2, 1))
  end.

'square'(_n@0) ->
  'mul'(_n@0, _n@0).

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

'sqrt'(_n@0) ->
  'sqrt_iter'(_n@0, 0, 0, 0).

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

'log2'(_n@0) ->
  'log2_iter'('pred'(_n@0), 0, 1, 0).

'iter'(_n@0, _f@1, _x@2) ->
  case _n@0 of
    0 ->
      _x@2;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@3 = _S@4 - 1,
      _f@1('iter'(_n0@3, _f@1, _x@2))
  end.

'div2'(_n@0) ->
  case _n@0 of
    0 ->
      0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@1 = _S@4 - 1,
      case _n0@1 of
        0 ->
          0;
        _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
          _@2 = _S@3 - 1,
          'erlang':'+'('div2'(_@2), 1)
      end
  end.

'testbit'(_a@0, _n@1) ->
  case _n@1 of
    0 ->
      'odd'(_a@0);
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n@2 = _S@3 - 1,
      'testbit'('div2'(_a@0), _n@2)
  end.

'shiftl'(_a@0, _n@1) ->
  case _n@1 of
    0 ->
      _a@0;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n0@2 = _S@3 - 1,
      'double'('shiftl'(_a@0, _n0@2))
  end.

'shiftr'(_a@0, _n@1) ->
  case _n@1 of
    0 ->
      _a@0;
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n0@2 = _S@3 - 1,
      'div2'('shiftr'(_a@0, _n0@2))
  end.

'bitwise'(_op@0, _n@1, _a@2, _b@3) ->
  case _n@1 of
    0 ->
      0;
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _@4 = _S@5 - 1,
      'add'(case _op@0('odd'(_a@2), 'odd'(_b@3)) of
              'true' ->
                1;
              'false' ->
                0
            end, 'mul'(2, 'bitwise'(_op@0, _@4, 'div2'(_a@2), 'div2'(_b@3))))
  end.

'land'(_a@0, _b@1) ->
  'bitwise'(fun(_a@2, _b@3) ->
              (_a@2) andalso (_b@3)
            end, _a@0, _a@0, _b@1).

'lor'(_a@0, _b@1) ->
  'bitwise'(fun(_a@2, _b@3) ->
              (_a@2) orelse (_b@3)
            end, 'max'(_a@0, _b@1), _a@0, _b@1).

'ldiff'(_a@0, _b@1) ->
  'bitwise'(fun(_b@2, _@3) ->
              (_b@2) andalso ('erlang':'not'(_@3))
            end, _a@0, _a@0, _b@1).

'lxor'(_a@0, _b@1) ->
  'bitwise'(fun 'erlang':'xor'/2, 'max'(_a@0, _b@1), _a@0, _b@1).

'recursion'(_O@0, _S@1, _n@2) ->
  case _n@2 of
    0 ->
      _O@0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@3 = _S@4 - 1,
      _S@1(_n0@3, 'recursion'(_O@0, _S@1, _n0@3))
  end.

'Decidable_eq_nat'(_eta@0, _eta@1) ->
  (fun 'eqb'/2)(_eta@0, _eta@1).

'Decidable_le_nat'(_eta@0, _eta@1) ->
  (fun 'leb'/2)(_eta@0, _eta@1).

'eq_dec'(_n@0, _m@1) ->
  case _n@0 of
    0 ->
      case _m@1 of
        0 ->
          'true';
        _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
          'false'
      end;
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _n0@4 = _S@7 - 1,
      case _m@1 of
        0 ->
          'false';
        _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
          _n@5 = _S@6 - 1,
          'eq_dec'(_n0@4, _n@5)
      end
  end.

'leb_spec0'(_x@0, _y@1) ->
  'Stdlib.Bool.Bool':'iff_reflect'('leb'(_x@0, _y@1)).

'ltb_spec0'(_x@0, _y@1) ->
  'Stdlib.Bool.Bool':'iff_reflect'('ltb'(_x@0, _y@1)).

'measure_right_induction'(_f@0, _@1, _IH@2, _x@3) ->
  _t0@4 = _f@0(_x@3),
  (fun _fix@5(_@6, _y@7) ->
     _IH@2(_y@7, '~ROCQ_PROP',
           fun(_@8, _@9) ->
             _y@10 = _f@0(_@8),
             _fix@5(_y@10, _@8)
           end)
   end)(_t0@4, _x@3).

'measure_left_induction'(_f@0, _@1, _IH@2, _x@3) ->
  _t0@4 = _f@0(_x@3),
  (fun _fix@5(_@6, _y@7) ->
     _IH@2(_y@7, '~ROCQ_PROP',
           fun(_@8, _@9) ->
             _y@10 = _f@0(_@8),
             _fix@5(_y@10, _@8)
           end)
   end)(_t0@4, _x@3).

'measure_induction'(_f@0, _IH@1, _x@2) ->
  'measure_right_induction'(_f@0, 0,
                            fun(_y@3, _@4, _@5) ->
                              _IH@1(_y@3,
                                    fun(_y@6, _@7) ->
                                      _@5(_y@6, '~ROCQ_PROP')
                                    end)
                            end, _x@2).

'max_case_strong'(_n@0, _m@1, _x@2, _x@3) ->
  'Stdlib.Arith.PeanoNat.Nat.Private_Dec':'max_case_strong'(_n@0, _m@1,
                                                            fun(_@4, 
                                                                _@5, 
                                                                _@6, 
                                                                _X1@7) ->
                                                              _X1@7
                                                            end, _x@2, 
                                                            _x@3).

'max_case'(_n@0, _m@1, _x@2, _x@3) ->
  'max_case_strong'(_n@0, _m@1, fun(_@4) ->
                                  _x@2
                                end, fun(_@5) ->
                                       _x@3
                                     end).

'max_dec'(_eta@0, _eta@1) ->
  (fun 'Stdlib.Arith.PeanoNat.Nat.Private_Dec':'max_dec'/2)(_eta@0, _eta@1).

'min_case_strong'(_n@0, _m@1, _x@2, _x@3) ->
  'Stdlib.Arith.PeanoNat.Nat.Private_Dec':'min_case_strong'(_n@0, _m@1,
                                                            fun(_@4, 
                                                                _@5, 
                                                                _@6, 
                                                                _X1@7) ->
                                                              _X1@7
                                                            end, _x@2, 
                                                            _x@3).

'min_case'(_n@0, _m@1, _x@2, _x@3) ->
  'min_case_strong'(_n@0, _m@1, fun(_@4) ->
                                  _x@2
                                end, fun(_@5) ->
                                       _x@3
                                     end).

'min_dec'(_eta@0, _eta@1) ->
  (fun 'Stdlib.Arith.PeanoNat.Nat.Private_Dec':'min_dec'/2)(_eta@0, _eta@1).

'iter_rect'(_f@0, _a@1, _H0@2, _HS@3, _n@4) ->
  case _n@4 of
    0 ->
      _H0@2;
    _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
      _n0@5 = _S@10 - 1,
      _HS@3(_n0@5,
            (fun _fix@6(_n@7) ->
               case _n@7 of
                 0 ->
                   _a@1;
                 _S@9 when erlang:is_integer(_S@9), _S@9 > 0 ->
                   _n0@8 = _S@9 - 1,
                   _f@0(_fix@6(_n0@8))
               end
             end)(_n0@5),
            'iter_rect'(_f@0, _a@1, _H0@2, _HS@3, _n0@5))
  end.

'sqrt_up'(_a@0) ->
  case 'compare'(0, _a@0) of
    'Lt' ->
      'erlang':'+'('sqrt'('pred'(_a@0)), 1);
    _ ->
      0
  end.

'log2_up'(_a@0) ->
  case 'compare'(1, _a@0) of
    'Lt' ->
      'erlang':'+'('log2'('pred'(_a@0)), 1);
    _ ->
      0
  end.

'lcm'(_a@0, _b@1) ->
  'mul'(_a@0, 'div'(_b@1, 'gcd'(_a@0, _b@1))).

'eqb_spec'(_x@0, _y@1) ->
  'Stdlib.Bool.Bool':'iff_reflect'('eqb'(_x@0, _y@1)).

'b2n'(_b@0) ->
  case _b@0 of
    'true' ->
      1;
    'false' ->
      0
  end.

'setbit'(_a@0, _n@1) ->
  'lor'(_a@0, 'shiftl'(1, _n@1)).

'clearbit'(_a@0, _n@1) ->
  'ldiff'(_a@0, 'shiftl'(1, _n@1)).

'ones'(_n@0) ->
  'pred'('shiftl'(1, _n@0)).

'lnot'(_a@0, _n@1) ->
  'lxor'(_a@0, 'ones'(_n@1)).

'Even_Odd_dec'(_n@0) ->
  case _n@0 of
    0 ->
      'true';
    _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
      _n0@1 = _S@2 - 1,
      case 'Even_Odd_dec'(_n0@1) of
        'true' ->
          'false';
        'false' ->
          'true'
      end
  end.

'EvenT_0'() ->
  0.

'EvenT_2'(_@0, _H0@1) ->
  'erlang':'+'(_H0@1, 1).

'OddT_1'() ->
  0.

'OddT_2'(_@0, _H0@1) ->
  'erlang':'+'(_H0@1, 1).

'EvenT_S_OddT'(_@0, _H@1) ->
  case _H@1 of
    0 ->
      'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _n@2 = _S@3 - 1,
      _n@2
  end.

'OddT_S_EvenT'(_@0, _H@1) ->
  _H@1.

'even_EvenT'(_n@0) ->
  case _n@0 of
    0 ->
      fun 'EvenT_0'/0;
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _n@1 = _S@5 - 1,
      case _n@1 of
        0 ->
          'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
        _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
          _n@2 = _S@4 - 1,
          _He@3 = 'even_EvenT'(_n@2),
          'EvenT_2'(_n@2, _He@3)
      end
  end.

'odd_OddT'(_n@0) ->
  case _n@0 of
    0 ->
      'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _n@1 = _S@5 - 1,
      case _n@1 of
        0 ->
          fun 'OddT_1'/0;
        _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
          _n@2 = _S@4 - 1,
          _He@3 = 'odd_OddT'(_n@2),
          'OddT_2'(_n@2, _He@3)
      end
  end.

'Even_EvenT'(_eta@0) ->
  (fun 'even_EvenT'/1)(_eta@0).

'Odd_OddT'(_eta@0) ->
  (fun 'odd_OddT'/1)(_eta@0).

'EvenT_OddT_dec'(_n@0) ->
  case 'even'(_n@0) of
    'true' ->
      {'inl', 'even_EvenT'(_n@0)};
    'false' ->
      {'inr', 'odd_OddT'(_n@0)}
  end.

'OddT_EvenT_rect'(_HQP@0, _HQ0@1, _HPQ@2, _n0@3, _H@4) ->
  case _n0@3 of
    0 ->
      'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
    _S@10 when erlang:is_integer(_S@10), _S@10 > 0 ->
      _n@5 = _S@10 - 1,
      case _n@5 of
        0 ->
          _HQP@0(0, fun 'EvenT_0'/0, _HQ0@1);
        _S@9 when erlang:is_integer(_S@9), _S@9 > 0 ->
          _n@6 = _S@9 - 1,
          _HES@7 = 'OddT_S_EvenT'('erlang':'+'(_n@6, 1), _H@4),
          _HO@8 = 'EvenT_S_OddT'(_n@6, _HES@7),
          _HQP@0('erlang':'+'(_n@6, 1), _HES@7,
                 _HPQ@2(_n@6, _HO@8,
                        'OddT_EvenT_rect'(_HQP@0, _HQ0@1, _HPQ@2, _n@6, _HO@8)))
      end
  end.

'EvenT_OddT_rect'(_HQP@0, _HQ0@1, _HPQ@2, _n0@3, _HES@4) ->
  case _n0@3 of
    0 ->
      _HQ0@1;
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _n@5 = _S@7 - 1,
      _HO@6 = 'EvenT_S_OddT'(_n@5, _HES@4),
      _HPQ@2(_n@5, _HO@6,
             'OddT_EvenT_rect'(_HQP@0, _HQ0@1, _HPQ@2, _n@5, _HO@6))
  end.

