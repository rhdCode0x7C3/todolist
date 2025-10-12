open Base
open Cmdliner
open Cmdliner.Term

let print_collection () =
  "todolist" |> Collection.read |> Collection.to_strings
  |> List.iter ~f:Stdio.print_endline

let print_collection_cmd =
  let term = Term.const print_collection $ Term.const () in
  Cmd.v (Cmd.info ~doc:"Print a collection of items to the console" "list") term

let add s =
  let fn = "todolist" in
  let collection = fn |> Collection.read in
  Collection.write fn (Collection.add (Item.create s) collection)

let add_main_term = Term.const add

let add_arg_term =
  Arg.(
    required
    & pos 0 (some string) None
    & info [] ~doc:"The text of the new item.")

let add_term = add_main_term $ add_arg_term

let add_cmd =
  Cmd.v (Cmd.info ~doc:"Add a new item to the collection." "add") add_term

let main_cmd =
  Cmd.group
    (Cmd.info "collections" ~doc:"A simple todo list app")
    [ print_collection_cmd; add_cmd ]
