open Core

type t = Item.t list [@@deriving sexp]

(* let mylist : t = *)
(*   [ *)
(*     Item.create "I'm an item"; *)
(*     Item.create "And I'm another item"; *)
(*     Item.create "I'm a completed item" |> Item.complete; *)
(*     Item.create "And I'm a cancelled item" |> Item.cancel; *)
(*   ] *)

(* let my_other_list : t = *)
(*   [ Item.create "I came from here"; Item.create "And I came from there" ] *)

(* val read : Item.status option -> t *)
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
