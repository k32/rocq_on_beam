-module('my_awesome_lib.typeclasses').
-compile([no_auto_import, nowarn_unused_function]).
-export(['res_tc_concat'/0,
         'tc_concat_cases'/0,
         'tc_concat'/1,
         'res_tc_size_poly_prod'/0,
         'tc_size_poly_prod_cases'/0,
         'tc_size_poly_prod'/1,
         'res_tc_size_poly_bool'/0,
         'tc_size_poly_bool_cases'/0,
         'tc_size_poly_bool'/1,
         'res_tc_size_poly_nat'/0,
         'tc_size_poly_nat_cases'/0,
         'tc_size_poly_nat'/1,
         'res_tc_count'/0,
         'tc_count_cases'/0,
         'tc_count'/1,
         'res_tc_roundtrip'/0,
         'tc_roundtrip_cases'/0,
         'tc_roundtrip'/1,
         'res_tc_convert_z2n'/0,
         'tc_convert_z2n_cases'/0,
         'tc_convert_z2n'/1,
         'res_tc_convert_n2z'/0,
         'tc_convert_n2z_cases'/0,
         'tc_convert_n2z'/1,
         'res_tc_append_partial'/0,
         'tc_append_partial_cases'/0,
         'tc_append_partial'/2,
         'res_tc_append'/0,
         'tc_append_cases'/0,
         'tc_append'/2,
         'res_tc_map_size'/0,
         'tc_map_size_cases'/0,
         'tc_map_size'/1,
         'res_tc_size_prod'/0,
         'tc_size_prod_cases'/0,
         'tc_size_prod'/2,
         'res_tc_size_list'/0,
         'tc_size_list_cases'/0,
         'tc_size_list'/1,
         'res_tc_size_bool'/0,
         'tc_size_bool_cases'/0,
         'tc_size_bool'/1,
         'res_tc_size'/0,
         'tc_size_cases'/0,
         'tc_size'/1,
         'tc_size_poly'/2,
         'nat_counted'/0,
         'total'/1,
         'count'/2,
         'z2n'/1,
         'n2z'/1,
         'convert'/2,
         'list_sg'/2,
         'nat_sg'/2,
         'append'/3,
         'prod_size'/3,
         'prod_size_aux'/3,
         'list_size'/2,
         'list_size_aux'/2,
         'bool_size'/1,
         'bool_size_aux'/1,
         'nat_size'/1,
         'nat_size_aux'/1,
         'size'/2,
         'oracle'/2
         ]).

%% ((_1 -> _2) -> (list(_1) -> list(prod(_1, _2))))
'oracle'(_f@0, _args@1) ->
  'Corelib.Lists.ListDef':'map'(fun(_a@2) ->
                                  {_a@2, _f@0(_a@2)}
                                end, _args@1).

%% (Size(_1) -> (_1 -> nat()))
'size'(_Size@0, _eta@1) ->
  _Size@0(_eta@1).

%% (nat() -> nat())
'nat_size_aux'(_n@0) ->
  _n@0.

%% Size(nat())
'nat_size'(_eta@0) ->
  'nat_size_aux'(_eta@0).

%% (bool() -> nat())
'bool_size_aux'(_b@0) ->
  case _b@0 of
    'true' ->
      1;
    'false' ->
      0
  end.

%% Size(bool())
'bool_size'(_eta@0) ->
  'bool_size_aux'(_eta@0).

%% (Size(_1) -> (list(_1) -> nat()))
'list_size_aux'(_H@0, _l@1) ->
  'Stdlib.Lists.List':'fold_right'(fun(_x@2, _acc@3) ->
                                     'erlang':'+'(_H@0(_x@2), _acc@3)
                                   end, 0, _l@1).

%% (Size(_1) -> Size(list(_1)))
'list_size'(_eta@0, _eta@1) ->
  'list_size_aux'(_eta@0, _eta@1).

%% (Size(_1) -> (Size(_2) -> (prod(_1, _2) -> nat())))
'prod_size_aux'(_H@0, _H0@1, _p@2) ->
  'erlang':'*'(_H@0('Corelib.Init.Datatypes':'fst'(_p@2)),
               _H0@1('Corelib.Init.Datatypes':'snd'(_p@2))).

%% (Size(_1) -> (Size(_2) -> Size(prod(_1, _2))))
'prod_size'(_eta@0, _eta@1, _eta@2) ->
  'prod_size_aux'(_eta@0, _eta@1, _eta@2).

%% (Semigroup(_1) -> (_1 -> (_1 -> _1)))
'append'(_Semigroup@0, _eta@1, _eta@2) ->
  _Semigroup@0(_eta@1, _eta@2).

