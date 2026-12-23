-module('Stdlib.Arith.PeanoNat.Nat.Private_Dec').
-compile([no_auto_import, nowarn_unused_function]).
-export(['min_dec'/2,
         'min_case'/5,
         'min_case_strong'/5,
         'max_dec'/2,
         'max_case'/5,
         'max_case_strong'/5
         ]).

%% (nat() -> (nat() -> ((nat() -> (nat() -> (`Tdummy -> (_1 -> _1)))) -> 
%%                      ((`Tdummy -> _1) -> ((`Tdummy -> _1) -> _1)))))
'max_case_strong'(_n@0, _m@1, _Compat@2, _Hl@3, _Hr@4) ->
  _c@5 = 'Corelib.Init.Datatypes':'CompSpec2Type'(_n@0, _m@1,
                                                  'Stdlib.Arith.PeanoNat.Nat':'compare'
                                                    (_n@0, _m@1)),
  case _c@5 of
    'CompGtT' ->
      _Compat@2(_n@0, 'Stdlib.Arith.PeanoNat.Nat':'max'(_n@0, _m@1),
                '~ROCQ_PROP', _Hl@3('~ROCQ_PROP'));
    _ ->
      _Compat@2(_m@1, 'Stdlib.Arith.PeanoNat.Nat':'max'(_n@0, _m@1),
                '~ROCQ_PROP', _Hr@4('~ROCQ_PROP'))
  end.

%% (nat() -> (nat() -> ((nat() -> (nat() -> (`Tdummy -> (_1 -> _1)))) -> 
%%                      (_1 -> (_1 -> _1)))))
'max_case'(_n@0, _m@1, _x@2, _x@3, _x@4) ->
  'max_case_strong'(_n@0, _m@1, _x@2, fun(_@5) ->
                                        _x@3
                                      end, fun(_@6) ->
                                             _x@4
                                           end).

%% (nat() -> (nat() -> sumbool()))
'max_dec'(_n@0, _m@1) ->
  'max_case'(_n@0, _m@1, fun(_@2, _@3, _@4, _H0@5) ->
                           _H0@5
                         end,
             'true', 'false').

%% (nat() -> (nat() -> ((nat() -> (nat() -> (`Tdummy -> (_1 -> _1)))) -> 
%%                      ((`Tdummy -> _1) -> ((`Tdummy -> _1) -> _1)))))
'min_case_strong'(_n@0, _m@1, _Compat@2, _Hl@3, _Hr@4) ->
  _c@5 = 'Corelib.Init.Datatypes':'CompSpec2Type'(_n@0, _m@1,
                                                  'Stdlib.Arith.PeanoNat.Nat':'compare'
                                                    (_n@0, _m@1)),
  case _c@5 of
    'CompGtT' ->
      _Compat@2(_m@1, 'Stdlib.Arith.PeanoNat.Nat':'min'(_n@0, _m@1),
                '~ROCQ_PROP', _Hr@4('~ROCQ_PROP'));
    _ ->
      _Compat@2(_n@0, 'Stdlib.Arith.PeanoNat.Nat':'min'(_n@0, _m@1),
                '~ROCQ_PROP', _Hl@3('~ROCQ_PROP'))
  end.

%% (nat() -> (nat() -> ((nat() -> (nat() -> (`Tdummy -> (_1 -> _1)))) -> 
%%                      (_1 -> (_1 -> _1)))))
'min_case'(_n@0, _m@1, _x@2, _x@3, _x@4) ->
  'min_case_strong'(_n@0, _m@1, _x@2, fun(_@5) ->
                                        _x@3
                                      end, fun(_@6) ->
                                             _x@4
                                           end).

%% (nat() -> (nat() -> sumbool()))
'min_dec'(_n@0, _m@1) ->
  'min_case'(_n@0, _m@1, fun(_@2, _@3, _@4, _H0@5) ->
                           _H0@5
                         end,
             'true', 'false').

