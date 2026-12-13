-module('Corelib.Init.Specif').
-compile([no_auto_import, nowarn_unused_function]).
-export(['absurd_set'/1,
         'except'/1,
         'error'/0,
         'value'/1,
         'dependent_choice'/3,
         'bool_choice'/2,
         'Choice2'/1,
         'Choice'/1,
         'sumor_rec'/3,
         'sumor_rect'/3,
         'sumbool_rec'/3,
         'sumbool_rect'/3,
         'eq_sig2_rec_uncurried'/3,
         'eq_sig2_rect_uncurried'/3,
         'eq_sig2_rect_exist2'/3,
         'eq_sig2_rect_exist2_r'/3,
         'eq_sig2_rect_exist2_l'/3,
         'eq_sig2_rec'/3,
         'eq_sig2_rect'/3,
         'eq_sigT2_rec_uncurried'/3,
         'eq_sigT2_rect_uncurried'/3,
         'eq_sigT2_rect_existT2'/7,
         'eq_sigT2_rect_existT2_r'/5,
         'eq_sigT2_rect_existT2_l'/5,
         'eq_sigT2_rec'/3,
         'eq_sigT2_rect'/3,
         'eq_sig_rec_uncurried'/3,
         'eq_sig_rect_uncurried'/3,
         'eq_sig_rect_exist'/3,
         'eq_sig_rect_exist_r'/3,
         'eq_sig_rect_exist_l'/3,
         'eq_sig_rec'/3,
         'eq_sig_rect'/3,
         'eq_sigT_rec_uncurried'/3,
         'eq_sigT_rect_uncurried'/3,
         'eq_sigT_rect_existT'/5,
         'eq_sigT_rect_existT_r'/4,
         'eq_sigT_rect_existT_l'/4,
         'eq_sigT_rec'/3,
         'eq_sigT_rect'/3,
         'prod_of_sigT'/1,
         'sigT_of_prod'/1,
         'sigT2_of_sig2'/1,
         'sig2_of_sigT2'/1,
         'sigT_of_sig'/1,
         'sig_of_sigT'/1,
         'projT3'/1,
         'sigT_of_sigT2'/1,
         'projT2'/1,
         'projT1'/1,
         'sig_of_sig2'/1,
         'proj1_sig'/1,
         'sigT2_rec'/2,
         'sigT2_rect'/2,
         'sigT_rec'/2,
         'sigT_rect'/2,
         'sig2_rec'/2,
         'sig2_rect'/2,
         'sig_rec'/2,
         'sig_rect'/2
         ]).

'sig_rect'(_exist@0, _s@1) ->
  _exist@0(_s@1, '~ROCQ_PROP').

'sig_rec'(_exist@0, _s@1) ->
  _exist@0(_s@1, '~ROCQ_PROP').

'sig2_rect'(_exist2@0, _s@1) ->
  _exist2@0(_s@1, '~ROCQ_PROP', '~ROCQ_PROP').

'sig2_rec'(_exist2@0, _s@1) ->
  _exist2@0(_s@1, '~ROCQ_PROP', '~ROCQ_PROP').

'sigT_rect'(_existT@0, _s@1) ->
  {'existT', _x@2, _p@3} = _s@1,
  _existT@0(_x@2, _p@3).

'sigT_rec'(_existT@0, _s@1) ->
  {'existT', _x@2, _p@3} = _s@1,
  _existT@0(_x@2, _p@3).

'sigT2_rect'(_existT2@0, _s@1) ->
  {'existT2', _x@2, _p@3, _q@4} = _s@1,
  _existT2@0(_x@2, _p@3, _q@4).

'sigT2_rec'(_existT2@0, _s@1) ->
  {'existT2', _x@2, _p@3, _q@4} = _s@1,
  _existT2@0(_x@2, _p@3, _q@4).

'proj1_sig'(_e@0) ->
  _e@0.

'sig_of_sig2'(_X@0) ->
  _X@0.

'projT1'(_x@0) ->
  {'existT', _a@1, _@2} = _x@0,
  _a@1.

'projT2'(_x@0) ->
  {'existT', _@1, _h@2} = _x@0,
  _h@2.

'sigT_of_sigT2'(_X@0) ->
  {'existT',
   begin
     {'existT2', _a@1, _@2, _@3} = _X@0,
     _a@1
   end,
   begin
     {'existT2', _@4, _p@5, _@6} = _X@0,
     _p@5
   end}.

'projT3'(_e@0) ->
  {'existT2', _@1, _@2, _c@3} = _e@0,
  _c@3.

'sig_of_sigT'(_eta@0) ->
  (fun 'projT1'/1)(_eta@0).

'sigT_of_sig'(_X@0) ->
  {'existT', _X@0, '~ROCQ_PROP'}.

'sig2_of_sigT2'(_X@0) ->
  'projT1'('sigT_of_sigT2'(_X@0)).

'sigT2_of_sig2'(_X@0) ->
  {'existT2', 'sig_of_sig2'(_X@0), '~ROCQ_PROP', '~ROCQ_PROP'}.

'sigT_of_prod'(_p@0) ->
  {'existT',
   'Corelib.Init.Datatypes':'fst'(_p@0),
   'Corelib.Init.Datatypes':'snd'(_p@0)}.

'prod_of_sigT'(_s@0) ->
  {'projT1'(_s@0), 'projT2'(_s@0)}.

'eq_sigT_rect'(_@0, _@1, _f@2) ->
  _f@2('~ROCQ_PROP', '~ROCQ_PROP').

