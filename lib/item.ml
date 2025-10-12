open Base

type status = Todo | Done of Datetime.t | Cancelled of Datetime.t
[@@deriving sexp, equal]

type t = {
  uuid : Uuid.t;
  text : string;
  status : status;
  date_created : Datetime.t;
}
[@@deriving sexp]

let create ?(now = Datetime.now) s =
  let uuid = Uuid.gen () in
  { uuid; status = Todo; text = s; date_created = now () }

let complete t = { t with status = Done (Datetime.now ()) }
let cancel t = { t with status = Cancelled (Datetime.now ()) }

let to_string t =
  let status_string =
    match t.status with Todo -> "" | Done _ -> "" | Cancelled _ -> "󰜺"
  in
  Printf.sprintf "%s    %s    %s" status_string
    (t.date_created |> Datetime.format_date)
    t.text

let pp fmt t =
  Stdlib.Format.fprintf fmt
    " uuid         : %s\n\
    \ text         : %s\n\
    \ status       : %s\n\
    \ date_created : %s\n"
    (Uuid.to_string t.uuid) t.text
    (match t.status with
    | Todo -> "Todo"
    | Done dt -> Datetime.format_date ~long:true dt
    | Cancelled dt -> Datetime.format_date ~long:true dt)
    (Datetime.format_date ~long:true t.date_created)

let equal t1 t2 =
  Uuid.eq t1.uuid t2.uuid
  && String.equal t1.text t2.text
  && equal_status t1.status t2.status
  && Datetime.equal t1.date_created t2.date_created
