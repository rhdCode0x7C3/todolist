open Base

type config = {
  date_format : [ `Short | `Long ];
  use_icons : bool;
  max_width : int;
}

let default = { date_format = `Short; use_icons = true; max_width = 40 }

let fix_length s n =
  let diff = n - String.length s in
  if diff > 0 then String.pad_right s ~len:n
  else if diff < 0 then String.drop_suffix s (diff * -1)
  else s

let text text = fix_length text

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
  | _ -> failwith "Invalid month."

let datetime fmt (dt : Datetime.t) =
  match fmt with
  | `Short ->
      Printf.sprintf "%02d-%02d-%04d" (dt.tm_year + 1900) (dt.tm_mon + 1)
        dt.tm_mday
  | `Long ->
      Printf.sprintf "%02d %s %04d" dt.tm_mday
        (month_name (dt.tm_mon + 1))
        (dt.tm_year + 1900)

let status ~icons (status : Item.status) =
  match status with
  | Todo -> if icons then "" else "T"
  | Done _ -> if icons then "" else "D"
  | Cancelled _ -> if icons then "󰜺" else "C"

let item config (item : Item.t) =
  Printf.sprintf "%s %s %s"
    (datetime config.date_format item.date_created)
    (text item.text config.max_width)
    (status ~icons:config.use_icons item.status)
