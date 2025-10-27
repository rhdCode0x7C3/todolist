open Core
open Collections
open Cmdliner

(* Main entry point to the program. *)
let cmd =
  let default = Term.(ret (const (`Help (`Auto, None)))) in
  Cmd.group (Cmd.info "collections" ~doc:"A simple todo list app") ~default
  (* @@ [ Commands.cmd_list; Commands.cmd_add ] *)
  @@ [ Commands.cmd_list ]

let main () = Cmd.eval' cmd
let () = if !Sys.interactive then () else Stdlib.exit (main ())
