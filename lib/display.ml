open Base

type uuid_config = { max_length : int option }
type text_config = { max_length : int option }
type status_config = { use_icons : bool; date_format : Datetime.t -> string }

type item_config = {
  uuid : uuid_config option;
  text : text_config option;
  status : status_config option;
  orientation : [ `Horizontal | `Vertical ];
}

let list_view =
  let open Core_unix in
  let date_format dt =
    Printf.sprintf "%02d-%02d-%04d" dt.tm_mday (dt.tm_mon + 1)
      (dt.tm_year + 1900)
  in
  {
    uuid = None;
    text = Some { max_length = Some 40 };
    status = Some { use_icons = true; date_format };
    orientation = `Horizontal;
  }

let item_view =
  let open Core_unix in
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
  in
  let date_format dt =
    Printf.sprintf "%02d %s %04d" dt.tm_mday
      (dt.tm_mon + 1 |> month_name)
      (dt.tm_year + 1900)
  in
  {
    uuid = Some { max_length = None };
    (* UUID is displayed without truncation *)
    text = Some { max_length = None };
    (* Text is displayed without truncation *)
    status = Some { use_icons = false; date_format };
    orientation = `Vertical;
  }

let default = list_view

let fix_length s n =
  let diff = n - String.length s in
  if diff > 0 then String.pad_right s ~len:n
  else if diff < 0 then String.drop_suffix s (diff * -2) |> String.append "…"
  else s

let text text = fix_length text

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
