-module('Dune_Extraction_lib.theories.integers').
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
  (fun rocq_shim:nat_match/3)(fun() ->
                                'true'
                              end,
                              fun(_a@1) ->
                                (fun rocq_shim:nat_match/3)(fun() ->
                                                              'true'
                                                            end,
                                                            fun(_@2) ->
                                                              'false'
                                                            end, _a@1)
                              end, _a@0).

