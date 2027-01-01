-module('Corelib.Init.Datatypes').
-compile([no_auto_import, nowarn_unused_function]).
-export(['id'/1,
         'CompSpec2Type'/3,
         'CompareSpec2Type'/1,
         'CompareSpecT_rec'/5,
         'CompareSpecT_rect'/5,
         'CompOpp'/1,
         'comparison_rec'/4,
         'comparison_rect'/4,
         'list_rec'/3,
         'list_rect'/3,
         'uncurry'/2,
         'curry'/3,
         'snd'/1,
         'fst'/1,
         'prod_rec'/2,
         'prod_rect'/2,
         'result_rec'/3,
         'result_rect'/3,
         'sum_rec'/3,
         'sum_rect'/3,
         'option_map'/2,
         'option_rec'/3,
         'option_rect'/3,
         'nat_rec'/3,
         'nat_rect'/3,
         'eq_true_rect_r'/2,
         'eq_true_rec_r'/2,
         'eq_true_rew_r'/2,
         'eq_true_rew_fwd_dep'/2,
         'eq_true_rew_dep'/2,
         'eq_true_rew'/2,
         'eq_true_rec'/2,
         'eq_true_rect'/2,
         'implb'/2,
         'reflect_rec'/4,
         'reflect_rect'/4,
         'bool_rec'/3,
         'bool_rect'/3,
         'unit_rec'/2,
         'unit_rect'/2,
         'Empty_set_rec'/1,
         'Empty_set_rect'/1
         ]).

%% (Empty_set() -> _1)
'Empty_set_rect'(_dummy@0) ->
  'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>).

%% (Empty_set() -> _1)
'Empty_set_rec'(_dummy@0) ->
  'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>).

%% (_1 -> (unit() -> _1))
'unit_rect'(_tt@0, _dummy@1) ->
  _tt@0.

%% (_1 -> (unit() -> _1))
'unit_rec'(_tt@0, _dummy@1) ->
  _tt@0.

%% (_1 -> (_1 -> (bool() -> _1)))
'bool_rect'(_true@0, _false@1, _b@2) ->
  case _b@2 of
    'true' ->
      _true@0;
    'false' ->
      _false@1
  end.

%% (_1 -> (_1 -> (bool() -> _1)))
'bool_rec'(_true@0, _false@1, _b@2) ->
  case _b@2 of
    'true' ->
      _true@0;
    'false' ->
      _false@1
  end.

%% ((`Tdummy -> _1) -> ((`Tdummy -> _1) -> (bool() -> (reflect() -> _1))))
'reflect_rect'(_ReflectT@0, _ReflectF@1, _dummy@2, _r@3) ->
  case _r@3 of
    'ReflectT' ->
      _ReflectT@0('~ROCQ_PROP');
    'ReflectF' ->
      _ReflectF@1('~ROCQ_PROP')
  end.

%% ((`Tdummy -> _1) -> ((`Tdummy -> _1) -> (bool() -> (reflect() -> _1))))
'reflect_rec'(_ReflectT@0, _ReflectF@1, _dummy@2, _r@3) ->
  case _r@3 of
    'ReflectT' ->
      _ReflectT@0('~ROCQ_PROP');
    'ReflectF' ->
      _ReflectF@1('~ROCQ_PROP')
  end.

%% (bool() -> (bool() -> bool()))
'implb'(_b1@0, _b2@1) ->
  case _b1@0 of
    'true' ->
      _b2@1;
    'false' ->
      'true'
  end.

%% (_1 -> (bool() -> _1))
'eq_true_rect'(_is_eq_true@0, _dummy@1) ->
  _is_eq_true@0.

%% (_1 -> (bool() -> _1))
'eq_true_rec'(_is_eq_true@0, _dummy@1) ->
  _is_eq_true@0.

%% (_1 -> (bool() -> _1))
'eq_true_rew'(_is_eq_true@0, _dummy@1) ->
  _is_eq_true@0.

%% (_1 -> (bool() -> _1))
'eq_true_rew_dep'(_is_eq_true@0, _dummy@1) ->
  _is_eq_true@0.

