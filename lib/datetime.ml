open Base
module U = Core_unix

type t = U.tm [@@deriving sexp]

let to_float t = U.timegm t
let of_float f = U.gmtime f
let now () = U.localtime (U.time ())
let year t = t.U.tm_year + 1900
let month t = t.U.tm_mon + 1
let mday t = t.U.tm_mday
let hour t = t.U.tm_hour
let min t = t.U.tm_min
let sec t = t.U.tm_sec

let month_name = function
  | 1 -> "January"
  | 2 -> "February"
  | 3 -> "March"
  | 4 -> "April"
  | 5 -> "May"
  | 6 -> "June"
  | 7 -> "July"
  | 8 -> "August"
  | 9 -> "September"
  | 10 -> "October"
  | 11 -> "November"
  | 12 -> "December"
  | _ -> failwith "Not a valid month number."

let format_date ?(long = false) t =
  if long then
    Printf.sprintf "%04d-%02d-%02d %02d:%02d:%02d" (year t) (month t) (mday t)
      (hour t) (min t) (sec t)
  else Printf.sprintf "%02d %s %04d" (mday t) (month_name @@ month t) (year t)

let pp fmt t =
  Stdlib.Format.fprintf fmt "%04d-%02d-%02d %02d:%02d:%02d" (year t) (month t)
    (mday t) (hour t) (min t) (sec t)

let compare t1 t2 = Float.compare (to_float t1) (to_float t2)
let equal t1 t2 = compare t1 t2 = 0
