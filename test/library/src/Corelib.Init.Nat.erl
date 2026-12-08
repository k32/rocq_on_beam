-module('Corelib.Init.Nat').
-compile([no_auto_import, nowarn_unused_function]).
-export(['lxor'/2,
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
         'ltb'/2,
         'double'/1,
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
  (fun rocq_shim:nat_match/3)(fun() ->
                                _n@0
                              end, fun(_u@1) ->
                                     _u@1
                                   end, _n@0).

'double'(_n@0) ->
  'erlang':'+'(_n@0, _n@0).

'ltb'(_n@0, _m@1) ->
  'erlang':'<'('erlang':'+'(_n@0, 1), _m@1).

'max'(_n@0, _m@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _m@1
                              end,
                              fun(_@2) ->
                                (fun rocq_shim:nat_match/3)(fun() ->
                                                              _n@0
                                                            end,
                                                            fun(_@3) ->
                                                              'erlang':'+'
                                                                ('max'
                                                                   (_@2, _@3),
                                                                 1)
                                                            end, _m@1)
                              end, _n@0).

'min'(_n@0, _m@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                0
                              end,
                              fun(_@2) ->
                                (fun rocq_shim:nat_match/3)(fun() ->
                                                              0
                                                            end,
                                                            fun(_@3) ->
                                                              'erlang':'+'
                                                                ('min'
                                                                   (_@2, _@3),
                                                                 1)
                                                            end, _m@1)
                              end, _n@0).

'even'(_n@0) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                'true'
                              end,
                              fun(_n0@1) ->
                                (fun rocq_shim:nat_match/3)(fun() ->
                                                              'false'
                                                            end,
                                                            fun(_@2) ->
                                                              'even'(_@2)
                                                            end, _n0@1)
                              end, _n@0).

'odd'(_n@0) ->
  'erlang':'not'('even'(_n@0)).

'pow'(_n@0, _m@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                1
                              end,
                              fun(_m@2) ->
                                'erlang':'*'(_n@0, 'pow'(_n@0, _m@2))
                              end, _m@1).

'tail_add'(_n@0, _m@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _m@1
                              end,
                              fun(_n@2) ->
                                'tail_add'(_n@2, 'erlang':'+'(_m@1, 1))
                              end, _n@0).

'tail_addmul'(_r@0, _n@1, _m@2) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _r@0
                              end,
                              fun(_n@3) ->
                                'tail_addmul'('tail_add'(_m@2, _r@0), 
                                              _n@3, _m@2)
                              end, _n@1).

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
  (fun rocq_shim:nat_match/3)(fun() ->
                                _acc@1
                              end,
                              fun(_n@2) ->
                                'to_little_uint'(_n@2,
                                                 'Corelib.Init.Decimal.Little':'succ'
                                                   (_acc@1))
                              end, _n@0).

'to_uint'(_n@0) ->
  'Corelib.Init.Decimal':'rev'('to_little_uint'(_n@0, {'D0', 'Nil'})).

'to_little_hex_uint'(_n@0, _acc@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _acc@1
                              end,
                              fun(_n@2) ->
                                'to_little_hex_uint'(_n@2,
                                                     'Corelib.Init.Hexadecimal.Little':'succ'
                                                       (_acc@1))
                              end, _n@0).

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
  (fun rocq_shim:nat_match/3)(fun() ->
                                {_q@2, _u@3}
                              end,
                              fun(_@4) ->
                                (fun rocq_shim:nat_match/3)(fun() ->
                                                              'divmod'
                                                                (_@4, 
                                                                 _y@1,
                                                                 'erlang':'+'
                                                                   (_q@2, 1),
                                                                 _y@1)
                                                            end,
                                                            fun(_@5) ->
                                                              'divmod'
                                                                (_@4, 
                                                                 _y@1, 
                                                                 _q@2, 
                                                                 _@5)
                                                            end, _u@3)
                              end, _x@0).

'modulo'(_x@0, _y@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _x@0
                              end,
                              fun(_@2) ->
                                'rocq_shim':'nat_sub'(_@2,
                                                      'Corelib.Init.Datatypes':'snd'
                                                        ('divmod'(_x@0, 
                                                                  _@2, 0, 
                                                                  _@2)))
                              end, _y@1).

'gcd'(_a@0, _b@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _b@1
                              end,
                              fun(_@2) ->
                                'gcd'('modulo'(_b@1, 'erlang':'+'(_@2, 1)),
                                      'erlang':'+'(_@2, 1))
                              end, _a@0).

