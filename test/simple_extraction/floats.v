(* Regression tests for float literal printing.

   Float64.to_string prints 1.0 as "1" and 1.0e30 as "1e+30"; neither
   is a valid Erlang float literal (the decimal point is mandatory). *)
Declare ML Module "rocq_on_beam".
Require Extraction.
Extraction Language Erlang.

From Stdlib Require Import Floats.PrimFloat.

Definition fl_half (u : unit) : float := 0.5.
Definition fl_one (u : unit) : float := 1.0.
Definition fl_two (u : unit) : float := 2.0.
Definition fl_big (u : unit) : float := 1.0e30.
Definition fl_tiny (u : unit) : float := 1.5e-10.

Set Extraction Output Directory ".".
Separate Extraction fl_half fl_one fl_two fl_big fl_tiny.
