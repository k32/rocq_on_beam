  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR s_pattern.v
  File "./s_pattern.v", line 25, characters 0-29:
  Warning: Setting extraction output directory by default to
  "$TESTCASE_ROOT".
  Use "Set Extraction Output Directory" or command line option
  "-output-directory" to set a different directory for extracted files to
  appear in. [extraction-default-directory,extraction,default]

  $ cat s_pattern.gluerl
  -module('s_pattern').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['m2'/1, 'm1'/1, 'm0'/1]).
  
  'm0'(_a@0) ->
    case _a@0 of
      0 ->
        0;
      _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
        _a@1 = _S@2 - 1,
        _a@1
    end.
  
  'm1'(_a@0) ->
    case _a@0 of
      0 ->
        'true';
      _S@2 when erlang:is_integer(_S@2), _S@2 > 0 ->
        _@1 = _S@2 - 1,
        'false'
    end.
  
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
  





































  $ unglue_erl s_pattern.gluerl
  s_pattern

Compile:

  $ erlc s_pattern.erl
