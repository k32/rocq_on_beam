-module('Stdlib.Lists.List').
-compile([no_auto_import, nowarn_unused_function]).
-export(['list_max'/1,
         'list_sum'/1,
         'Forall_Exists_dec'/2,
         'Forall_dec'/2,
         'Forall_rect'/3,
         'Exists_dec'/2,
         'nodup'/2,
         'list_prod'/2,
         'combine'/2,
         'split'/1,
         'count_occ\''/3,
         'remove\''/3,
         'partition'/2,
         'find'/2,
         'filter'/2,
         'forallb'/2,
         'existsb'/2,
         'list_power'/2,
         'fold_right'/3,
         'fold_left'/3,
         'flat_map'/2,
         'list_eq_dec'/3,
         'concat'/1,
         'rev_append'/2,
         'count_occ'/3,
         'remove'/3,
         'exists_last'/1,
         'removelast'/1,
         'last'/2,
         'nth_default'/3,
         'nth_error'/2,
         'nth_in_or_default'/3,
         'nth_ok'/3,
         'in_dec'/3,
         'destruct_list'/1,
         'tl'/1,
         'hd_error'/1,
         'hd'/2
         ]).

%% (_1 -> (list(_1) -> _1))
'hd'(_default@0, _l@1) ->
  case _l@1 of
    [] ->
      _default@0;
    [_x@2 | _dummy@3] ->
      _x@2
  end.

%% (list(_1) -> option(_1))
'hd_error'(_l@0) ->
  case _l@0 of
    [] ->
      'undefined';
    [_x@1 | _dummy@2] ->
      {'value', _x@1}
  end.

%% (list(_1) -> list(_1))
'tl'(_l@0) ->
  case _l@0 of
    [] ->
      [];
    [_dummy@1 | _@2] ->
      _@2
  end.

%% (list(_1) -> sumor(sigT(_1, sig(list(_1)))))
'destruct_list'(_l@0) ->
  case _l@0 of
    [] ->
      'inright';
    [_a@1 | _l0@2] ->
      {'inleft', {'existT', _a@1, _l0@2}}
  end.

%% ((_1 -> (_1 -> sumbool())) -> (_1 -> (list(_1) -> sumbool())))
'in_dec'(_H@0, _a@1, _l@2) ->
  case _l@2 of
    [] ->
      'false';
    [_a@3 | _l0@4] ->
      _s@5 = _H@0(_a@3, _a@1),
      case _s@5 of
        'true' ->
          'true';
        'false' ->
          'in_dec'(_H@0, _a@1, _l0@4)
      end
  end.

%% (nat() -> (list(_1) -> (_1 -> bool())))
'nth_ok'(_n@0, _l@1, _default@2) ->
  case _n@0 of
    0 ->
      case _l@1 of
        [] ->
          'false';
        [_dummy@3 | _dummy@4] ->
          'true'
      end;
    _S@8 when erlang:is_integer(_S@8), _S@8 > 0 ->
      _m@5 = _S@8 - 1,
      case _l@1 of
        [] ->
          'false';
        [_dummy@6 | _@7] ->
          'nth_ok'(_m@5, _@7, _default@2)
      end
  end.

%% (nat() -> (list(_1) -> (_1 -> sumbool())))
'nth_in_or_default'(_n@0, _l@1, _d@2) ->
  case _l@1 of
    [] ->
      'false';
    [_dummy@3 | _l0@4] ->
      case _n@0 of
        0 ->
          'true';
        _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
          _n@5 = _S@6 - 1,
          'nth_in_or_default'(_n@5, _l0@4, _d@2)
      end
  end.

%% (list(_1) -> (nat() -> option(_1)))
'nth_error'(_l@0, _n@1) ->
  case _n@1 of
    0 ->
      case _l@0 of
        [] ->
          'undefined';
        [_x@2 | _dummy@3] ->
          {'value', _x@2}
      end;
    _S@7 when erlang:is_integer(_S@7), _S@7 > 0 ->
      _n@4 = _S@7 - 1,
      case _l@0 of
        [] ->
          'undefined';
        [_dummy@5 | _@6] ->
          'nth_error'(_@6, _n@4)
      end
  end.

