-module('my_awesome_lib.fmap').
-compile([no_auto_import, nowarn_unused_function]).
-export(['res_fm_equal_mod'/0,
         'fm_equal_mod_cases'/0,
         'fm_equal_mod'/2,
         'res_fm_equal'/0,
         'fm_equal_cases'/0,
         'fm_equal'/2,
         'res_fm_fold_sum'/0,
         'fm_fold_sum_cases'/0,
         'fm_fold_sum'/1,
         'res_fm_fold'/0,
         'fm_fold_cases'/0,
         'fm_fold'/1,
         'res_fm_map2_union'/0,
         'fm_map2_union_cases'/0,
         'fm_map2_union'/2,
         'res_fm_map2_drop'/0,
         'fm_map2_drop_cases'/0,
         'fm_map2_drop'/2,
         'res_fm_map2'/0,
         'fm_map2_cases'/0,
         'fm_map2'/2,
         'res_fm_mapi'/0,
         'fm_mapi_cases'/0,
         'fm_mapi'/1,
         'res_fm_map'/0,
         'fm_map_cases'/0,
         'fm_map'/1,
         'res_fm_remove'/0,
         'fm_remove_cases'/0,
         'fm_remove'/2,
         'res_fm_add'/0,
         'fm_add_cases'/0,
         'fm_add'/3,
         'res_fm_find'/0,
         'fm_find_cases'/0,
         'fm_find'/2,
         'res_fm_mem'/0,
         'fm_mem_cases'/0,
         'fm_mem'/2,
         'res_fm_elements'/0,
         'fm_elements_cases'/0,
         'fm_elements'/1,
         'res_fm_cardinal'/0,
         'fm_cardinal_cases'/0,
         'fm_cardinal'/1,
         'res_fm_is_empty'/0,
         'fm_is_empty_cases'/0,
         'fm_is_empty'/1,
         'res_fm_empty'/0,
         'fm_empty_cases'/0,
         'fm_empty'/1,
         'res_fm_of_list'/0,
         'fm_of_list_cases'/0,
         'fm_of_list_obs'/1,
         'maps'/0,
         'm3'/0,
         'm2'/0,
         'm1'/0,
         'm0'/0,
         'fm_of_list'/1,
         'oracle'/2
         ]).

%% ((_1 -> _2) -> (list(_1) -> list(prod(_1, _2))))
'oracle'(_f@0, _args@1) ->
  'Corelib.Lists.ListDef':'map'(fun(_a@2) ->
                                  {_a@2, _f@0(_a@2)}
                                end, _args@1).

%% (list(prod(Z(), Z())) -> t(Z()))
'fm_of_list'(_l@0) ->
  'Stdlib.Lists.List':'fold_left'(fun(_m@1, _p@2) ->
                                    'my_awesome_lib.fmap.ZM':'add'('Corelib.Init.Datatypes':'fst'
                                                                    (_p@2),
                                                                   'Corelib.Init.Datatypes':'snd'
                                                                    (_p@2),
                                                                   _m@1)
                                  end, _l@0,
                                  'my_awesome_lib.fmap.ZM':'empty'()).

%% t(Z())
'm0'() ->
  'fm_of_list'([]).

%% t(Z())
'm1'() ->
  'fm_of_list'([{1, 10} | [{-3, 20} | [{7, 30} | [{0, 5} | []]]]]).

%% t(Z())
'm2'() ->
  'fm_of_list'([{1, 11} | [{-3, 20} | [{2, 2} | [{7, 30} | []]]]]).

%% t(Z())
'm3'() ->
  'fm_of_list'([{1, 1} | [{1, 2} | [{-1, 3} | [{1, 3} | []]]]]).

%% list(t(Z()))
'maps'() ->
  ['m0'() | ['m1'() | ['m2'() | ['m3'() | []]]]].

%% (list(prod(Z(), Z())) -> list(prod(Z(), Z())))
'fm_of_list_obs'(_l@0) ->
  'my_awesome_lib.fmap.ZM':'elements'('fm_of_list'(_l@0)).

