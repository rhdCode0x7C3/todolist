open Base
module U = Core_unix

type t = U.tm [@@deriving sexp]

let to_float t = U.timegm t
let of_float f = U.gmtime f
let now () = U.localtime (U.time ())

let to_str_debug t =
  let open U in
  Printf.sprintf "%04d-%02d-%02d %02d:%02d:%02d" (t.tm_year + 1900)
    (t.tm_mon + 1) t.tm_mday t.tm_hour t.tm_min t.tm_sec

let pp fmt t = Stdlib.Format.fprintf fmt "%s" (to_str_debug t)
let compare t1 t2 = Float.compare (to_float t1) (to_float t2)
let equal t1 t2 = compare t1 t2 = 0
