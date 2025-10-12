open Base
open Sexplib

let sexp_of_t uuid = Sexp.Atom (Uuidm.to_string uuid)

let t_of_sexp = function
  | Sexp.Atom s -> (
      match Uuidm.of_string s with
      | Some uuid -> uuid
      | None -> failwith "Invalid UUID string in s-expression.")
  | _ -> failwith "Expected atom for UUID."

type t = Uuidm.t

let of_string s =
  match Uuidm.of_string s with
  | Some uuid -> uuid
  | None -> invalid_arg "Uuid.of_string: Invalid UUID"

let to_string uuid = Uuidm.to_string uuid
let compare = Uuidm.compare
let eq u1 u2 = compare u1 u2 = 0

let gen =
  let g = Uuidm.v4_gen (Stdlib.Random.State.make_self_init ()) in
  fun () -> g ()