%% list(prod(list(prod(Z(), Z())), list(prod(Z(), Z()))))
'fm_of_list_cases'() ->
  [{[{1, 10} | [{-3, 20} | []]], [{-3, 20} | [{1, 10} | []]]} |
   [{[], []} |
    [{[{1, 1} | [{1, 2} | [{-1, 3} | [{1, 3} | []]]]],
      [{-1, 3} | [{1, 3} | []]]} |
     [{[{-7, 0} | [{7, 0} | [{0, -7} | []]]],
       [{-7, 0} | [{0, -7} | [{7, 0} | []]]]} |
      []]]]].

%% prod((list(prod(Z(), Z())) -> list(prod(Z(), Z()))),
%%      list(prod(list(prod(Z(), Z())), list(prod(Z(), Z())))))
'res_fm_of_list'() ->
  {fun 'fm_of_list_obs'/1, 'fm_of_list_cases'()}.

%% (nat() -> prod(prod(bool(), nat()), list(prod(Z(), Z()))))
'fm_empty'(_dummy@0) ->
  {{'my_awesome_lib.fmap.ZM':'is_empty'('my_awesome_lib.fmap.ZM':'empty'()),
    'my_awesome_lib.fmap.ZM':'cardinal'('my_awesome_lib.fmap.ZM':'empty'())},
   'my_awesome_lib.fmap.ZM':'elements'('my_awesome_lib.fmap.ZM':'empty'())}.

%% list(prod(nat(), prod(prod(bool(), nat()), list(prod(Z(), Z())))))
'fm_empty_cases'() ->
  [{0, {{'true', 0}, []}} | [{3, {{'true', 0}, []}} | []]].

%% prod((nat() -> prod(prod(bool(), nat()), list(prod(Z(), Z())))),
%%      list(prod(nat(), prod(prod(bool(), nat()), list(prod(Z(), Z()))))))
'res_fm_empty'() ->
  {fun 'fm_empty'/1, 'fm_empty_cases'()}.

%% (t(Z()) -> bool())
'fm_is_empty'(_eta@0) ->
  'my_awesome_lib.fmap.ZM':'is_empty'(_eta@0).