%% Semigroup(nat())
'nat_sg'(_eta@0, _eta@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'add'(_eta@0, _eta@1).

%% Semigroup(list(_1))
'list_sg'(_eta@0, _eta@1) ->
  'erlang':'++'(_eta@0, _eta@1).

%% (Convert(_1, _2) -> (_1 -> _2))
'convert'(_Convert@0, _eta@1) ->
  _Convert@0(_eta@1).

%% Convert(nat(), Z())
'n2z'(_eta@0) ->
  'rocq_shim':'nat_to_z'(_eta@0).

%% Convert(Z(), nat())
'z2n'(_eta@0) ->
  'rocq_shim':'z_to_nat'(_eta@0).

%% (Counted(_1) -> (_1 -> nat()))
'count'(_Counted@0, _eta@1) ->
  {'Build_Counted', _count@2, _dummy@3} = _Counted@0,
  _count@2(_eta@1).

%% (Counted(_1) -> nat())
'total'(_Counted@0) ->
  {'Build_Counted', _dummy@1, _total@2} = _Counted@0,
  _total@2.

%% Counted(nat())
'nat_counted'() ->
  {'Build_Counted', fun(_n@0) ->
                      _n@0
                    end, 100}.

%% (Size(_1) -> (list(_1) -> nat()))
'tc_size_poly'(_H@0, _l@1) ->
  'erlang':'+'('list_size'(_H@0, _l@1), 'erlang':'length'(_l@1)).

%% (nat() -> nat())
'tc_size'(_eta@0) ->
  'nat_size'(_eta@0).

%% list(prod(nat(), nat()))
'tc_size_cases'() ->
  [{0, 0} | [{7, 7} | [{1000, 1000} | []]]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_tc_size'() ->
  {fun 'tc_size'/1, 'tc_size_cases'()}.

%% (bool() -> nat())
'tc_size_bool'(_eta@0) ->
  'bool_size'(_eta@0).

%% list(prod(bool(), nat()))
'tc_size_bool_cases'() ->
  [{'true', 1} | [{'false', 0} | []]].

%% prod((bool() -> nat()), list(prod(bool(), nat())))
'res_tc_size_bool'() ->
  {fun 'tc_size_bool'/1, 'tc_size_bool_cases'()}.

%% (list(nat()) -> nat())
'tc_size_list'(_l@0) ->
  'list_size'(fun 'nat_size'/1, _l@0).

%% list(prod(list(nat()), nat()))
'tc_size_list_cases'() ->
  [{[], 0} | [{[1 | []], 1} | [{[1 | [2 | [3 | []]]], 6} | []]]].

%% prod((list(nat()) -> nat()), list(prod(list(nat()), nat())))
'res_tc_size_list'() ->
  {fun 'tc_size_list'/1, 'tc_size_list_cases'()}.

%% (bool() -> (list(nat()) -> nat()))
'tc_size_prod'(_b@0, _l@1) ->
  'prod_size'(fun 'bool_size'/1,
              fun(_eta@2) ->
                'list_size'(fun 'nat_size'/1, _eta@2)
              end, {_b@0, _l@1}).

%% list(prod(prod(bool(), list(nat())), nat()))
'tc_size_prod_cases'() ->
  [{{'true', [1 | [2 | []]]}, 3} |
   [{{'false', []}, 0} |
    [{{'true', []}, 0} | [{{'false', [4 | [5 | [6 | []]]]}, 0} | []]]]].

%% prod((bool() -> (list(nat()) -> nat())),
%%      list(prod(prod(bool(), list(nat())), nat())))
'res_tc_size_prod'() ->
  {fun 'tc_size_prod'/2, 'tc_size_prod_cases'()}.

%% (list(nat()) -> list(nat()))
'tc_map_size'(_l@0) ->
  'Corelib.Lists.ListDef':'map'(fun 'nat_size'/1, _l@0).

%% list(prod(list(nat()), list(nat())))
'tc_map_size_cases'() ->
  [{[1 | [2 | []]], [1 | [2 | []]]} |
   [{[], []} | [{[7 | []], [7 | []]} | []]]].

%% prod((list(nat()) -> list(nat())), list(prod(list(nat()), list(nat()))))
'res_tc_map_size'() ->
  {fun 'tc_map_size'/1, 'tc_map_size_cases'()}.

%% (list(nat()) -> (list(nat()) -> list(nat())))
'tc_append'(_eta@0, _eta@1) ->
  'list_sg'(_eta@0, _eta@1).

%% list(prod(prod(list(nat()), list(nat())), list(nat())))
'tc_append_cases'() ->
  [{{[1 | [2 | []]], [3 | []]}, [1 | [2 | [3 | []]]]} |
   [{{[], [1 | []]}, [1 | []]} | [{{[1 | []], []}, [1 | []]} | []]]].

%% prod((list(nat()) -> (list(nat()) -> list(nat()))),
%%      list(prod(prod(list(nat()), list(nat())), list(nat()))))
'res_tc_append'() ->
  {fun 'tc_append'/2, 'tc_append_cases'()}.

%% (nat() -> (list(nat()) -> list(nat())))
'tc_append_partial'(_k@0, _eta@1) ->
  'list_sg'([_k@0 | []], _eta@1).

%% list(prod(prod(nat(), list(nat())), list(nat())))
'tc_append_partial_cases'() ->
  [{{1, [5 | []]}, [1 | [5 | []]]} |
   [{{1, []}, [1 | []]} |
    [{{7, [7 | [8 | []]]}, [7 | [7 | [8 | []]]]} |
     [{{0, [0 | [0 | []]]}, [0 | [0 | [0 | []]]]} | []]]]].

%% prod((nat() -> (list(nat()) -> list(nat()))),
%%      list(prod(prod(nat(), list(nat())), list(nat()))))
'res_tc_append_partial'() ->
  {fun 'tc_append_partial'/2, 'tc_append_partial_cases'()}.

%% (nat() -> Z())
'tc_convert_n2z'(_eta@0) ->
  'n2z'(_eta@0).

%% list(prod(nat(), Z()))
'tc_convert_n2z_cases'() ->
  [{0, 0} | [{5, 5} | []]].

%% prod((nat() -> Z()), list(prod(nat(), Z())))
'res_tc_convert_n2z'() ->
  {fun 'tc_convert_n2z'/1, 'tc_convert_n2z_cases'()}.

%% (Z() -> nat())
'tc_convert_z2n'(_eta@0) ->
  'z2n'(_eta@0).

%% list(prod(Z(), nat()))
'tc_convert_z2n_cases'() ->
  [{0, 0} | [{-4, 0} | [{7, 7} | []]]].

%% prod((Z() -> nat()), list(prod(Z(), nat())))
'res_tc_convert_z2n'() ->
  {fun 'tc_convert_z2n'/1, 'tc_convert_z2n_cases'()}.

%% (nat() -> nat())
'tc_roundtrip'(_n@0) ->
  'z2n'('n2z'(_n@0)).

%% list(prod(nat(), nat()))
'tc_roundtrip_cases'() ->
  [{0, 0} | [{9, 9} | []]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_tc_roundtrip'() ->
  {fun 'tc_roundtrip'/1, 'tc_roundtrip_cases'()}.

%% (nat() -> nat())
'tc_count'(_n@0) ->
  'erlang':'+'(begin
                 {'Build_Counted', _count@1, _dummy@2} = 'nat_counted'(),
                 _count@1(_n@0)
               end,
               begin
                 {'Build_Counted', _dummy@3, _total@4} = 'nat_counted'(),
                 _total@4
               end).

%% list(prod(nat(), nat()))
'tc_count_cases'() ->
  [{3, 103} | [{0, 100} | []]].

%% prod((nat() -> nat()), list(prod(nat(), nat())))
'res_tc_count'() ->
  {fun 'tc_count'/1, 'tc_count_cases'()}.

%% (list(nat()) -> nat())
'tc_size_poly_nat'(_l@0) ->
  'tc_size_poly'(fun 'nat_size'/1, _l@0).

%% list(prod(list(nat()), nat()))
'tc_size_poly_nat_cases'() ->
  [{[1 | [2 | [3 | []]]], 9} | [{[], 0} | []]].

%% prod((list(nat()) -> nat()), list(prod(list(nat()), nat())))
'res_tc_size_poly_nat'() ->
  {fun 'tc_size_poly_nat'/1, 'tc_size_poly_nat_cases'()}.

%% (list(bool()) -> nat())
'tc_size_poly_bool'(_l@0) ->
  'tc_size_poly'(fun 'bool_size'/1, _l@0).

%% list(prod(list(bool()), nat()))
'tc_size_poly_bool_cases'() ->
  [{['true' | ['false' | []]], 3} | [{['true' | []], 2} | []]].

%% prod((list(bool()) -> nat()), list(prod(list(bool()), nat())))
'res_tc_size_poly_bool'() ->
  {fun 'tc_size_poly_bool'/1, 'tc_size_poly_bool_cases'()}.

%% (list(prod(nat(), nat())) -> nat())
'tc_size_poly_prod'(_l@0) ->
  'tc_size_poly'(fun(_eta@1) ->
                   'prod_size'(fun 'nat_size'/1, fun 'nat_size'/1, _eta@1)
                 end, _l@0).

%% list(prod(list(prod(nat(), nat())), nat()))
'tc_size_poly_prod_cases'() ->
  [{[{1, 2} | [{3, 4} | []]], 16} | [{[], 0} | []]].

%% prod((list(prod(nat(), nat())) -> nat()),
%%      list(prod(list(prod(nat(), nat())), nat())))
'res_tc_size_poly_prod'() ->
  {fun 'tc_size_poly_prod'/1, 'tc_size_poly_prod_cases'()}.

%% (list(list(nat())) -> list(nat()))
'tc_concat'(_l@0) ->
  'Stdlib.Lists.List':'fold_right'(fun 'list_sg'/2, [], _l@0).

%% list(prod(list(list(nat())), list(nat())))
'tc_concat_cases'() ->
  [{[[1 | []] | [[2 | [3 | []]] | []]], [1 | [2 | [3 | []]]]} |
   [{[], []} | [{[[] | [[1 | []] | []]], [1 | []]} | []]]].

%% prod((list(list(nat())) -> list(nat())),
%%      list(prod(list(list(nat())), list(nat()))))
'res_tc_concat'() ->
  {fun 'tc_concat'/1, 'tc_concat_cases'()}.

