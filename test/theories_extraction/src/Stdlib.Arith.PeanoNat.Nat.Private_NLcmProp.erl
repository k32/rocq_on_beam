-module('Stdlib.Arith.PeanoNat.Nat.Private_NLcmProp').
-compile([no_auto_import, nowarn_unused_function]).
-export(['lcm'/2]).

%% (nat() -> (nat() -> nat()))
'lcm'(_a@0, _b@1) ->
  'Stdlib.Arith.PeanoNat.Nat':'mul'(_a@0,
                                    'Stdlib.Arith.PeanoNat.Nat':'div'
                                      (_b@1,
                                       'Stdlib.Arith.PeanoNat.Nat':'gcd'
                                         (_a@0, _b@1))).

