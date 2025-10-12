open Base

type status = Todo | Done of Datetime.t | Cancelled of Datetime.t
[@@deriving sexp, equal]

let pp_status fmt status =
  match status with
  | Todo -> Stdlib.Format.fprintf fmt "Todo"
  | Done dt -> Stdlib.Format.fprintf fmt "Done %a" Datetime.pp dt
  | Cancelled dt -> Stdlib.Format.fprintf fmt "Cancelled %a" Datetime.pp dt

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

let pp fmt t =
  Stdlib.Format.fprintf fmt
    " uuid         : %s\n\
    \ text         : %s\n\
    \ status       : %a\n\
    \ date_created : %a\n"
    (Uuid.to_string t.uuid) t.text pp_status t.status Datetime.pp t.date_created

let equal t1 t2 =
  Uuid.eq t1.uuid t2.uuid
  && String.equal t1.text t2.text
  && equal_status t1.status t2.status
  && Datetime.equal t1.date_created t2.date_created
