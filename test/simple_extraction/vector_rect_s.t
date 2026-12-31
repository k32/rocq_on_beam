TODO: [Recursive Extraction Library] of a library that requires
[Vector] extracts [Fin] and [VectorDef] too, and their dependent
eliminators have an unreachable branch that Rocq extracts as an
application of a dummy (OCaml prints it as [Obj.magic __ x]).  The
plugin has no translation for it and stops; the per-constant
extraction of the same functions works.

  $ . ./env.sh

  $ rocq compile -Q . "" vector_rect_s.v
  File "./vector_rect_s.v", line 6, characters 0-34:
  Warning: Using Vector.t is known to be technically difficult, see
  <https://github.com/rocq-prover/stdlib/blob/master/theories/Vectors/Vector.v>.
  [warn-library-file-stdlib-vector,stdlib-vector,warn-library-file,user-warn,default]

  $ rocq compile -I $TESTDIR -Q . "" vector_rect_s_lib.v
  File "./vector_rect_s_lib.v", line 7, characters 0-43:
  Warning: The extraction is currently set to bypass opacity, the following
  opaque constant bodies have been accessed
  : PeanoNat.Nat.OddT_2 PeanoNat.Nat.OddT_1 PeanoNat.Nat.odd_OddT
    PeanoNat.Nat.EvenT_OddT_rect PeanoNat.Nat.EvenT_S_OddT
    PeanoNat.Nat.OddT_S_EvenT PeanoNat.Nat.Even_EvenT
    PeanoNat.Nat.EvenT_OddT_dec PeanoNat.Nat.even_EvenT
    PeanoNat.Nat.OddT_EvenT_rect PeanoNat.Nat.Odd_OddT PeanoNat.Nat.EvenT_2
    PeanoNat.Nat.EvenT_0.
   [extraction-opaque-accessed,extraction,default]
  File "./vector_rect_s_lib.v", line 7, characters 0-43:
  Error: In Stdlib.Vectors.VectorDef.rectS: Unsupported type of callee MLdummy
  
  [1]
