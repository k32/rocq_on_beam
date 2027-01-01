  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR s_pattern.v

  $ cat s_pattern.gluerl
  -module('s_pattern').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['m4'/1, 'm2'/1, 'm1'/1, 'm0'/1]).
  
  %% (nat() -> nat())
  'm0'(_a@0) ->
    case _a@0 of
      0 ->
        0;
      _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
        _a@1 = _S@2 - 1,
        _a@1
    end.
  
  %% (nat() -> bool())
  'm1'(_a@0) ->
    case _a@0 of
      0 ->
        'true';
      _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
        'false'
    end.
  
  %% (nat() -> nat())
  'm2'(_a@0) ->
    case _a@0 of
      0 ->
        0;
      _S@6 when erlang:is_integer(_S@6), _S@6 > 0 ->
        _n@1 = _S@6 - 1,
        case _n@1 of
          0 ->
            0;
          _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
            _n0@2 = _S@5 - 1,
            case _n0@2 of
              0 ->
                0;
              _S@4 when erlang:is_integer(_S@4), _S@4 > 0 ->
                _a@3 = _S@4 - 1,
                _a@3
            end
        end
    end.
  
  %% (nat() -> prod(nat(), (nat() -> nat())))
  'm4'(_a@0) ->
    case _a@0 of
      0 ->
        {1, fun(_dummy@1) ->
              0
            end};
      _S@5 when erlang:is_integer(_S@5), _S@5 > 0 ->
        _a@2 = _S@5 - 1,
        {2,
         fun(_b@3) ->
           _x@4 = 'Corelib.Init.Nat':'mul'(_b@3, _b@3),
           'Corelib.Init.Nat':'add'(_x@4, _a@2)
         end}
    end.
  





































  $ unglue_erl s_pattern.gluerl
  s_pattern

Compile:

  $ erlc s_pattern.erl
