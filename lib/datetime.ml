open Base

type t = Unix.tm

let to_float t =
  let f, _ = Unix.mktime t in
  f

let of_float f = Unix.gmtime f
let now () = Unix.localtime (Unix.time ())
let year t = t.Unix.tm_year + 1900
let month t = t.Unix.tm_mon + 1
let mday t = t.Unix.tm_mday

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

let formatted_date t =
  Printf.sprintf "%02d %s %04d" (mday t) (month_name @@ month t) (year t)
