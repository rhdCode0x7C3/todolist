(* Disable compiler warnings for unused types - remove this eventually! *)
(* [@@@warning "-37"] *)

type status = Todo | Done | Cancelled
type t = { text : string; status : status; date_created : Datetime.t }

let create s = { status = Todo; text = s; date_created = Datetime.now () }
let complete t = { t with status = Done }
let cancel t = { t with status = Cancelled }

let to_string item =
  let status_string =
    match item.status with Todo -> "" | Done -> "" | Cancelled -> "󰜺"
  in
  Printf.sprintf "%s    %s    %s" status_string
    (Datetime.formatted_date item.date_created)
    item.text
