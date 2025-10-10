open Core

type t = Item.t list [@@deriving sexp]

let read ~fn =
  let ic = In_channel.create fn in
  let sexp = Sexplib.Sexp.input_sexp ic in
  t_of_sexp sexp

let to_strings t = List.map ~f:(fun item -> Item.to_string item) t

let write ~fn list =
  let oc = Out_channel.create fn in
  let sexp = sexp_of_t list in
  Sexplib.Sexp.output_hum oc sexp;
  Out_channel.close oc
