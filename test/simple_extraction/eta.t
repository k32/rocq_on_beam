Extract:

  $ rocq compile -I $TESTDIR eta.v

  $ cat eta.gluerl
  -module('eta').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['one'/0,
           'zero'/0,
           't_bound_by_case2'/2,
           't_bound_by_case1'/1,
           't_local_eta'/2,
           't_let_match'/2,
           't_let_chain'/3,
           'add3'/3,
           't_plus0'/2,
           't_plus1'/2,
           't_plus2'/2,
           't_apply_var2'/3,
           't_apply_var1'/2,
           't_local_lam2'/1,
           't_local_lam1'/1
           ]).
  
  %% (nat() -> nat())
  't_local_lam1'(_a@0) ->
    _f@1 = fun(_a@2) ->
             {'S', _a@2}
           end,
    _f@1(_f@1(_a@0)).
  
  %% (nat() -> prod(prod(nat(), nat()), nat()))
  't_local_lam2'(_a@0) ->
    _f@1 = fun(_a@2, _b@3) ->
             {'pair', _a@2, _b@3}
           end,
    _f@1(_f@1(_a@0, _a@0), _a@0).
  
  %% ((_1 -> _1) -> (_1 -> _1))
  't_apply_var1'(_f@0, _x@1) ->
    _f@0(_f@0(_x@1)).
  
  %% ((nat() -> (nat() -> nat())) -> (nat() -> (nat() -> nat())))
  't_apply_var2'(_f@0, _x@1, _y@2) ->
    _f@0(_f@0(_x@1, _y@2), _x@1).
  
  %% (nat() -> (nat() -> nat()))
  't_plus2'(_eta@0, _eta@1) ->
    'Corelib.Init.Nat':'add'(_eta@0, _eta@1).
  
  %% (nat() -> (nat() -> nat()))
  't_plus1'(_a@0, _eta@1) ->
    'Corelib.Init.Nat':'add'({'S', _a@0}, _eta@1).
  
  %% (nat() -> (nat() -> nat()))
  't_plus0'(_eta@0, _eta@1) ->
    'Corelib.Init.Nat':'add'(_eta@0, _eta@1).
  
  %% (nat() -> (nat() -> (nat() -> nat())))
  'add3'(_a@0, _b@1, _c@2) ->
    'Corelib.Init.Nat':'add'('Corelib.Init.Nat':'add'(_a@0, _b@1), _c@2).
  
  %% (nat() -> (nat() -> (nat() -> prod((nat() -> nat()), nat()))))
  't_let_chain'(_a@0, _b@1, _c@2) ->
    _f@3 = fun(_eta@4, _eta@5) ->
             'add3'(_a@0, _eta@4, _eta@5)
           end,
    {'pair', fun(_eta@6) ->
               _f@3(_b@1, _eta@6)
             end, _f@3(_b@1, _c@2)}.
  
  %% (bool() -> (nat() -> prod((nat() -> nat()), nat())))
  't_let_match'(_b@0, _a@1) ->
    _f@2 = case _b@0 of
             'true' ->
               fun(_eta@3, _eta@4) ->
                 'add3'(_a@1, _eta@3, _eta@4)
               end;
             'false' ->
               fun(_dummy@5, _dummy@6) ->
                 _a@1
               end
           end,
    {'pair',
     fun(_eta@7) ->
       _f@2({'S', 'O'}, _eta@7)
     end,
     _f@2({'S', 'O'}, {'S', {'S', 'O'}})}.
  
  %% (nat() -> (_1 -> prod(prod(nat(), nat()), _1)))
  't_local_eta'(_a@0, _eta@1) ->
    _fn@2 = fun(_x@3, _y@4) ->
              {'pair', _x@3, _y@4}
            end,
    _fn@2(_fn@2(_a@0, _a@0), _eta@1).
  
  %% (my_ind(nat()) -> prod((nat() -> bool()), bool()))
  't_bound_by_case1'(_a@0) ->
    case _a@0 of
      {'case1', _f@1} ->
        {'pair', fun(_eta@2) ->
                   _f@1('O', _eta@2)
                 end, _f@1('O', 'O')};
      {'case2', _f@3} ->
        {'pair', fun(_eta@4) ->
                   _f@3('O', 'O', _eta@4)
                 end, _f@3('O', 'O', 'O')}
    end.
  
  %% (my_ind(_1) -> (_1 -> prod((nat() -> bool()), (_1 -> (nat() -> bool())))))
  't_bound_by_case2'(_a@0, _b@1) ->
    case _a@0 of
      {'case1', _f@2} ->
        {'pair', fun(_eta@3) ->
                   _f@2(_b@1, _eta@3)
                 end, _f@2};
      {'case2', _f@4} ->
        {'pair',
         fun(_eta@5) ->
           _f@4(_b@1, _b@1, _eta@5)
         end,
         fun(_eta@6, _eta@7) ->
           _f@4(_b@1, _eta@6, _eta@7)
         end}
    end.
  
  %% nat()
  'zero'() ->
    'O'.
  
  %% nat()
  'one'() ->
    {'S', 'zero'()}.
  


























































  $ unglue_erl eta.gluerl
  eta

Compile:

  $ erlc eta.erl eta_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(eta_tests), erlang:halt()."
    All 8 tests passed.