%% (_1 -> (list(_1) -> (nat() -> _1)))
'nth_default'(_default@0, _l@1, _n@2) ->
  case 'nth_error'(_l@1, _n@2) of
    {'value', _x@3} ->
      _x@3;
    'undefined' ->
      _default@0
  end.

%% (list(_1) -> (_1 -> _1))
'last'(_l@0, _d@1) ->
  case _l@0 of
    [] ->
      _d@1;
    [_a@2 | _@3] ->
      case _@3 of
        [] ->
          _a@2;
        [_dummy@4 | _dummy@5] ->
          'last'(_@3, _d@1)
      end
  end.

%% (list(_1) -> list(_1))
'removelast'(_l@0) ->
  case _l@0 of
    [] ->
      [];
    [_a@1 | _@2] ->
      case _@2 of
        [] ->
          [];
        [_dummy@3 | _dummy@4] ->
          [_a@1 | 'removelast'(_@2)]
      end
  end.

%% (list(_1) -> sigT(list(_1), sig(_1)))
'exists_last'(_l@0) ->
  case _l@0 of
    [] ->
      'erlang':'error'(<<97, 98, 115, 117, 114, 100, 32, 99, 97, 115, 101>>);
    [_a@1 | _l0@2] ->
      case _l0@2 of
        [] ->
          {'existT', [], _a@1};
        [_dummy@3 | _dummy@4] ->
          _s@5 = 'exists_last'(_l0@2),
          {'existT', _x@6, _s@7} = _s@5,
          {'existT', [_a@1 | _x@6], _s@7}
      end
  end.

%% ((_1 -> (_1 -> sumbool())) -> (_1 -> (list(_1) -> list(_1))))
'remove'(_eq_dec@0, _x@1, _l@2) ->
  case _l@2 of
    [] ->
      [];
    [_y@3 | _tl@4] ->
      case _eq_dec@0(_x@1, _y@3) of
        'true' ->
          'remove'(_eq_dec@0, _x@1, _tl@4);
        'false' ->
          [_y@3 | 'remove'(_eq_dec@0, _x@1, _tl@4)]
      end
  end.

%% ((_1 -> (_1 -> sumbool())) -> (list(_1) -> (_1 -> nat())))
'count_occ'(_eq_dec@0, _l@1, _x@2) ->
  case _l@1 of
    [] ->
      0;
    [_y@3 | _tl@4] ->
      _n@5 = 'count_occ'(_eq_dec@0, _tl@4, _x@2),
      case _eq_dec@0(_y@3, _x@2) of
        'true' ->
          'erlang':'+'(_n@5, 1);
        'false' ->
          _n@5
      end
  end.

%% (list(_1) -> (list(_1) -> list(_1)))
'rev_append'(_l@0, _@1) ->
  case _l@0 of
    [] ->
      _@1;
    [_a@2 | _l@3] ->
      'rev_append'(_l@3, [_a@2 | _@1])
  end.

%% (list(list(_1)) -> list(_1))
'concat'(_l@0) ->
  case _l@0 of
    [] ->
      [];
    [_x@1 | _l@2] ->
      'erlang':'++'(_x@1, 'concat'(_l@2))
  end.

%% ((_1 -> (_1 -> sumbool())) -> (list(_1) -> (list(_1) -> sumbool())))
'list_eq_dec'(_eq_dec@0, _l@1, _@2) ->
  case _l@1 of
    [] ->
      case _@2 of
        [] ->
          'true';
        [_dummy@3 | _dummy@4] ->
          'false'
      end;
    [_a@5 | _l0@6] ->
      case _@2 of
        [] ->
          'false';
        [_a@7 | _l@8] ->
          case _eq_dec@0(_a@5, _a@7) of
            'true' ->
              'list_eq_dec'(_eq_dec@0, _l0@6, _l@8);
            'false' ->
              'false'
          end
      end
  end.

