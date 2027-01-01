-module('Corelib.Init.Number').
-compile([no_auto_import, nowarn_unused_function]).
-export(['to_hex_int'/1,
         'to_dec_int'/1,
         'to_hex_uint'/1,
         'to_dec_uint'/1,
         'int_of_int'/1,
         'uint_of_uint'/1,
         'number_eq_dec'/2,
         'number_beq'/2,
         'signed_int_eq_dec'/2,
         'signed_int_beq'/2,
         'uint_eq_dec'/2,
         'uint_beq'/2
         ]).

%% (uint() -> (uint() -> bool()))
'uint_beq'(_X@0, _Y@1) ->
  case _X@0 of
    {'UIntDecimal', _u@2} ->
      case _Y@1 of
        {'UIntDecimal', _u@3} ->
          'Corelib.Init.Decimal':'uint_beq'(_u@2, _u@3);
        {'UIntHexadecimal', _dummy@4} ->
          'false'
      end;
    {'UIntHexadecimal', _u@5} ->
      case _Y@1 of
        {'UIntDecimal', _dummy@6} ->
          'false';
        {'UIntHexadecimal', _u@7} ->
          'Corelib.Init.Hexadecimal':'uint_beq'(_u@5, _u@7)
      end
  end.

%% (uint() -> (uint() -> sumbool()))
'uint_eq_dec'(_x@0, _y@1) ->
  _b@2 = 'uint_beq'(_x@0, _y@1),
  case _b@2 of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (signed_int() -> (signed_int() -> bool()))
'signed_int_beq'(_X@0, _Y@1) ->
  case _X@0 of
    {'IntDecimal', _i@2} ->
      case _Y@1 of
        {'IntDecimal', _i@3} ->
          'Corelib.Init.Decimal':'signed_int_beq'(_i@2, _i@3);
        {'IntHexadecimal', _dummy@4} ->
          'false'
      end;
    {'IntHexadecimal', _i@5} ->
      case _Y@1 of
        {'IntDecimal', _dummy@6} ->
          'false';
        {'IntHexadecimal', _i@7} ->
          'Corelib.Init.Hexadecimal':'signed_int_beq'(_i@5, _i@7)
      end
  end.

%% (signed_int() -> (signed_int() -> sumbool()))
'signed_int_eq_dec'(_x@0, _y@1) ->
  _b@2 = 'signed_int_beq'(_x@0, _y@1),
  case _b@2 of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (number() -> (number() -> bool()))
'number_beq'(_X@0, _Y@1) ->
  case _X@0 of
    {'Decimal', _d@2} ->
      case _Y@1 of
        {'Decimal', _d@3} ->
          'Corelib.Init.Decimal':'decimal_beq'(_d@2, _d@3);
        {'Hexadecimal', _dummy@4} ->
          'false'
      end;
    {'Hexadecimal', _h@5} ->
      case _Y@1 of
        {'Decimal', _dummy@6} ->
          'false';
        {'Hexadecimal', _h@7} ->
          'Corelib.Init.Hexadecimal':'hexadecimal_beq'(_h@5, _h@7)
      end
  end.

%% (number() -> (number() -> sumbool()))
'number_eq_dec'(_x@0, _y@1) ->
  _b@2 = 'number_beq'(_x@0, _y@1),
  case _b@2 of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (uint() -> uint())
'uint_of_uint'(_i@0) ->
  _i@0.

%% (signed_int() -> signed_int())
'int_of_int'(_i@0) ->
  _i@0.

%% (uint() -> option(uint()))
'to_dec_uint'(_i@0) ->
  case _i@0 of
    {'UIntDecimal', _u@1} ->
      {'value', _u@1};
    {'UIntHexadecimal', _dummy@2} ->
      'undefined'
  end.

%% (uint() -> option(uint()))
'to_hex_uint'(_i@0) ->
  case _i@0 of
    {'UIntDecimal', _dummy@1} ->
      'undefined';
    {'UIntHexadecimal', _u@2} ->
      {'value', _u@2}
  end.

%% (signed_int() -> option(signed_int()))
'to_dec_int'(_i@0) ->
  case _i@0 of
    {'IntDecimal', _u@1} ->
      {'value', _u@1};
    {'IntHexadecimal', _dummy@2} ->
      'undefined'
  end.

%% (signed_int() -> option(signed_int()))
'to_hex_int'(_i@0) ->
  case _i@0 of
    {'IntDecimal', _dummy@1} ->
      'undefined';
    {'IntHexadecimal', _u@2} ->
      {'value', _u@2}
  end.

