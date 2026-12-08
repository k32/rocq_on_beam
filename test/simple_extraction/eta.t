  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR eta.v

  $ cat eta.gluerl
  -module('eta').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['t_local_eta'/1,
           't_plus0'/0,
           't_plus1'/1,
           't_plus2'/0,
           't_apply_var2'/3,
           't_apply_var1'/2,
           't_local_lam2'/1,
           't_local_lam1'/1
           ]).
  
  't_local_lam1'(_a@0) ->
    _f@1 = fun(_a@2) ->
             {'S', _a@2}
           end,
    _f@1(_f@1(_a@0)).
  
  't_local_lam2'(_a@0) ->
    _f@1 = fun(_a@2, _b@3) ->
             {'pair', _a@2, _b@3}
           end,
    _f@1(_f@1(_a@0, _a@0), _a@0).
  
  't_apply_var1'(_f@0, _x@1) ->
    _f@0(_f@0(_x@1)).
  
  't_apply_var2'(_f@0, _x@1, _y@2) ->
    _f@0(_f@0(_x@1, _y@2), _x@1).
  
  't_plus2'() ->
    fun 'Corelib.Init.Nat':'add'/2.
  
  't_plus1'(_a@0) ->
    fun(_eta@1) ->
      'Corelib.Init.Nat':'add'({'S', _a@0}, _eta@1)
    end.
  
  't_plus0'() ->
    fun 'Corelib.Init.Nat':'add'/2.
  
  't_local_eta'(_a@0) ->
    _fn@1 = fun(_x@2, _y@3) ->
              {'pair', _x@2, _y@3}
            end,
    fun(_eta@4) ->
      _fn@1(_fn@1(_a@0, _a@0), _eta@4)
    end.
  




























  $ unglue_erl eta.gluerl
  eta

Compile:

  $ erlc eta.erl
