open Base

type t = Todo of Datetime.t | Done of Datetime.t | Cancelled of Datetime.t
[@@deriving sexp, equal]

(* Debug & test functions *)
let pp fmt t =
  match t with
  | Todo dt -> Stdlib.Format.fprintf fmt "Todo %a" Datetime.pp dt
  | Done dt -> Stdlib.Format.fprintf fmt "Done %a" Datetime.pp dt
  | Cancelled dt -> Stdlib.Format.fprintf fmt "Cancelled %a" Datetime.pp dt
