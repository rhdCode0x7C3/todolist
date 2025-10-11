open Base
open Todolist
open Cmdliner

let main () = Cmd.eval Commands.main_cmd
let () = if !Sys.interactive then () else Stdlib.exit (main ())
