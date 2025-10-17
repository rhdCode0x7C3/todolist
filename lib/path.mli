open Core

type t [@@deriving sexp]

(* Errors *)
type validation_error = Permissions | Infinite_recursion

(* Results *)
type path_validation = (t, validation_error) Result.t

(* Test & debug *)
val pp : Formatter.t -> t -> unit

val paths : unit -> t list

(* Conversion *)
val to_string : t -> string
val of_string : string -> t

(* API *)
val validate : t -> path_validation
