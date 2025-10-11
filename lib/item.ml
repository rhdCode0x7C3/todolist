open Base

type status = Todo | Done of float | Cancelled of float [@@deriving sexp]

type t = { uuid : string; text : string; status : status; date_created : float }
[@@deriving sexp]

let float_of_now () = Datetime.now () |> Datetime.to_float

let create s =
  let uuid =
    ()
    |> Uuidm.v4_gen (Stdlib.Random.State.make_self_init ())
    |> Uuidm.to_string
  in
  { uuid; status = Todo; text = s; date_created = float_of_now () }

let complete t = { t with status = Done (float_of_now ()) }
let cancel t = { t with status = Cancelled (float_of_now ()) }

let to_string t =
  let status_string =
    match t.status with Todo -> "" | Done _ -> "" | Cancelled _ -> "󰜺"
  in
  Printf.sprintf "%s    %s    %s" status_string
    (t.date_created |> Datetime.of_float |> Datetime.format_date)
    t.text
