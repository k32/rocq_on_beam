-module('my_awesome_lib.integers').
-compile([no_auto_import, nowarn_unused_function]).
-export(['z_match'/1,
         'z_large'/0,
         'z_neg'/0,
         'z_pos'/0,
         'z0'/0,
         'islt1'/1,
         'n_large'/0,
         'n1000'/0,
         'n2'/0,
         'n0'/0
         ]).

%% nat()
'n0'() ->
  0.

%% nat()
'n2'() ->
  2.

%% nat()
'n1000'() ->
  1000.

%% nat()
'n_large'() ->
  'Corelib.Init.Nat':'of_num_uint'({'UIntDecimal',
                                    {'D1',
                                     {'D8',
                                      {'D4',
                                       {'D4',
                                        {'D6',
                                         {'D7',
                                          {'D4',
                                           {'D4',
                                            {'D0',
                                             {'D7',
                                              {'D3',
                                               {'D7',
                                                {'D0',
                                                 {'D9',
                                                  {'D5',
                                                   {'D5',
                                                    {'D1',
                                                     {'D6',
                                                      {'D1', {'D7', 'Nil'}}}}}}}}}}}}}}}}}}}}}).

%% (nat() -> bool())
'islt1'(_a@0) ->
  case _a@0 of
    0 ->
      'true';
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _a@1 = _S@4 - 1,
      case _a@1 of
        0 ->
          'true';
        _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
          'false'
      end
  end.

%% Z()
'z0'() ->
  0.

%% list(Z())
'z_pos'() ->
  [1 | [2 | [3 | [4 | [5 | [6 | [7 | [8 | [9 | [10 | []]]]]]]]]]].

%% list(Z())
'z_neg'() ->
  [-1 | [-2 | [-3 | [-4 | [-5 | [-6 | [-7 | [-8 | [-9 | [-10 | []]]]]]]]]]].

%% Z()
'z_large'() ->
  18446744073709551617.

%% (Z() -> option(positive()))
'z_match'(_n@0) ->
  (rocq_shim:z_match)(fun() ->
                        'undefined'
                      end, fun(_n@1) ->
                             {'value', _n@1}
                           end,
                      fun(_n@2) ->
                        {'value', _n@2}
                      end, _n@0).

