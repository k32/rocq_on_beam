TODO: Rocq extracts, next to [f], the definitions behind the
custom-extracted [Z.add] ([Z.double], [Z.succ_double], ...), and those
recur over [positive].  Those modules are dead code for [f], but they
are generated, and they don't compile.  The extraction-library test
suite lists the files it compiles, so it never sees them; a
[Recursive Extraction Library] of a user module does.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR z_pos_deps.v

  $ unglue_erl.exe *.gluerl
  Corelib.BinNums.PosDef.Pos
  Stdlib.ZArith.BinInt.Z
  z_pos_deps

  $ erlc Corelib.BinNums.PosDef.Pos.erl 2>&1 | head -4
  Corelib.BinNums.PosDef.Pos.erl:7:4: function match_on_positives_isnt_supported/4 undefined
  %    7|   (match_on_positives_isnt_supported)(fun(_p@1) ->
  %     |    ^
  
