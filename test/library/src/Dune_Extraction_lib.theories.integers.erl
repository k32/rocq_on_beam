-module('Dune_Extraction_lib.theories.integers').
-compile(no_auto_import).
-export(['islt1'/1, 'two'/0]).

'two'() ->
  'erlang':'+'('erlang':'+'(0, 1), 1).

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

