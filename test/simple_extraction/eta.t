  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR eta.v

  $ cat eta.gluerl
  -module('eta').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['t_local_eta'/2,
           't_plus0'/2,
           't_plus1'/2,
           't_plus2'/2,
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
  
  't_plus2'(_eta@0, _eta@1) ->
    (fun 'Corelib.Init.Nat':'add'/2)(_eta@0, _eta@1).
  
  't_plus1'(_a@0, _eta@1) ->
    (fun(_eta@2) ->
       'Corelib.Init.Nat':'add'({'S', _a@0}, _eta@2)
     end)(_eta@1).
  
  't_plus0'(_eta@0, _eta@1) ->
    (fun 'Corelib.Init.Nat':'add'/2)(_eta@0, _eta@1).
  
  't_local_eta'(_a@0, _eta@1) ->
    (begin
       _fn@2 = fun(_x@3, _y@4) ->
                 {'pair', _x@3, _y@4}
               end,
       fun(_eta@5) ->
         _fn@2(_fn@2(_a@0, _a@0), _eta@5)
       end
     end)(_eta@1).
  




























  $ unglue_erl eta.gluerl
  eta

Compile:

  $ erlc eta.erl
