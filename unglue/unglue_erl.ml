(* Note: this program is a single-threaded *)
open Eio
open Eio.Std
module Write = Buf_write
module SM = Map.Make (String)

let extension : string ref = ref ".erl"

let ( / ) = Eio.Path.( / )

let extracted : (string SM.t) ref = ref SM.empty

let push_extracted emod src =
  if SM.mem emod !extracted then
    failwith @@ "Multiple implementations of " ^ emod
  else
    extracted := SM.add emod src !extracted

let maybe_module regexp str =
  if Str.string_match regexp str 0 then
    let fn = Str.matched_group 1 str in
    Some fn
  else
    None

let copy_line f l =
  Write.with_flow f @@ fun f -> Write.string f l; Write.char f '\n'

let rec read_glued regexp outdir src i line fn =
  push_extracted fn src;
  let next = Path.with_open_out ~follow:true ~append:false ~create:(`Or_truncate 0o600)
               (outdir / (fn ^ !extension))
               (fun o -> copy_line o line;
                         read_module regexp i o) in
  match next with
  | None -> ()
  | Some (i, line, fn) -> read_glued regexp outdir src i line fn

and read_module regexp i o =
  match Seq.uncons i with
  | None ->
     None
  | Some (line, i) ->
     match maybe_module regexp line with
     | Some fn ->
        Some (i, line, fn)
     | None ->
        copy_line o line;
        read_module regexp i o

let process_file regexp outdir input () =
  Eio.Path.with_lines input @@
    fun i ->
      match Seq.uncons i with
      | None -> ()
      | Some (line, i) ->
         match maybe_module regexp line with
         | None ->
            failwith @@ "Not a valid gluerl: " ^ Path.native_exn input
         | Some fn ->
            read_glued regexp outdir (Path.native_exn input) i line fn

let usage_msg = "unglue_erl [ -o <dir> ] [--dune] <file1> [ <file2> ] ..."

let outdir : string ref = ref "."

let promdir : string ref = ref "."

let aliases : string ref = ref ""

let input_files : string list ref = ref []

let add_inputs filename = input_files := filename :: !input_files

let is_dune = ref false

let cli_spec = [ ("-o", Arg.Set_string outdir, "Set output directory");
                 ("--dune", Arg.Set is_dune, "Output dune stanzas for promoting generated files");
                 ("-p", Arg.Set_string promdir, "Target directory for dune promote stanzas");
                 ("-e", Arg.Set_string extension, "Set extension for generated files");
                 ("--dune-aliases", Arg.Set_string aliases, "Set aliases for dune extraction")
               ]

let print_extracted outdir promdir emod src =
  if !is_dune then
    let prom = Path.native_exn (promdir / (emod ^ ".erl")) in
    let gen = Path.native_exn (outdir / (emod ^ !extension)) in
    Format.printf "@[(rule @[<v>(mode promote)@ (aliases %s)@ (deps %s)@ (action (diff @[<hov>%s %s@]))@])@]@."
      !aliases gen prom gen
  else
    Format.printf "%s@." emod

let main env =
  let outdir = Stdenv.fs env / !outdir in
  let promdir = Stdenv.fs env / !promdir in
  let regexp = Str.regexp {|-module('\(.+\)').|} in
  Path.mkdirs ~exists_ok:true ~perm:0o777 outdir;
  let doit input = process_file regexp outdir (Stdenv.fs env / input) in
  Fiber.all (List.map doit !input_files);
  (* Print output files: *)
  SM.iter (print_extracted outdir promdir) !extracted

let () =
  Arg.parse cli_spec add_inputs usage_msg;
  Eio_main.run main
