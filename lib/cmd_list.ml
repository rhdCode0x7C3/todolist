open Core
open Cmdliner
open Cmdliner.Term

module Cmd_list : Commands.COMMAND = struct
  type error = StorageError of Storage.error | DisplayError of Display.error

  let run () =
    let open Result in
    let open Result.Let_syntax in
    let%bind c, _ = Storage.load () |> map_error ~f:(fun e -> StorageError e) in
    Display.collection c |> map_error ~f:(fun e -> DisplayError e)

  let handler result =
    match result () with
    | Ok () -> Commands.exit_ok
    | Error _ ->
        print_endline "Other error";
        Commands.exit_error

  let term = run |> handler |> const
  let info = Cmd.info ~doc:"Print a collection of items to the console" "list"
  let cmd = Cmd.v info term
end

include Cmd_list