%% ((_1 -> list(_2)) -> (list(_1) -> list(_2)))
'flat_map'(_f@0, _l@1) ->
  case _l@1 of
    [] ->
      [];
    [_x@2 | _l@3] ->
      'erlang':'++'(_f@0(_x@2), 'flat_map'(_f@0, _l@3))
  end.

%% ((_1 -> (_2 -> _1)) -> (list(_2) -> (_1 -> _1)))
'fold_left'(_f@0, _l@1, _a0@2) ->
  case _l@1 of
    [] ->
      _a0@2;
    [_b@3 | _l@4] ->
      'fold_left'(_f@0, _l@4, _f@0(_a0@2, _b@3))
  end.

%% ((_2 -> (_1 -> _1)) -> (_1 -> (list(_2) -> _1)))
'fold_right'(_f@0, _a0@1, _l@2) ->
  case _l@2 of
    [] ->
      _a0@1;
    [_b@3 | _l@4] ->
      _f@0(_b@3, 'fold_right'(_f@0, _a0@1, _l@4))
  end.

%% (list(_1) -> (list(_2) -> list(list(prod(_1, _2)))))
'list_power'(_l@0, _@1) ->
  case _l@0 of
    [] ->
      [[] | []];
    [_x@2 | _l@3] ->
      'flat_map'(fun(_f@4) ->
                   'Corelib.Lists.ListDef':'map'(fun(_y@5) ->
                                                   [{_x@2, _y@5} | _f@4]
                                                 end, _@1)
                 end, 'list_power'(_l@3, _@1))
  end.

%% ((_1 -> bool()) -> (list(_1) -> bool()))
'existsb'(_f@0, _l@1) ->
  case _l@1 of
    [] ->
      'false';
    [_a@2 | _l@3] ->
      (_f@0(_a@2)) orelse ('existsb'(_f@0, _l@3))
  end.

%% ((_1 -> bool()) -> (list(_1) -> bool()))
'forallb'(_f@0, _l@1) ->
  case _l@1 of
    [] ->
      'true';
    [_a@2 | _l@3] ->
      (_f@0(_a@2)) andalso ('forallb'(_f@0, _l@3))
  end.

%% ((_1 -> bool()) -> (list(_1) -> list(_1)))
'filter'(_f@0, _l@1) ->
  case _l@1 of
    [] ->
      [];
    [_x@2 | _l@3] ->
      case _f@0(_x@2) of
        'true' ->
          [_x@2 | 'filter'(_f@0, _l@3)];
        'false' ->
          'filter'(_f@0, _l@3)
      end
  end.

%% ((_1 -> bool()) -> (list(_1) -> option(_1)))
'find'(_f@0, _l@1) ->
  case _l@1 of
    [] ->
      'undefined';
    [_x@2 | _tl@3] ->
      case _f@0(_x@2) of
        'true' ->
          {'value', _x@2};
        'false' ->
          'find'(_f@0, _tl@3)
      end
  end.

%% ((_1 -> bool()) -> (list(_1) -> prod(list(_1), list(_1))))
'partition'(_f@0, _l@1) ->
  case _l@1 of
    [] ->
      {[], []};
    [_x@2 | _tl@3] ->
      {_g@4, _d@5} = 'partition'(_f@0, _tl@3),
      case _f@0(_x@2) of
        'true' ->
          {[_x@2 | _g@4], _d@5};
        'false' ->
          {_g@4, [_x@2 | _d@5]}
      end
  end.

%% ((_1 -> (_1 -> sumbool())) -> (_1 -> (list(_1) -> list(_1))))
'remove\''(_eq_dec@0, _x@1, _eta@2) ->
  'filter'(fun(_y@3) ->
             case _eq_dec@0(_x@1, _y@3) of
               'true' ->
                 'false';
               'false' ->
                 'true'
             end
           end, _eta@2).

