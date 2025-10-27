open Core

type t = Item.t list [@@deriving sexp]

(* Errors *)
type error = [ `Parser | `Sexp | `In_channel ]

(* Default collection which loads if no collection is found at Path.path *)
(* let default_list = *)
(*   [ *)
(*     Item.create "Read the README"; *)
(*     Item.create "Try adding some items"; *)
(*     Item.create "I'm a completed item" |> Item.complete; *)
(*     Item.create "And I'm a cancelled item" |> Item.cancel; *)
(*   ] *)

let read path =
  let ic f p =
    match In_channel.with_file ~f (Path.to_string p) with
    | ic -> ic
    | exception _ -> Error `In_channel
  in
  let sexp ic =
    match Sexp.input_sexp ic with a -> Ok a | exception _ -> Error `Sexp
  in
  let collection sexp =
    match t_of_sexp sexp with t -> Ok t | exception _ -> Error `Parser
  in
  let open Result in
  let parse ic = sexp ic >>= collection in
  ic (fun ic -> parse ic) path

let write path collection =
  let path = Path.to_string path in
  let parent_dir = Filename.dirname path in
  Core_unix.mkdir_p parent_dir;
  let oc = Out_channel.create path in
  let sexp = sexp_of_t collection in
  Sexplib.Sexp.output_hum oc sexp;
  Out_channel.close oc

let add item collection = item :: collection
