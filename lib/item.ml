open Base

type status = Todo | Done | Cancelled [@@deriving sexp]

let string_of_uuid uuid = Uuidm.to_string uuid

type t = { uuid : string; text : string; status : status; date_created : float }
[@@deriving sexp]

let create s =
  let uuid =
    () |> Uuidm.v4_gen (Stdlib.Random.State.make_self_init ()) |> string_of_uuid
  in
  {
    uuid;
    status = Todo;
    text = s;
    date_created = Datetime.to_float (Datetime.now ());
  }

let complete t = { t with status = Done }
let cancel t = { t with status = Cancelled }

let to_string t =
  let status_string =
    match t.status with Todo -> "" | Done -> "" | Cancelled -> "󰜺"
  in
  Printf.sprintf "%s    %s    %s" status_string
    (t.date_created |> Datetime.of_float |> Datetime.formatted_date)
    t.text
