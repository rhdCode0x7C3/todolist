open Core

type t = Item.t list [@@deriving sexp]

(* Errors *)
type error = Parser of Path.t | Sexp of Path.t | File_io of Path.t

let error_to_string = function
  | Parser p ->
      Printf.sprintf "Failed to parse the file at %s" (Path.to_string p)
  | Sexp p ->
      Printf.sprintf "The file at %s does not contain a valid s-expression"
        (Path.to_string p)
  | File_io p ->
      Printf.sprintf "Failed to open an input channel at %s" (Path.to_string p)

(* Default collection which loads if no collection is found at Path.path *)
let default_list =
  [
    Item.create "Read the README";
    Item.create "Try adding some items";
    Item.create "I'm a completed item" |> Item.complete;
    Item.create "And I'm a cancelled item" |> Item.cancel;
  ]

let read path =
  let ic f p =
    match In_channel.with_file ~f (Path.to_string p) with
    | ic -> ic
    | exception _ -> Ok default_list
  in
  let sexp ic =
    match Sexp.input_sexp ic with a -> Ok a | exception _ -> Error (Sexp path)
  in
  let collection sexp =
    match t_of_sexp sexp with t -> Ok t | exception _ -> Error (Parser path)
  in
  let open Result in
  let parse ic = sexp ic >>= collection in
  ic (fun ic -> parse ic) path

let write path collection =
  let p_str = Path.to_string path in
  let parent_dir = Filename.dirname p_str in
  Core_unix.mkdir_p parent_dir;
  let oc = Out_channel.create p_str in
  let sexp = sexp_of_t collection in
  Sexplib.Sexp.output_hum oc sexp;
  match Out_channel.close oc with
  | () -> Ok ()
  | exception _ -> Error (File_io path)

let add item collection = item :: collection
