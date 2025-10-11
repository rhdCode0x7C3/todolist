open Base
open Cmdliner
open Cmdliner.Term

let print_collection =
  "todolist" |> Collection.read |> Collection.to_strings
  |> List.iter ~f:Stdio.print_endline

let print_collection_cmd =
  let term = Term.const (fun () -> print_collection) $ Term.const () in
  Cmd.v (Cmd.info ~doc:"Print a collection of items to the console" "list") term

let main_cmd =
  Cmd.group
    (Cmd.info "todolist" ~doc:"A simple todo list app")
    [ print_collection_cmd ]
