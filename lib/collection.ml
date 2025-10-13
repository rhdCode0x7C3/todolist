open Core

type t = Item.t list [@@deriving sexp]

let default_list =
  [
    Item.create "Welcome to todolist!";
    Item.create "I'm a newly created item";
    Item.create "I'm a completed item" |> Item.complete;
    Item.create "And I'm a cancelled item" |> Item.cancel;
  ]

(* API functions *)
let read fn =
  match Sys_unix.file_exists fn with
  | `Yes ->
      In_channel.with_file
        ~f:(fun ic -> Sexplib.Sexp.input_sexp ic |> t_of_sexp)
        "collection"
  | _ -> default_list

let write fn list =
  let oc = Out_channel.create fn in
  let sexp = sexp_of_t list in
  Sexplib.Sexp.output_hum oc sexp;
  Out_channel.close oc

let add item collection = item :: collection
