-module('my_awesome_lib.fmap.ZM.Raw.Proofs').
-compile([no_auto_import, nowarn_unused_function]).
-export(['flatten_e'/1, 'fold\''/3]).

%% ((key() -> (_1 -> (_2 -> _2))) -> (tree(_1) -> (_2 -> _2)))
'fold\''(_f@0, _s@1, _eta@2) ->
  'my_awesome_lib.fmap.ZM.Raw.Proofs.L':'fold'(_f@0,
                                               'my_awesome_lib.fmap.ZM.Raw':'elements'
                                                 (_s@1),
                                               _eta@2).

%% (enumeration(_1) -> list(prod(key(), _1)))
'flatten_e'(_e@0) ->
  case _e@0 of
    'End' ->
      [];
    {'More', _x@1, _e@2, _t@3, _r@4} ->
      [{_x@1, _e@2} |
       'erlang':'++'('my_awesome_lib.fmap.ZM.Raw':'elements'(_t@3),
                     'flatten_e'(_r@4))]
  end.

