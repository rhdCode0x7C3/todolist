open Core
module U = Core_unix

type t = U.tm [@@deriving sexp]

(*Debug & test functions *)

let compare t1 t2 = Float.compare (U.timegm t1) (U.timegm t2)
let equal t1 t2 = compare t1 t2 = 0

let pp fmt t =
  let to_str_debug t =
    let open U in
    Printf.sprintf "%04d-%02d-%02d %02d:%02d:%02d" (t.tm_year + 1900)
      (t.tm_mon + 1) t.tm_mday t.tm_hour t.tm_min t.tm_sec
  in
  Stdlib.Format.fprintf fmt "%s" (to_str_debug t)

(* API functions *)
let now () = U.localtime (U.time ())
