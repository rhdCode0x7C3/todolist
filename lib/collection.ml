open Core

type t = Item.t list [@@deriving sexp]

let default_list =
  [
    Item.create "Welcome to todolist!";
    Item.create "I'm a newly created item";
    Item.create "I'm a completed item" |> Item.complete;
    Item.create "And I'm a cancelled item" |> Item.cancel;
  ]

let read fn =
  match Sys_unix.file_exists fn with
  | `Yes ->
      let ic = In_channel.create fn in
      let sexp = Sexplib.Sexp.input_sexp ic in
      t_of_sexp sexp
  | _ -> default_list

let write ~fn list =
  let oc = Out_channel.create fn in
  let sexp = sexp_of_t list in
  Sexplib.Sexp.output_hum oc sexp;
  Out_channel.close oc

let to_strings t = List.map ~f:(fun item -> Item.to_string item) t
(* TODO: extend this to allow filtering the list *)

let add item collection = item :: collection
