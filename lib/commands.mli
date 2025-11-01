open Cmdliner

val exit_ok : int
val exit_error : int

module type COMMAND = sig
  type error

  val run : unit -> (unit, error) Result.t
  val handler : (unit -> (unit, error) Result.t) -> int
  val cmd : int Cmd.t
end

