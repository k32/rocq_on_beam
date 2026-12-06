(* Note: this program is a single-threaded *)
open Eio
open Eio.Std
module Write = Buf_write
module StringSet = Set.Make (String)

let ( / ) = Eio.Path.( / )

let extracted = ref StringSet.empty

let push_extracted fn =
  if StringSet.mem fn !extracted then
    failwith @@ "Multiple implementations of " ^ fn
  else
    extracted := StringSet.add fn !extracted

let maybe_module regexp str =
  if Str.string_match regexp str 0 then
    let fn = Str.matched_group 1 str in
    Some fn
  else
    None

let copy_line f l =
  Write.with_flow f @@ fun f -> Write.string f l; Write.char f '\n'

let rec read_glued regexp outdir i line fn =
  push_extracted fn;
  let next = Path.with_open_out ~follow:true ~append:false ~create:(`Or_truncate 0o600)
               (outdir / (fn ^ ".erl"))
               (fun o -> copy_line o line;
                         read_module regexp i o) in
  match next with
  | None -> ()
  | Some (i, line, fn) -> read_glued regexp outdir i line fn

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
            read_glued regexp outdir i line fn

let usage_msg = "unglue_erl [ -o <dir> ] <file1> [ <file2> ] ..."

let outdir : string ref = ref "."

let input_files : string list ref = ref []

let add_inputs filename = input_files := filename :: !input_files

let cli_spec = [("-o", Arg.Set_string outdir, "Set output directory")]

let main env =
  let stdout = Stdenv.stdout env in
  let outdir = Stdenv.fs env / !outdir in
  let regexp = Str.regexp {|-module('\(.+\)').|} in
  let doit input = process_file regexp outdir (Stdenv.fs env / input) in
  Fiber.all (List.map doit !input_files);
  Write.with_flow stdout @@ fun f ->
                            StringSet.iter (fun e -> Write.string f e; Write.char f '\n') !extracted


let () =
  Arg.parse cli_spec add_inputs usage_msg;
  Eio_main.run main
