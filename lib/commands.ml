open Core
open Cmdliner
open Cmdliner.Term

let exit_ok = 0

(* Print the collection to the console. *)
let cmd_list =
  let handler result =
    match result with
    | Ok v -> v
    | Error `Display ->
        print_endline "Failed to display the output";
        1
    | Error `Storage ->
        print_endline "Storage error";
        2
    | Error _ ->
        print_endline "Other error";
        3
  in
  let list () =
    let open Result in
    map (Storage.load ()) ~f:(fun (c, _) -> c) >>= Display.collection
  in
  let term = Term.const (handler list) $ Term.const () in
  Cmd.v (Cmd.info ~doc:"Print a collection of items to the console" "list") term

(* Add a new item to the collection. *)
(* let cmd_add = *)
(*   let add s = *)
(*     let collection, path = Storage.load Config.get.data_path in *)
(*     let new_item = Item.create s in *)
(*     let new_collection = Collection.add new_item collection in *)
(*     Storage.save (new_collection, path); *)
(*     exit_ok *)
(*   in *)
(*   let add_term = *)
(*     let add_main_term = Term.const add in *)
(*     let add_arg_term = *)
(*       Arg.( *)
(*         required *)
(*         & pos 0 (some string) None *)
(*         & info [] ~doc:"The text of the new item.") *)
(*     in *)
(*     add_main_term $ add_arg_term *)
(*   in *)
(*   Cmd.v (Cmd.info ~doc:"Add a new item to the collection." "add") add_term *)
