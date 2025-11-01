open Cmdliner

let exit_ok = 0
let exit_error = 1

module type COMMAND = sig
  type error

  val run : unit -> (unit, error) Result.t
  val handler : (unit -> (unit, error) Result.t) -> int
  val cmd : int Cmd.t
end
