-module('Corelib.Init.Logic').
-compile([no_auto_import, nowarn_unused_function]).
-export(['eq_ex2_rec_uncurried'/1,
         'eq_ex2_rect_uncurried'/1,
         'eq_ex2_rect_ex_intro2'/1,
         'eq_ex2_rect_ex_intro2_r'/1,
         'eq_ex2_rect_ex_intro2_l'/1,
         'eq_ex2_rec'/1,
         'eq_ex2_rect'/1,
         'ex2_rec'/1,
         'ex2_rect'/1,
         'eq_ex_rec_uncurried'/1,
         'eq_ex_rect_uncurried'/1,
         'eq_ex_rect_ex_intro'/1,
         'eq_ex_rect_ex_intro_r'/1,
         'eq_ex_rect_ex_intro_l'/1,
         'eq_ex_rec'/1,
         'eq_ex_rect'/1,
         'ex_rec'/1,
         'ex_rect'/1,
         'eq_rect_r'/3,
         'eq_rec_r'/3,
         'eq_rew_fwd_r_dep'/3,
         'eq_rew_r_dep'/3,
         'eq_rew_r'/3,
         'eq_rew_fwd_dep'/3,
         'eq_rew_dep'/3,
         'eq_rew'/3,
         'eq_rec'/3,
         'eq_rect'/3,
         'and_rec'/1,
         'and_rect'/1,
         'False_rec'/1,
         'False_rect'/1,
         'True_rec'/1,
         'True_rect'/1
         ]).

%% (_1 -> _1)
'True_rect'(_I@0) ->
  _I@0.

%% (_1 -> _1)
'True_rec'(_I@0) ->
  _I@0.

%% (`Tdummy -> _1)
'False_rect'(_dummy@0) ->
  'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>).

%% (`Tdummy -> _1)
'False_rec'(_dummy@0) ->
  'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>).

%% ((`Tdummy -> (`Tdummy -> _1)) -> _1)
'and_rect'(_conj@0) ->
  _conj@0('~ROCQ_PROP', '~ROCQ_PROP').

%% ((`Tdummy -> (`Tdummy -> _1)) -> _1)
'and_rec'(_conj@0) ->
  _conj@0('~ROCQ_PROP', '~ROCQ_PROP').

%% (_1 -> (_2 -> (_1 -> _2)))
'eq_rect'(_dummy@0, _eq_refl@1, _dummy@2) ->
  _eq_refl@1.

%% (_1 -> (_2 -> (_1 -> _2)))
'eq_rec'(_dummy@0, _eq_refl@1, _dummy@2) ->
  _eq_refl@1.

%% (_1 -> (_2 -> (_1 -> _2)))
'eq_rew'(_dummy@0, _eq_refl@1, _dummy@2) ->
  _eq_refl@1.

%% (_1 -> (_2 -> (_1 -> _2)))
'eq_rew_dep'(_dummy@0, _eq_refl@1, _dummy@2) ->
  _eq_refl@1.

%% (_1 -> (_1 -> (_2 -> _2)))
'eq_rew_fwd_dep'(_dummy@0, _dummy@1, _HC@2) ->
  _HC@2.

%% (_1 -> (_1 -> (_2 -> _2)))
'eq_rew_r'(_dummy@0, _dummy@1, _HC@2) ->
  _HC@2.

%% (_1 -> (_1 -> (_2 -> _2)))
'eq_rew_r_dep'(_dummy@0, _dummy@1, _HC@2) ->
  _HC@2.

%% (_1 -> (_1 -> (_2 -> _2)))
'eq_rew_fwd_r_dep'(_dummy@0, _dummy@1, _HC@2) ->
  _HC@2.

%% (_1 -> (_2 -> (_1 -> _2)))
'eq_rec_r'(_dummy@0, _H@1, _dummy@2) ->
  _H@1.

%% (_1 -> (_2 -> (_1 -> _2)))
'eq_rect_r'(_dummy@0, _H@1, _dummy@2) ->
  _H@1.

