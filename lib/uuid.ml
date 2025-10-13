open Base
open Sexplib

type t = Uuidm.t

(* Serialization *)
let sexp_of_t uuid = Sexp.Atom (Uuidm.to_string uuid)

let t_of_sexp = function
  | Sexp.Atom s -> (
      match Uuidm.of_string s with
      | Some uuid -> uuid
      | None -> failwith "Invalid UUID string in s-expression.")
  | _ -> failwith "Expected atom for UUID."

(* Test & debug *)
let compare = Uuidm.compare
let equal u1 u2 = compare u1 u2 = 0
let pp fmt t = Stdlib.Format.fprintf fmt "%s" (Uuidm.to_string t)

(* API *)
let gen =
  let g = Uuidm.v4_gen (Stdlib.Random.State.make_self_init ()) in
  fun () -> g ()

let to_string = Uuidm.to_string ~upper:false

let of_string s =
  match Uuidm.of_string ~pos:0 s with
  | Some s -> s
  | None -> failwith "UUID parse error."
