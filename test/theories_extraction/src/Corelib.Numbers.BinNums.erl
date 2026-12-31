-module('Corelib.Numbers.BinNums').
-compile([no_auto_import, nowarn_unused_function]).
-export(['Z_rec'/4, 'Z_rect'/4, 'N_rec'/3, 'N_rect'/3]).

%% (_1 -> ((positive() -> _1) -> (N() -> _1)))
'N_rect'(_N0@0, _Npos@1, _n@2) ->
  case _n@2 of
    0 ->
      _N0@0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _p@3 = _S@4 - 1,
      _Npos@1(_p@3)
  end.

%% (_1 -> ((positive() -> _1) -> (N() -> _1)))
'N_rec'(_N0@0, _Npos@1, _n@2) ->
  case _n@2 of
    0 ->
      _N0@0;
    _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
      _p@3 = _S@4 - 1,
      _Npos@1(_p@3)
  end.

%% (_1 -> ((positive() -> _1) -> ((positive() -> _1) -> (Z() -> _1))))
'Z_rect'(_Z0@0, _Zpos@1, _Zneg@2, _z@3) ->
  (rocq_shim:z_match)(fun() ->
                        _Z0@0
                      end, fun(_p@4) ->
                             _Zpos@1(_p@4)
                           end,
                      fun(_p@5) ->
                        _Zneg@2(_p@5)
                      end, _z@3).

%% (_1 -> ((positive() -> _1) -> ((positive() -> _1) -> (Z() -> _1))))
'Z_rec'(_Z0@0, _Zpos@1, _Zneg@2, _z@3) ->
  (rocq_shim:z_match)(fun() ->
                        _Z0@0
                      end, fun(_p@4) ->
                             _Zpos@1(_p@4)
                           end,
                      fun(_p@5) ->
                        _Zneg@2(_p@5)
                      end, _z@3).