%% ((`Tdummy -> (`Tdummy -> _1)) -> _1)
'ex_rect'(_f@0) ->
  _f@0('~ROCQ_PROP', '~ROCQ_PROP').

%% ((`Tdummy -> (`Tdummy -> _1)) -> _1)
'ex_rec'(_f@0) ->
  _f@0('~ROCQ_PROP', '~ROCQ_PROP').

%% ((`Tdummy -> (`Tdummy -> _1)) -> _1)
'eq_ex_rect'(_f@0) ->
  _f@0('~ROCQ_PROP', '~ROCQ_PROP').

%% ((`Tdummy -> (`Tdummy -> _1)) -> _1)
'eq_ex_rec'(_eta@0) ->
  'eq_ex_rect'(_eta@0).

%% ((`Tdummy -> (`Tdummy -> _1)) -> _1)
'eq_ex_rect_ex_intro_l'(_eta@0) ->
  'eq_ex_rect'(_eta@0).

%% ((`Tdummy -> (`Tdummy -> _1)) -> _1)
'eq_ex_rect_ex_intro_r'(_eta@0) ->
  'eq_ex_rect'(_eta@0).

%% ((`Tdummy -> (`Tdummy -> _1)) -> _1)
'eq_ex_rect_ex_intro'(_eta@0) ->
  'eq_ex_rect'(_eta@0).

%% ((`Tdummy -> _1) -> _1)
'eq_ex_rect_uncurried'(_f@0) ->
  'eq_ex_rect'(fun(_dummy@1, _dummy@2) ->
                 _f@0('~ROCQ_PROP')
               end).

%% ((`Tdummy -> _1) -> _1)
'eq_ex_rec_uncurried'(_eta@0) ->
  'eq_ex_rect_uncurried'(_eta@0).

%% ((`Tdummy -> (`Tdummy -> (`Tdummy -> _1))) -> _1)
'ex2_rect'(_f@0) ->
  _f@0('~ROCQ_PROP', '~ROCQ_PROP', '~ROCQ_PROP').

%% ((`Tdummy -> (`Tdummy -> (`Tdummy -> _1))) -> _1)
'ex2_rec'(_f@0) ->
  _f@0('~ROCQ_PROP', '~ROCQ_PROP', '~ROCQ_PROP').

%% ((`Tdummy -> (`Tdummy -> (`Tdummy -> _1))) -> _1)
'eq_ex2_rect'(_f@0) ->
  _f@0('~ROCQ_PROP', '~ROCQ_PROP', '~ROCQ_PROP').

%% ((`Tdummy -> (`Tdummy -> (`Tdummy -> _1))) -> _1)
'eq_ex2_rec'(_eta@0) ->
  'eq_ex2_rect'(_eta@0).

%% ((`Tdummy -> (`Tdummy -> (`Tdummy -> _1))) -> _1)
'eq_ex2_rect_ex_intro2_l'(_eta@0) ->
  'eq_ex2_rect'(_eta@0).

%% ((`Tdummy -> (`Tdummy -> (`Tdummy -> _1))) -> _1)
'eq_ex2_rect_ex_intro2_r'(_eta@0) ->
  'eq_ex2_rect'(_eta@0).

%% ((`Tdummy -> (`Tdummy -> (`Tdummy -> _1))) -> _1)
'eq_ex2_rect_ex_intro2'(_eta@0) ->
  'eq_ex2_rect'(_eta@0).

%% ((`Tdummy -> _1) -> _1)
'eq_ex2_rect_uncurried'(_f@0) ->
  'eq_ex2_rect'(fun(_dummy@1, _dummy@2, _dummy@3) ->
                  _f@0('~ROCQ_PROP')
                end).

%% ((`Tdummy -> _1) -> _1)
'eq_ex2_rec_uncurried'(_eta@0) ->
  'eq_ex2_rect_uncurried'(_eta@0).