%% (bool() -> (_1 -> _1))
'eq_true_rew_fwd_dep'(_dummy@0, _HC@1) ->
  _HC@1.

%% (bool() -> (_1 -> _1))
'eq_true_rew_r'(_dummy@0, _HC@1) ->
  _HC@1.

%% (bool() -> (_1 -> _1))
'eq_true_rec_r'(_dummy@0, _H@1) ->
  _H@1.

%% (bool() -> (_1 -> _1))
'eq_true_rect_r'(_dummy@0, _H@1) ->
  _H@1.

%% (_1 -> ((nat() -> (_1 -> _1)) -> (nat() -> _1)))
'nat_rect'(_O@0, _S@1, _n@2) ->
  case _n@2 of
    0 ->
      _O@0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@3 = _S@4 - 1,
      _S@1(_n0@3, 'nat_rect'(_O@0, _S@1, _n0@3))
  end.

%% (_1 -> ((nat() -> (_1 -> _1)) -> (nat() -> _1)))
'nat_rec'(_O@0, _S@1, _n@2) ->
  case _n@2 of
    0 ->
      _O@0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _n0@3 = _S@4 - 1,
      _S@1(_n0@3, 'nat_rec'(_O@0, _S@1, _n0@3))
  end.

%% ((_1 -> _2) -> (_2 -> (option(_1) -> _2)))
'option_rect'(_Some@0, _None@1, _o@2) ->
  case _o@2 of
    {'value', _a@3} ->
      _Some@0(_a@3);
    'undefined' ->
      _None@1
  end.

%% ((_1 -> _2) -> (_2 -> (option(_1) -> _2)))
'option_rec'(_Some@0, _None@1, _o@2) ->
  case _o@2 of
    {'value', _a@3} ->
      _Some@0(_a@3);
    'undefined' ->
      _None@1
  end.

%% ((_1 -> _2) -> (option(_1) -> option(_2)))
'option_map'(_f@0, _o@1) ->
  case _o@1 of
    {'value', _a@2} ->
      {'value', _f@0(_a@2)};
    'undefined' ->
      'undefined'
  end.

%% ((_1 -> _3) -> ((_2 -> _3) -> (sum(_1, _2) -> _3)))
'sum_rect'(_inl@0, _inr@1, _s@2) ->
  case _s@2 of
    {'inl', _a@3} ->
      _inl@0(_a@3);
    {'inr', _b@4} ->
      _inr@1(_b@4)
  end.

%% ((_1 -> _3) -> ((_2 -> _3) -> (sum(_1, _2) -> _3)))
'sum_rec'(_inl@0, _inr@1, _s@2) ->
  case _s@2 of
    {'inl', _a@3} ->
      _inl@0(_a@3);
    {'inr', _b@4} ->
      _inr@1(_b@4)
  end.

%% ((_1 -> _3) -> ((_2 -> _3) -> (result(_1, _2) -> _3)))
'result_rect'(_Ok@0, _Error@1, _r@2) ->
  case _r@2 of
    {'ok', _a@3} ->
      _Ok@0(_a@3);
    {'error', _e@4} ->
      _Error@1(_e@4)
  end.

%% ((_1 -> _3) -> ((_2 -> _3) -> (result(_1, _2) -> _3)))
'result_rec'(_Ok@0, _Error@1, _r@2) ->
  case _r@2 of
    {'ok', _a@3} ->
      _Ok@0(_a@3);
    {'error', _e@4} ->
      _Error@1(_e@4)
  end.

%% ((_1 -> (_2 -> _3)) -> (prod(_1, _2) -> _3))
'prod_rect'(_pair@0, _p@1) ->
  {_a@2, _b@3} = _p@1,
  _pair@0(_a@2, _b@3).

%% ((_1 -> (_2 -> _3)) -> (prod(_1, _2) -> _3))
'prod_rec'(_pair@0, _p@1) ->
  {_a@2, _b@3} = _p@1,
  _pair@0(_a@2, _b@3).

%% (prod(_1, _2) -> _1)
'fst'(_p@0) ->
  {_x@1, _dummy@2} = _p@0,
  _x@1.

