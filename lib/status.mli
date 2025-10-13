open Base

type t = Todo of Datetime.t | Done of Datetime.t | Cancelled of Datetime.t
[@@deriving sexp, equal]

(* Debug & test *)
val pp : Formatter.t -> t -> unit