%% ((_1 -> (_1 -> sumbool())) -> (list(_1) -> (_1 -> nat())))
'count_occ\''(_eq_dec@0, _l@1, _x@2) ->
  'erlang':'length'('filter'(fun(_y@3) ->
                               case _eq_dec@0(_y@3, _x@2) of
                                 'true' ->
                                   'true';
                                 'false' ->
                                   'false'
                               end
                             end, _l@1)).

%% (list(prod(_1, _2)) -> prod(list(_1), list(_2)))
'split'(_l@0) ->
  case _l@0 of
    [] ->
      {[], []};
    [_p@1 | _tl@2] ->
      {_x@3, _y@4} = _p@1,
      {_left@5, _right@6} = 'split'(_tl@2),
      {[_x@3 | _left@5], [_y@4 | _right@6]}
  end.

%% (list(_1) -> (list(_2) -> list(prod(_1, _2))))
'combine'(_l@0, _@1) ->
  case _l@0 of
    [] ->
      [];
    [_x@2 | _tl@3] ->
      case _@1 of
        [] ->
          [];
        [_y@4 | _@5] ->
          [{_x@2, _y@4} | 'combine'(_tl@3, _@5)]
      end
  end.

%% (list(_1) -> (list(_2) -> list(prod(_1, _2))))
'list_prod'(_l@0, _@1) ->
  case _l@0 of
    [] ->
      [];
    [_x@2 | _t@3] ->
      'erlang':'++'('Corelib.Lists.ListDef':'map'(fun(_y@4) ->
                                                    {_x@2, _y@4}
                                                  end, _@1),
                    'list_prod'(_t@3, _@1))
  end.

%% ((_1 -> (_1 -> sumbool())) -> (list(_1) -> list(_1)))
'nodup'(_decA@0, _l@1) ->
  case _l@1 of
    [] ->
      [];
    [_x@2 | _xs@3] ->
      case 'in_dec'(_decA@0, _x@2, _xs@3) of
        'true' ->
          'nodup'(_decA@0, _xs@3);
        'false' ->
          [_x@2 | 'nodup'(_decA@0, _xs@3)]
      end
  end.

%% (list(_1) -> ((_1 -> sumbool()) -> sumbool()))
'Exists_dec'(_l@0, _Pdec@1) ->
  case _l@0 of
    [] ->
      'false';
    [_a@2 | _l0@3] ->
      case 'Exists_dec'(_l0@3, _Pdec@1) of
        'true' ->
          'true';
        'false' ->
          _Pdec@1(_a@2)
      end
  end.

%% (_2 -> ((_1 -> (list(_1) -> (`Tdummy -> _2))) -> (list(_1) -> _2)))
'Forall_rect'(_H@0, _@1, _l@2) ->
  case _l@2 of
    [] ->
      _H@0;
    [_a@3 | _l0@4] ->
      _@1(_a@3, _l0@4, '~ROCQ_PROP')
  end.

%% ((_1 -> sumbool()) -> (list(_1) -> sumbool()))
'Forall_dec'(_Pdec@0, _l@1) ->
  case _l@1 of
    [] ->
      'true';
    [_a@2 | _l0@3] ->
      case 'Forall_dec'(_Pdec@0, _l0@3) of
        'true' ->
          _Pdec@0(_a@2);
        'false' ->
          'false'
      end
  end.

%% ((_1 -> sumbool()) -> (list(_1) -> sumbool()))
'Forall_Exists_dec'(_eta@0, _eta@1) ->
  'Forall_dec'(_eta@0, _eta@1).

%% (list(nat()) -> nat())
'list_sum'(_l@0) ->
  'fold_right'(fun 'erlang':'+'/2, 0, _l@0).

%% (list(nat()) -> nat())
'list_max'(_l@0) ->
  'fold_right'(fun 'erlang':'max'/2, 0, _l@0).