%% list(prod(t(Z()), bool()))
'fm_is_empty_cases'() ->
  [{'Leaf', 'true'} |
   [{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     'false'} |
    [{{'Node',
       {'Node', 'Leaf', -3, 20, 'Leaf', 1},
       1,
       11,
       {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
       3},
      'false'} |
     [{{'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}, 'false'} |
      []]]]].

%% prod((t(Z()) -> bool()), list(prod(t(Z()), bool())))
'res_fm_is_empty'() ->
  {fun 'fm_is_empty'/1, 'fm_is_empty_cases'()}.

%% (t(Z()) -> nat())
'fm_cardinal'(_eta@0) ->
  'my_awesome_lib.fmap.ZM':'cardinal'(_eta@0).

%% list(prod(t(Z()), nat()))
'fm_cardinal_cases'() ->
  [{'Leaf', 0} |
   [{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     4} |
    [{{'Node',
       {'Node', 'Leaf', -3, 20, 'Leaf', 1},
       1,
       11,
       {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
       3},
      4} |
     [{{'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}, 2} | []]]]].

%% prod((t(Z()) -> nat()), list(prod(t(Z()), nat())))
'res_fm_cardinal'() ->
  {fun 'fm_cardinal'/1, 'fm_cardinal_cases'()}.

%% (t(Z()) -> list(prod(Z(), Z())))
'fm_elements'(_eta@0) ->
  'my_awesome_lib.fmap.ZM':'elements'(_eta@0).

%% list(prod(t(Z()), list(prod(Z(), Z()))))
'fm_elements_cases'() ->
  [{'Leaf', []} |
   [{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     [{-3, 20} | [{0, 5} | [{1, 10} | [{7, 30} | []]]]]} |
    [{{'Node',
       {'Node', 'Leaf', -3, 20, 'Leaf', 1},
       1,
       11,
       {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
       3},
      [{-3, 20} | [{1, 11} | [{2, 2} | [{7, 30} | []]]]]} |
     [{{'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2},
       [{-1, 3} | [{1, 3} | []]]} |
      []]]]].

%% prod((t(Z()) -> list(prod(Z(), Z()))),
%%      list(prod(t(Z()), list(prod(Z(), Z())))))
'res_fm_elements'() ->
  {fun 'fm_elements'/1, 'fm_elements_cases'()}.

%% (Z() -> (t(Z()) -> bool()))
'fm_mem'(_eta@0, _eta@1) ->
  'my_awesome_lib.fmap.ZM':'mem'(_eta@0, _eta@1).

%% list(prod(prod(Z(), t(Z())), bool()))
'fm_mem_cases'() ->
  [{{1,
     {'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3}},
    'true'} |
   [{{5,
      {'Node',
       {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
       1,
       10,
       {'Node', 'Leaf', 7, 30, 'Leaf', 1},
       3}},
     'false'} |
    [{{-3,
       {'Node',
        {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
        1,
        10,
        {'Node', 'Leaf', 7, 30, 'Leaf', 1},
        3}},
      'true'} |
     [{{0, 'Leaf'}, 'false'} |
      [{{7,
         {'Node',
          {'Node', 'Leaf', -3, 20, 'Leaf', 1},
          1,
          11,
          {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
          3}},
        'true'} |
       [{{0,
          {'Node',
           {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
           1,
           10,
           {'Node', 'Leaf', 7, 30, 'Leaf', 1},
           3}},
         'true'} |
        [{{-3, 'Leaf'}, 'false'} | []]]]]]]].

%% prod((Z() -> (t(Z()) -> bool())), list(prod(prod(Z(), t(Z())), bool())))
'res_fm_mem'() ->
  {fun 'fm_mem'/2, 'fm_mem_cases'()}.

%% (Z() -> (t(Z()) -> option(Z())))
'fm_find'(_eta@0, _eta@1) ->
  'my_awesome_lib.fmap.ZM':'find'(_eta@0, _eta@1).

%% list(prod(prod(Z(), t(Z())), option(Z())))
'fm_find_cases'() ->
  [{{1,
     {'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3}},
    {'value', 10}} |
   [{{5,
      {'Node',
       {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
       1,
       10,
       {'Node', 'Leaf', 7, 30, 'Leaf', 1},
       3}},
     'undefined'} |
    [{{-3,
       {'Node',
        {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
        1,
        10,
        {'Node', 'Leaf', 7, 30, 'Leaf', 1},
        3}},
      {'value', 20}} |
     [{{0, 'Leaf'}, 'undefined'} |
      [{{7,
         {'Node',
          {'Node', 'Leaf', -3, 20, 'Leaf', 1},
          1,
          11,
          {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
          3}},
        {'value', 30}} |
       [{{0,
          {'Node',
           {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
           1,
           10,
           {'Node', 'Leaf', 7, 30, 'Leaf', 1},
           3}},
         {'value', 5}} |
        [{{-3, 'Leaf'}, 'undefined'} |
         [{{1, {'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}},
           {'value', 3}} |
          []]]]]]]]].

%% prod((Z() -> (t(Z()) -> option(Z()))),
%%      list(prod(prod(Z(), t(Z())), option(Z()))))
'res_fm_find'() ->
  {fun 'fm_find'/2, 'fm_find_cases'()}.

%% (Z() -> (Z() -> (t(Z()) -> list(prod(Z(), Z())))))
'fm_add'(_k@0, _v@1, _m@2) ->
  'my_awesome_lib.fmap.ZM':'elements'('my_awesome_lib.fmap.ZM':'add'(_k@0,
                                                                    _v@1,
                                                                    _m@2)).

%% list(prod(prod(prod(Z(), Z()), t(Z())), list(prod(Z(), Z()))))
'fm_add_cases'() ->
  [{{{1, 99},
     {'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3}},
    [{-3, 20} | [{0, 5} | [{1, 99} | [{7, 30} | []]]]]} |
   [{{{5, 50},
      {'Node',
       {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
       1,
       10,
       {'Node', 'Leaf', 7, 30, 'Leaf', 1},
       3}},
     [{-3, 20} | [{0, 5} | [{1, 10} | [{5, 50} | [{7, 30} | []]]]]]} |
    [{{{-3, 7}, 'Leaf'}, [{-3, 7} | []]} |
     [{{{0, 0}, {'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}},
       [{-1, 3} | [{0, 0} | [{1, 3} | []]]]} |
      [{{{8, -8},
         {'Node',
          {'Node', 'Leaf', -3, 20, 'Leaf', 1},
          1,
          11,
          {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
          3}},
        [{-3, 20} | [{1, 11} | [{2, 2} | [{7, 30} | [{8, -8} | []]]]]]} |
       [{{{1, -1}, 'Leaf'}, [{1, -1} | []]} | []]]]]]].

%% prod((Z() -> (Z() -> (t(Z()) -> list(prod(Z(), Z()))))),
%%      list(prod(prod(prod(Z(), Z()), t(Z())), list(prod(Z(), Z())))))
'res_fm_add'() ->
  {fun 'fm_add'/3, 'fm_add_cases'()}.

%% (Z() -> (t(Z()) -> list(prod(Z(), Z()))))
'fm_remove'(_k@0, _m@1) ->
  'my_awesome_lib.fmap.ZM':'elements'('my_awesome_lib.fmap.ZM':'remove'
                                        (_k@0, _m@1)).

%% list(prod(prod(Z(), t(Z())), list(prod(Z(), Z()))))
'fm_remove_cases'() ->
  [{{1,
     {'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3}},
    [{-3, 20} | [{0, 5} | [{7, 30} | []]]]} |
   [{{5,
      {'Node',
       {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
       1,
       10,
       {'Node', 'Leaf', 7, 30, 'Leaf', 1},
       3}},
     [{-3, 20} | [{0, 5} | [{1, 10} | [{7, 30} | []]]]]} |
    [{{-3,
       {'Node',
        {'Node', 'Leaf', -3, 20, 'Leaf', 1},
        1,
        11,
        {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
        3}},
      [{1, 11} | [{2, 2} | [{7, 30} | []]]]} |
     [{{0, 'Leaf'}, []} |
      [{{7,
         {'Node',
          {'Node', 'Leaf', -3, 20, 'Leaf', 1},
          1,
          11,
          {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
          3}},
        [{-3, 20} | [{1, 11} | [{2, 2} | []]]]} |
       [{{-1, {'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}},
         [{1, 3} | []]} |
        []]]]]]].

%% prod((Z() -> (t(Z()) -> list(prod(Z(), Z())))),
%%      list(prod(prod(Z(), t(Z())), list(prod(Z(), Z())))))
'res_fm_remove'() ->
  {fun 'fm_remove'/2, 'fm_remove_cases'()}.

%% (t(Z()) -> list(prod(Z(), Z())))
'fm_map'(_m@0) ->
  'my_awesome_lib.fmap.ZM':'elements'('my_awesome_lib.fmap.ZM':'map'(fun
                                                                    (_v@1) ->
                                                                    'erlang':'*'
                                                                    (_v@1, 2)
                                                                    end, 
                                                                    _m@0)).

%% list(prod(t(Z()), list(prod(Z(), Z()))))
'fm_map_cases'() ->
  [{'Leaf', []} |
   [{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     [{-3, 40} | [{0, 10} | [{1, 20} | [{7, 60} | []]]]]} |
    [{{'Node',
       {'Node', 'Leaf', -3, 20, 'Leaf', 1},
       1,
       11,
       {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
       3},
      [{-3, 40} | [{1, 22} | [{2, 4} | [{7, 60} | []]]]]} |
     [{{'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2},
       [{-1, 6} | [{1, 6} | []]]} |
      []]]]].

%% prod((t(Z()) -> list(prod(Z(), Z()))),
%%      list(prod(t(Z()), list(prod(Z(), Z())))))
'res_fm_map'() ->
  {fun 'fm_map'/1, 'fm_map_cases'()}.

%% (t(Z()) -> list(prod(Z(), Z())))
'fm_mapi'(_m@0) ->
  'my_awesome_lib.fmap.ZM':'elements'('my_awesome_lib.fmap.ZM':'mapi'
                                        (fun 'erlang':'+'/2, _m@0)).

%% list(prod(t(Z()), list(prod(Z(), Z()))))
'fm_mapi_cases'() ->
  [{'Leaf', []} |
   [{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     [{-3, 17} | [{0, 5} | [{1, 11} | [{7, 37} | []]]]]} |
    [{{'Node',
       {'Node', 'Leaf', -3, 20, 'Leaf', 1},
       1,
       11,
       {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
       3},
      [{-3, 17} | [{1, 12} | [{2, 4} | [{7, 37} | []]]]]} |
     [{{'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2},
       [{-1, 2} | [{1, 4} | []]]} |
      []]]]].

%% prod((t(Z()) -> list(prod(Z(), Z()))),
%%      list(prod(t(Z()), list(prod(Z(), Z())))))
'res_fm_mapi'() ->
  {fun 'fm_mapi'/1, 'fm_mapi_cases'()}.

%% (t(Z()) -> (t(Z()) -> list(prod(Z(), Z()))))
'fm_map2'(_a@0, _b@1) ->
  'my_awesome_lib.fmap.ZM':'elements'('my_awesome_lib.fmap.ZM':'map2'
                                        (fun(_x@2, _y@3) ->
                                           case _x@2 of
                                             {'value', _x@4} ->
                                               case _y@3 of
                                                 {'value', _y@5} ->
                                                   {'value',
                                                    'erlang':'+'(_x@4, _y@5)};
                                                 'undefined' ->
                                                   'undefined'
                                               end;
                                             'undefined' ->
                                               'undefined'
                                           end
                                         end, _a@0, _b@1)).

%% list(prod(prod(t(Z()), t(Z())), list(prod(Z(), Z()))))
'fm_map2_cases'() ->
  [{{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     {'Node',
      {'Node', 'Leaf', -3, 20, 'Leaf', 1},
      1,
      11,
      {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
      3}},
    [{-3, 40} | [{1, 21} | [{7, 60} | []]]]} |
   [{{{'Node',
       {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
       1,
       10,
       {'Node', 'Leaf', 7, 30, 'Leaf', 1},
       3},
      'Leaf'},
     []} |
    [{{'Leaf',
       {'Node',
        {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
        1,
        10,
        {'Node', 'Leaf', 7, 30, 'Leaf', 1},
        3}},
      []} |
     [{{{'Node',
         {'Node', 'Leaf', -3, 20, 'Leaf', 1},
         1,
         11,
         {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
         3},
        {'Node',
         {'Node', 'Leaf', -3, 20, 'Leaf', 1},
         1,
         11,
         {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
         3}},
       [{-3, 40} | [{1, 22} | [{2, 4} | [{7, 60} | []]]]]} |
      [{{{'Node',
          {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
          1,
          10,
          {'Node', 'Leaf', 7, 30, 'Leaf', 1},
          3},
         {'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}},
        [{1, 13} | []]} |
       []]]]]].

%% prod((t(Z()) -> (t(Z()) -> list(prod(Z(), Z())))),
%%      list(prod(prod(t(Z()), t(Z())), list(prod(Z(), Z())))))
'res_fm_map2'() ->
  {fun 'fm_map2'/2, 'fm_map2_cases'()}.

%% (t(Z()) -> (t(Z()) -> list(prod(Z(), Z()))))
'fm_map2_drop'(_a@0, _b@1) ->
  'my_awesome_lib.fmap.ZM':'elements'('my_awesome_lib.fmap.ZM':'map2'
                                        (fun(_x@2, _y@3) ->
                                           case _x@2 of
                                             {'value', _x@4} ->
                                               case _y@3 of
                                                 {'value', _y@5} ->
                                                   case 'erlang':'=:='
                                                          (_x@4, _y@5) of
                                                     'true' ->
                                                       'undefined';
                                                     'false' ->
                                                       {'value',
                                                        'erlang':'-'(_x@4,
                                                                    _y@5)}
                                                   end;
                                                 'undefined' ->
                                                   'undefined'
                                               end;
                                             'undefined' ->
                                               'undefined'
                                           end
                                         end, _a@0, _b@1)).

%% list(prod(prod(t(Z()), t(Z())), list(prod(Z(), Z()))))
'fm_map2_drop_cases'() ->
  [{{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     {'Node',
      {'Node', 'Leaf', -3, 20, 'Leaf', 1},
      1,
      11,
      {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
      3}},
    [{1, -1} | []]} |
   [{{{'Node',
       {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
       1,
       10,
       {'Node', 'Leaf', 7, 30, 'Leaf', 1},
       3},
      'Leaf'},
     []} |
    [{{{'Node',
        {'Node', 'Leaf', -3, 20, 'Leaf', 1},
        1,
        11,
        {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
        3},
       {'Node',
        {'Node', 'Leaf', -3, 20, 'Leaf', 1},
        1,
        11,
        {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
        3}},
      []} |
     [{{{'Node',
         {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
         1,
         10,
         {'Node', 'Leaf', 7, 30, 'Leaf', 1},
         3},
        {'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}},
       [{1, 7} | []]} |
      []]]]].

%% prod((t(Z()) -> (t(Z()) -> list(prod(Z(), Z())))),
%%      list(prod(prod(t(Z()), t(Z())), list(prod(Z(), Z())))))
'res_fm_map2_drop'() ->
  {fun 'fm_map2_drop'/2, 'fm_map2_drop_cases'()}.

%% (t(Z()) -> (t(Z()) -> list(prod(Z(), Z()))))
'fm_map2_union'(_a@0, _b@1) ->
  'my_awesome_lib.fmap.ZM':'elements'('my_awesome_lib.fmap.ZM':'map2'
                                        (fun(_x@2, _y@3) ->
                                           case _x@2 of
                                             {'value', _x@4} ->
                                               case _y@3 of
                                                 {'value', _y@5} ->
                                                   {'value',
                                                    'erlang':'+'(_x@4, _y@5)};
                                                 'undefined' ->
                                                   {'value', _x@4}
                                               end;
                                             'undefined' ->
                                               _y@3
                                           end
                                         end, _a@0, _b@1)).

%% list(prod(prod(t(Z()), t(Z())), list(prod(Z(), Z()))))
'fm_map2_union_cases'() ->
  [{{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     {'Node',
      {'Node', 'Leaf', -3, 20, 'Leaf', 1},
      1,
      11,
      {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
      3}},
    [{-3, 40} | [{0, 5} | [{1, 21} | [{2, 2} | [{7, 60} | []]]]]]} |
   [{{{'Node',
       {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
       1,
       10,
       {'Node', 'Leaf', 7, 30, 'Leaf', 1},
       3},
      'Leaf'},
     [{-3, 20} | [{0, 5} | [{1, 10} | [{7, 30} | []]]]]} |
    [{{'Leaf',
       {'Node',
        {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
        1,
        10,
        {'Node', 'Leaf', 7, 30, 'Leaf', 1},
        3}},
      [{-3, 20} | [{0, 5} | [{1, 10} | [{7, 30} | []]]]]} |
     [{{{'Node',
         {'Node', 'Leaf', -3, 20, 'Leaf', 1},
         1,
         11,
         {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
         3},
        {'Node',
         {'Node', 'Leaf', -3, 20, 'Leaf', 1},
         1,
         11,
         {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
         3}},
       [{-3, 40} | [{1, 22} | [{2, 4} | [{7, 60} | []]]]]} |
      []]]]].

%% prod((t(Z()) -> (t(Z()) -> list(prod(Z(), Z())))),
%%      list(prod(prod(t(Z()), t(Z())), list(prod(Z(), Z())))))
'res_fm_map2_union'() ->
  {fun 'fm_map2_union'/2, 'fm_map2_union_cases'()}.

%% (t(Z()) -> list(prod(Z(), Z())))
'fm_fold'(_m@0) ->
  'my_awesome_lib.fmap.ZM':'fold'(fun(_k@1, _v@2, _acc@3) ->
                                    [{_k@1, _v@2} | _acc@3]
                                  end, _m@0, []).

%% list(prod(t(Z()), list(prod(Z(), Z()))))
'fm_fold_cases'() ->
  [{'Leaf', []} |
   [{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     [{7, 30} | [{1, 10} | [{0, 5} | [{-3, 20} | []]]]]} |
    [{{'Node',
       {'Node', 'Leaf', -3, 20, 'Leaf', 1},
       1,
       11,
       {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
       3},
      [{7, 30} | [{2, 2} | [{1, 11} | [{-3, 20} | []]]]]} |
     [{{'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2},
       [{1, 3} | [{-1, 3} | []]]} |
      []]]]].

%% prod((t(Z()) -> list(prod(Z(), Z()))),
%%      list(prod(t(Z()), list(prod(Z(), Z())))))
'res_fm_fold'() ->
  {fun 'fm_fold'/1, 'fm_fold_cases'()}.

%% (t(Z()) -> Z())
'fm_fold_sum'(_m@0) ->
  'my_awesome_lib.fmap.ZM':'fold'(fun(_k@1, _v@2, _acc@3) ->
                                    'erlang':'+'(_acc@3,
                                                 'erlang':'*'(_k@1, _v@2))
                                  end, _m@0, 0).

%% list(prod(t(Z()), Z()))
'fm_fold_sum_cases'() ->
  [{'Leaf', 0} |
   [{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     160} |
    [{{'Node',
       {'Node', 'Leaf', -3, 20, 'Leaf', 1},
       1,
       11,
       {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
       3},
      165} |
     [{{'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}, 0} | []]]]].

%% prod((t(Z()) -> Z()), list(prod(t(Z()), Z())))
'res_fm_fold_sum'() ->
  {fun 'fm_fold_sum'/1, 'fm_fold_sum_cases'()}.

%% (t(Z()) -> (t(Z()) -> bool()))
'fm_equal'(_a@0, _b@1) ->
  'my_awesome_lib.fmap.ZM':'equal'(fun 'erlang':'=:='/2, _a@0, _b@1).

%% list(prod(prod(t(Z()), t(Z())), bool()))
'fm_equal_cases'() ->
  [{{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     {'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3}},
    'true'} |
   [{{{'Node',
       {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
       1,
       10,
       {'Node', 'Leaf', 7, 30, 'Leaf', 1},
       3},
      {'Node',
       {'Node', 'Leaf', -3, 20, 'Leaf', 1},
       1,
       11,
       {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
       3}},
     'false'} |
    [{{'Leaf', 'Leaf'}, 'true'} |
     [{{{'Node',
         {'Node', 'Leaf', -3, 20, 'Leaf', 1},
         1,
         11,
         {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
         3},
        {'Node',
         {'Node', 'Leaf', -3, 20, 'Leaf', 1},
         1,
         11,
         {'Node', 'Leaf', 2, 2, {'Node', 'Leaf', 7, 30, 'Leaf', 1}, 2},
         3}},
       'true'} |
      [{{'Leaf',
         {'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}},
        'false'} |
       [{{{'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2},
          {'Node', {'Node', 'Leaf', -1, 3, 'Leaf', 1}, 1, 3, 'Leaf', 2}},
         'true'} |
        []]]]]]].

%% prod((t(Z()) -> (t(Z()) -> bool())),
%%      list(prod(prod(t(Z()), t(Z())), bool())))
'res_fm_equal'() ->
  {fun 'fm_equal'/2, 'fm_equal_cases'()}.

%% (t(Z()) -> (t(Z()) -> bool()))
'fm_equal_mod'(_a@0, _b@1) ->
  'my_awesome_lib.fmap.ZM':'equal'(fun(_x@2, _y@3) ->
                                     'erlang':'=:='('rocq_shim':'z_mod'
                                                      (_x@2, 10),
                                                    'rocq_shim':'z_mod'
                                                      (_y@3, 10))
                                   end, _a@0, _b@1).

%% list(prod(prod(t(Z()), t(Z())), bool()))
'fm_equal_mod_cases'() ->
  [{{{'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3},
     {'Node',
      {'Node', 'Leaf', -3, 20, {'Node', 'Leaf', 0, 5, 'Leaf', 1}, 2},
      1,
      10,
      {'Node', 'Leaf', 7, 30, 'Leaf', 1},
      3}},
    'true'} |
   [{{{'Node', 'Leaf', 1, 10, 'Leaf', 1}, {'Node', 'Leaf', 1, 20, 'Leaf', 1}},
     'true'} |
    [{{{'Node', 'Leaf', 1, 10, 'Leaf', 1}, {'Node', 'Leaf', 1, 21, 'Leaf', 1}},
      'false'} |
     [{{'Leaf', 'Leaf'}, 'true'} | []]]]].

%% prod((t(Z()) -> (t(Z()) -> bool())),
%%      list(prod(prod(t(Z()), t(Z())), bool())))
'res_fm_equal_mod'() ->
  {fun 'fm_equal_mod'/2, 'fm_equal_mod_cases'()}.

