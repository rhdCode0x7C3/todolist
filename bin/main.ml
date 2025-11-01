open Core
open Collections
open Cmdliner

(* Main entry point to the program. *)
let cmd =
  let default = Term.(ret (const (`Help (`Auto, None)))) in
  Cmd.group (Cmd.info "collections" ~doc:"A simple todo list app") ~default
  (* @@ [ Cmd_list.cmd; Cmd_add.cmd ] *)
  @@ [ Cmd_list.cmd ]

let main () = Cmd.eval' cmd
let () = if !Sys.interactive then () else Stdlib.exit (main ())
