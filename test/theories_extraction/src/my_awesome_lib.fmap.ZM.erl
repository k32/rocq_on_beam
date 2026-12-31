-module('my_awesome_lib.fmap.ZM').
-compile([no_auto_import, nowarn_unused_function]).
-export(['equal'/3,
         'fold'/3,
         'cardinal'/1,
         'elements'/1,
         'map2'/3,
         'mapi'/2,
         'map'/2,
         'find'/2,
         'mem'/2,
         'remove'/2,
         'add'/3,
         'is_empty'/1,
         'empty'/0,
         'this'/1
         ]).

%% (bst(_1) -> tree(_1))
'this'(_b@0) ->
  _b@0.

%% t(_1)
'empty'() ->
  'my_awesome_lib.fmap.ZM.Raw':'empty'().

%% (t(_1) -> bool())
'is_empty'(_eta@0) ->
  'my_awesome_lib.fmap.ZM.Raw':'is_empty'(_eta@0).

%% (key() -> (_1 -> (t(_1) -> t(_1))))
'add'(_eta@0, _eta@1, _eta@2) ->
  'my_awesome_lib.fmap.ZM.Raw':'add'(_eta@0, _eta@1, _eta@2).

%% (key() -> (t(_1) -> t(_1)))
'remove'(_eta@0, _eta@1) ->
  'my_awesome_lib.fmap.ZM.Raw':'remove'(_eta@0, _eta@1).

%% (key() -> (t(_1) -> bool()))
'mem'(_eta@0, _eta@1) ->
  'my_awesome_lib.fmap.ZM.Raw':'mem'(_eta@0, _eta@1).

%% (key() -> (t(_1) -> option(_1)))
'find'(_eta@0, _eta@1) ->
  'my_awesome_lib.fmap.ZM.Raw':'find'(_eta@0, _eta@1).

%% ((_1 -> _2) -> (t(_1) -> t(_2)))
'map'(_eta@0, _eta@1) ->
  'my_awesome_lib.fmap.ZM.Raw':'map'(_eta@0, _eta@1).

%% ((key() -> (_1 -> _2)) -> (t(_1) -> t(_2)))
'mapi'(_eta@0, _eta@1) ->
  'my_awesome_lib.fmap.ZM.Raw':'mapi'(_eta@0, _eta@1).

%% ((option(_1) -> (option(_2) -> option(_3))) -> (t(_1) -> (t(_2) -> t(_3))))
'map2'(_eta@0, _eta@1, _eta@2) ->
  'my_awesome_lib.fmap.ZM.Raw':'map2'(_eta@0, _eta@1, _eta@2).

%% (t(_1) -> list(prod(key(), _1)))
'elements'(_eta@0) ->
  'my_awesome_lib.fmap.ZM.Raw':'elements'(_eta@0).

%% (t(_1) -> nat())
'cardinal'(_eta@0) ->
  'my_awesome_lib.fmap.ZM.Raw':'cardinal'(_eta@0).

%% ((key() -> (_1 -> (_2 -> _2))) -> (t(_1) -> (_2 -> _2)))
'fold'(_eta@0, _eta@1, _eta@2) ->
  'my_awesome_lib.fmap.ZM.Raw':'fold'(_eta@0, _eta@1, _eta@2).

%% ((_1 -> (_1 -> bool())) -> (t(_1) -> (t(_1) -> bool())))
'equal'(_eta@0, _eta@1, _eta@2) ->
  'my_awesome_lib.fmap.ZM.Raw':'equal'(_eta@0, _eta@1, _eta@2).

