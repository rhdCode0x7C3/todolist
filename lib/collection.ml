open Core

type t = Item.t list [@@deriving sexp]

(* Default collection which loads if no collection is found at Path.path *)
let default_list =
  [
    Item.create "Read the README";
    Item.create "Try adding some items";
    Item.create "I'm a completed item" |> Item.complete;
    Item.create "And I'm a cancelled item" |> Item.cancel;
  ]

type read_error = Parse_error | Permission_denied

(* API functions *)
let read path =
  let parse ic =
    try Ok (Sexp.input_sexp ic |> t_of_sexp) with _ -> Error Parse_error
  in
  let path = Path.to_string path in
  match Sys_unix.file_exists path with
  | `Yes -> In_channel.with_file ~f:(fun ic -> parse ic) path
  | `No -> Ok default_list
  | `Unknown -> Error Permission_denied

let write path collection =
  let path = Path.to_string path in
  let parent_dir = Filename.dirname path in
  Core_unix.mkdir_p parent_dir;
  let oc = Out_channel.create path in
  let sexp = sexp_of_t collection in
  Sexplib.Sexp.output_hum oc sexp;
  Out_channel.close oc

let add item collection = item :: collection