%% (prod(_1, _2) -> _2)
'snd'(_p@0) ->
  {_dummy@1, _y@2} = _p@0,
  _y@2.

%% ((prod(_1, _2) -> _3) -> (_1 -> (_2 -> _3)))
'curry'(_f@0, _x@1, _y@2) ->
  _f@0({_x@1, _y@2}).

%% ((_1 -> (_2 -> _3)) -> (prod(_1, _2) -> _3))
'uncurry'(_f@0, _p@1) ->
  {_x@2, _y@3} = _p@1,
  _f@0(_x@2, _y@3).

%% (_2 -> ((_1 -> (list(_1) -> (_2 -> _2))) -> (list(_1) -> _2)))
'list_rect'(_nil@0, _cons@1, _l@2) ->
  case _l@2 of
    [] ->
      _nil@0;
    [_a@3 | _l0@4] ->
      _cons@1(_a@3, _l0@4, 'list_rect'(_nil@0, _cons@1, _l0@4))
  end.

%% (_2 -> ((_1 -> (list(_1) -> (_2 -> _2))) -> (list(_1) -> _2)))
'list_rec'(_nil@0, _cons@1, _l@2) ->
  case _l@2 of
    [] ->
      _nil@0;
    [_a@3 | _l0@4] ->
      _cons@1(_a@3, _l0@4, 'list_rec'(_nil@0, _cons@1, _l0@4))
  end.

%% (_1 -> (_1 -> (_1 -> (comparison() -> _1))))
'comparison_rect'(_Eq@0, _Lt@1, _Gt@2, _c@3) ->
  case _c@3 of
    'Eq' ->
      _Eq@0;
    'Lt' ->
      _Lt@1;
    'Gt' ->
      _Gt@2
  end.

%% (_1 -> (_1 -> (_1 -> (comparison() -> _1))))
'comparison_rec'(_Eq@0, _Lt@1, _Gt@2, _c@3) ->
  case _c@3 of
    'Eq' ->
      _Eq@0;
    'Lt' ->
      _Lt@1;
    'Gt' ->
      _Gt@2
  end.

%% (comparison() -> comparison())
'CompOpp'(_r@0) ->
  case _r@0 of
    'Eq' ->
      'Eq';
    'Lt' ->
      'Gt';
    'Gt' ->
      'Lt'
  end.

%% ((`Tdummy -> _1) -> ((`Tdummy -> _1) -> ((`Tdummy -> _1) -> 
%%                                          (comparison
%%                                           () -> (CompareSpecT() -> _1)))))
'CompareSpecT_rect'(_CompEqT@0, _CompLtT@1, _CompGtT@2, _dummy@3, _c0@4) ->
  case _c0@4 of
    'CompEqT' ->
      _CompEqT@0('~ROCQ_PROP');
    'CompLtT' ->
      _CompLtT@1('~ROCQ_PROP');
    'CompGtT' ->
      _CompGtT@2('~ROCQ_PROP')
  end.

%% ((`Tdummy -> _1) -> ((`Tdummy -> _1) -> ((`Tdummy -> _1) -> 
%%                                          (comparison
%%                                           () -> (CompareSpecT() -> _1)))))
'CompareSpecT_rec'(_CompEqT@0, _CompLtT@1, _CompGtT@2, _dummy@3, _c0@4) ->
  case _c0@4 of
    'CompEqT' ->
      _CompEqT@0('~ROCQ_PROP');
    'CompLtT' ->
      _CompLtT@1('~ROCQ_PROP');
    'CompGtT' ->
      _CompGtT@2('~ROCQ_PROP')
  end.

%% (comparison() -> CompareSpecT())
'CompareSpec2Type'(_c@0) ->
  case _c@0 of
    'Eq' ->
      'CompEqT';
    'Lt' ->
      'CompLtT';
    'Gt' ->
      'CompGtT'
  end.

%% (_1 -> (_1 -> (comparison() -> CompSpecT(_1))))
'CompSpec2Type'(_dummy@0, _dummy@1, _eta@2) ->
  'CompareSpec2Type'(_eta@2).

%% (`Tunknown -> `Tunknown)
'id'(_x@0) ->
  _x@0.