'eq_sigT_rec'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sigT_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sigT_rect_existT_l'(_u1@0, _u2@1, _v@2, _f@3) ->
  'eq_sigT_rect'({'existT', _u1@0, _u2@1}, _v@2, _f@3).

'eq_sigT_rect_existT_r'(_u@0, _v1@1, _v2@2, _f@3) ->
  'eq_sigT_rect'(_u@0, {'existT', _v1@1, _v2@2}, _f@3).

'eq_sigT_rect_existT'(_u1@0, _u2@1, _v1@2, _v2@3, _f@4) ->
  'eq_sigT_rect'({'existT', _u1@0, _u2@1}, {'existT', _v1@2, _v2@3}, _f@4).

'eq_sigT_rect_uncurried'(_u@0, _v@1, _f@2) ->
  'eq_sigT_rect'(_u@0, _v@1, fun(_@3, _@4) ->
                               _f@2('~ROCQ_PROP')
                             end).

'eq_sigT_rec_uncurried'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sigT_rect_uncurried'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig_rect'(_@0, _@1, _f@2) ->
  _f@2('~ROCQ_PROP', '~ROCQ_PROP').

'eq_sig_rec'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig_rect_exist_l'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig_rect_exist_r'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig_rect_exist'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig_rect_uncurried'(_u@0, _v@1, _f@2) ->
  'eq_sig_rect'(_u@0, _v@1, fun(_@3, _@4) ->
                              _f@2('~ROCQ_PROP')
                            end).

'eq_sig_rec_uncurried'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig_rect_uncurried'/3)(_eta@0, _eta@1, _eta@2).

'eq_sigT2_rect'(_@0, _@1, _f@2) ->
  _f@2('~ROCQ_PROP', '~ROCQ_PROP', '~ROCQ_PROP').

'eq_sigT2_rec'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sigT2_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sigT2_rect_existT2_l'(_u1@0, _u2@1, _u3@2, _v@3, _f@4) ->
  'eq_sigT2_rect'({'existT2', _u1@0, _u2@1, _u3@2}, _v@3, _f@4).

'eq_sigT2_rect_existT2_r'(_u@0, _v1@1, _v2@2, _v3@3, _f@4) ->
  'eq_sigT2_rect'(_u@0, {'existT2', _v1@1, _v2@2, _v3@3}, _f@4).

'eq_sigT2_rect_existT2'(_u1@0, _u2@1, _u3@2, _v1@3, _v2@4, _v3@5, _f@6) ->
  'eq_sigT2_rect'({'existT2', _u1@0, _u2@1, _u3@2},
                  {'existT2', _v1@3, _v2@4, _v3@5}, _f@6).

'eq_sigT2_rect_uncurried'(_u@0, _v@1, _f@2) ->
  'eq_sigT2_rect'(_u@0, _v@1, fun(_@3, _@4, _@5) ->
                                _f@2('~ROCQ_PROP')
                              end).

'eq_sigT2_rec_uncurried'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sigT2_rect_uncurried'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig2_rect'(_@0, _@1, _f@2) ->
  _f@2('~ROCQ_PROP', '~ROCQ_PROP', '~ROCQ_PROP').

'eq_sig2_rec'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig2_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig2_rect_exist2_l'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig2_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig2_rect_exist2_r'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig2_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig2_rect_exist2'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig2_rect'/3)(_eta@0, _eta@1, _eta@2).

'eq_sig2_rect_uncurried'(_u@0, _v@1, _f@2) ->
  'eq_sig2_rect'(_u@0, _v@1, fun(_@3, _@4, _@5) ->
                               _f@2('~ROCQ_PROP')
                             end).

'eq_sig2_rec_uncurried'(_eta@0, _eta@1, _eta@2) ->
  (fun 'eq_sig2_rect_uncurried'/3)(_eta@0, _eta@1, _eta@2).

'sumbool_rect'(_left@0, _right@1, _s@2) ->
  case _s@2 of
    'true' ->
      _left@0('~ROCQ_PROP');
    'false' ->
      _right@1('~ROCQ_PROP')
  end.

'sumbool_rec'(_left@0, _right@1, _s@2) ->
  case _s@2 of
    'true' ->
      _left@0('~ROCQ_PROP');
    'false' ->
      _right@1('~ROCQ_PROP')
  end.

'sumor_rect'(_inleft@0, _inright@1, _s@2) ->
  case _s@2 of
    {'inleft', _a@3} ->
      _inleft@0(_a@3);
    'inright' ->
      _inright@1('~ROCQ_PROP')
  end.

'sumor_rec'(_inleft@0, _inright@1, _s@2) ->
  case _s@2 of
    {'inleft', _a@3} ->
      _inleft@0(_a@3);
    'inright' ->
      _inright@1('~ROCQ_PROP')
  end.

'Choice'(_H@0) ->
  _H@0.

'Choice2'(_H@0) ->
  {'existT',
   fun(_z@1) ->
     'projT1'(_H@0(_z@1))
   end,
   fun(_z@2) ->
     _s@3 = _H@0(_z@2),
     {'existT', _@4, _r@5} = _s@3,
     _r@5
   end}.

'bool_choice'(_H@0, _z@1) ->
  case _H@0(_z@1) of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

'dependent_choice'(_H@0, _x0@1, _n@2) ->
  case _n@2 of
    0 ->
      _x0@1;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _@3 = _S@4 - 1,
      _H@0('dependent_choice'(_H@0, _x0@1, _@3))
  end.

'value'(_x@0) ->
  {'value', _x@0}.

'error'() ->
  'undefined'.

'except'(_@0) ->
  'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>).

'absurd_set'(_@0) ->
  'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>).

