open Core
open Cmdliner
open Cmdliner.Term

(* Print the collection to the console. *)
let print_collection_cmd =
  let print_collection () =
    let collection, _ = Storage.load Config.get.data_path in
    Display.collection collection |> Stdio.print_endline
  in
  let term = Term.const print_collection $ Term.const () in
  Cmd.v (Cmd.info ~doc:"Print a collection of items to the console" "list") term

(* Add a new item to the collection. *)
let add_cmd =
  let add s =
    let collection, path = Storage.load Config.get.data_path in
    let new_item = Item.create s in
    let new_collection = Collection.add new_item collection in
    Storage.save (new_collection, path)
  in
  let add_term =
    let add_main_term = Term.const add in
    let add_arg_term =
      Arg.(
        required
        & pos 0 (some string) None
        & info [] ~doc:"The text of the new item.")
    in
    add_main_term $ add_arg_term
  in
  Cmd.v (Cmd.info ~doc:"Add a new item to the collection." "add") add_term

(* Main entry point to the program. *)
let main_cmd =
  Cmd.group
    (Cmd.info "collections" ~doc:"A simple todo list app")
    [ print_collection_cmd; add_cmd ]
