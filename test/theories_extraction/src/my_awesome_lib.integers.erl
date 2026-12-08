-module('my_awesome_lib.integers').
-compile([no_auto_import, nowarn_unused_function]).
-export(['islt1'/1, 'large'/0, 'thousand'/0, 'two'/0]).

'two'() ->
  2.

'thousand'() ->
  1000.

'large'() ->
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
          _@2 = _S@3 - 1,
          'false'
      end
  end.

