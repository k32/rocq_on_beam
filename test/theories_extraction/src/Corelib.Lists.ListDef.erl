-module('Corelib.Lists.ListDef').
-compile([no_auto_import, nowarn_unused_function]).
-export(['list_compare'/3,
         'skipn'/2,
         'firstn'/2,
         'nth'/3,
         'repeat'/2,
         'seq'/2,
         'map'/2
         ]).

%% ((_1 -> _2) -> (list(_1) -> list(_2)))
'map'(_f@0, _l@1) ->
  case _l@1 of
    [] ->
      [];
    [_a@2 | _l@3] ->
      [_f@0(_a@2) | 'map'(_f@0, _l@3)]
  end.

%% (nat() -> (nat() -> list(nat())))
'seq'(_start@0, _len@1) ->
  case _len@1 of
    0 ->
      [];
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _len@2 = _S@3 - 1,
      [_start@0 | 'seq'('erlang':'+'(_start@0, 1), _len@2)]
  end.

%% (_1 -> (nat() -> list(_1)))
'repeat'(_x@0, _n@1) ->
  case _n@1 of
    0 ->
      [];
    _S@3 when erlang:is_integer(_S@3), _S@3 > 0 ->
      _k@2 = _S@3 - 1,
      [_x@0 | 'repeat'(_x@0, _k@2)]
  end.

%% (nat() -> (list(_1) -> (_1 -> _1)))
'nth'(_n@0, _l@1, _default@2) ->
  case _n@0 of
    0 ->
      case _l@1 of
        [] ->
          _default@2;
        [_x@3 | _dummy@4] ->
          _x@3
      end;
    _S@8 when erlang:is_integer(_S@8), _S@8 > 0 ->
      _m@5 = _S@8 - 1,
      case _l@1 of
        [] ->
          _default@2;
        [_dummy@6 | _@7] ->
          'nth'(_m@5, _@7, _default@2)
      end
  end.

%% (nat() -> (list(_1) -> list(_1)))
'firstn'(_n@0, _l@1) ->
  case _n@0 of
    0 ->
      [];
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _n@2 = _S@5 - 1,
      case _l@1 of
        [] ->
          [];
        [_a@3 | _l@4] ->
          [_a@3 | 'firstn'(_n@2, _l@4)]
      end
  end.

%% (nat() -> (list(_1) -> list(_1)))
'skipn'(_n@0, _l@1) ->
  case _n@0 of
    0 ->
      _l@1;
    _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
      _n@2 = _S@5 - 1,
      case _l@1 of
        [] ->
          [];
        [_dummy@3 | _l@4] ->
          'skipn'(_n@2, _l@4)
      end
  end.

%% ((_1 -> (_1 -> comparison())) -> (list(_1) -> (list(_1) -> comparison())))
'list_compare'(_cmp@0, _xs@1, _ys@2) ->
  case _xs@1 of
    [] ->
      case _ys@2 of
        [] ->
          'Eq';
        [_dummy@3 | _dummy@4] ->
          'Lt'
      end;
    [_x@5 | _xs@6] ->
      case _ys@2 of
        [] ->
          'Gt';
        [_y@7 | _ys@8] ->
          case _cmp@0(_x@5, _y@7) of
            'Eq' ->
              'list_compare'(_cmp@0, _xs@6, _ys@8);
            _x@9 ->
              _x@9
          end
      end
  end.

