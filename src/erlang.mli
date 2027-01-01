open Extraction_plugin
open Names
open Libnames

val erlang_descr : Common.State.t Miniml.language_descr

val force_export : Libnames.qualid list -> unit

val ignore_functions : Libnames.qualid list -> unit
