open Core

type t = { uuid : Uuid.t; text : string; status : Status.t } [@@deriving sexp]

(* Test & debug *)
let pp fmt t =
  Stdlib.Format.fprintf fmt
    " uuid         : %s\n text         : %s\n status       : %a\n "
    (Uuid.to_string t.uuid) t.text Status.pp t.status

let equal t1 t2 =
  Uuid.equal t1.uuid t2.uuid
  && String.equal t1.text t2.text
  && Status.equal t1.status t2.status

(* API*)
let create ?(now = Datetime.now) text =
  let uuid = Uuid.gen () in
  let status : Status.t = Todo (now ()) in
  { uuid; status; text }

let complete ?(now = Datetime.now) t = { t with status = Done (now ()) }
let cancel ?(now = Datetime.now) t = { t with status = Cancelled (now ()) }
