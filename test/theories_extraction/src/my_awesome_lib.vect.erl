-module('my_awesome_lib.vect').
-compile([no_auto_import, nowarn_unused_function]).
-export(['sumv'/0, 'v3'/0]).

%% t(nat())
'v3'() ->
  'Stdlib.Vectors.Vector':'of_list'([1 | [2 | [3 | []]]]).

%% nat()
'sumv'() ->
  'Stdlib.Vectors.Vector':'fold_left'(fun 'erlang':'+'/2, 0, 3, 'v3'()).