'square'(_n@0) ->
  'erlang':'*'(_n@0, _n@0).

'sqrt_iter'(_k@0, _p@1, _q@2, _r@3) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _p@1
                              end,
                              fun(_@4) ->
                                (fun rocq_shim:nat_match/3)(fun() ->
                                                              'sqrt_iter'
                                                                (_@4,
                                                                 'erlang':'+'
                                                                   (_p@1, 1),
                                                                 'erlang':'+'
                                                                   (_q@2, 2),
                                                                 'erlang':'+'
                                                                   (_q@2, 2))
                                                            end,
                                                            fun(_@5) ->
                                                              'sqrt_iter'
                                                                (_@4, 
                                                                 _p@1, 
                                                                 _q@2, 
                                                                 _@5)
                                                            end, _r@3)
                              end, _k@0).

'sqrt'(_n@0) ->
  'sqrt_iter'(_n@0, 0, 0, 0).

'log2_iter'(_k@0, _p@1, _q@2, _r@3) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _p@1
                              end,
                              fun(_@4) ->
                                (fun rocq_shim:nat_match/3)(fun() ->
                                                              'log2_iter'
                                                                (_@4,
                                                                 'erlang':'+'
                                                                   (_p@1, 1),
                                                                 'erlang':'+'
                                                                   (_q@2, 1),
                                                                 _q@2)
                                                            end,
                                                            fun(_@5) ->
                                                              'log2_iter'
                                                                (_@4, 
                                                                 _p@1,
                                                                 'erlang':'+'
                                                                   (_q@2, 1),
                                                                 _@5)
                                                            end, _r@3)
                              end, _k@0).

'log2'(_n@0) ->
  'log2_iter'('pred'(_n@0), 0, 1, 0).

'iter'(_n@0, _f@1, _x@2) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _x@2
                              end,
                              fun(_n0@3) ->
                                _f@1('iter'(_n0@3, _f@1, _x@2))
                              end, _n@0).

'div2'(_n@0) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                0
                              end,
                              fun(_n0@1) ->
                                (fun rocq_shim:nat_match/3)(fun() ->
                                                              0
                                                            end,
                                                            fun(_@2) ->
                                                              'erlang':'+'
                                                                ('div2'(_@2),
                                                                 1)
                                                            end, _n0@1)
                              end, _n@0).

'testbit'(_a@0, _n@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                'odd'(_a@0)
                              end,
                              fun(_n@2) ->
                                'testbit'('div2'(_a@0), _n@2)
                              end, _n@1).

'shiftl'(_a@0, _n@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _a@0
                              end,
                              fun(_n0@2) ->
                                'double'('shiftl'(_a@0, _n0@2))
                              end, _n@1).

'shiftr'(_a@0, _n@1) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                _a@0
                              end,
                              fun(_n0@2) ->
                                'div2'('shiftr'(_a@0, _n0@2))
                              end, _n@1).

'bitwise'(_op@0, _n@1, _a@2, _b@3) ->
  (fun rocq_shim:nat_match/3)(fun() ->
                                0
                              end,
                              fun(_@4) ->
                                'erlang':'+'(case _op@0('odd'(_a@2),
                                                        'odd'(_b@3)) of
                                               'true' ->
                                                 1;
                                               'false' ->
                                                 0
                                             end,
                                             'erlang':'*'(2,
                                                          'bitwise'(_op@0,
                                                                    _@4,
                                                                    'div2'
                                                                    (_a@2),
                                                                    'div2'
                                                                    (_b@3))))
                              end, _n@1).

'land'(_a@0, _b@1) ->
  'bitwise'(fun 'Corelib.Init.Datatypes':'andb'/2, _a@0, _a@0, _b@1).

'lor'(_a@0, _b@1) ->
  'bitwise'(fun 'Corelib.Init.Datatypes':'orb'/2, 'max'(_a@0, _b@1), 
            _a@0, _b@1).

'ldiff'(_a@0, _b@1) ->
  'bitwise'(fun(_b@2, _@3) ->
              (_b@2) andalso ('erlang':'not'(_@3))
            end, _a@0, _a@0, _b@1).

'lxor'(_a@0, _b@1) ->
  'bitwise'(fun 'Corelib.Init.Datatypes':'xorb'/2, 'max'(_a@0, _b@1), 
            _a@0, _b@1).

