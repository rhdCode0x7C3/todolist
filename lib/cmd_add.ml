open Core
open Cmdliner
open Cmdliner.Term

(* Add a new item to the collection. *)
type error = StorageError of Storage.error

let handler result =
  match result () with
  | Ok () -> Commands.exit_ok
  | Error _ ->
      print_endline "Other error";
      Commands.exit_error

let run s =
  let open Result in
  let open Result.Let_syntax in
  let%bind c, p = Storage.load () |> map_error ~f:(fun e -> StorageError e) in
  let new_item = Item.create s in
  let new_c = Collection.add new_item c in
  Storage.save (new_c, p)

(* let cmd = *)
(*   let add s = *)
(*     let collection, path = *)
(*       match Storage.load () with *)
(*       | Ok (c, p) -> (c, p) *)
(*       | Error _ -> failwith "error" *)
(*     in *)
(*     let new_item = Item.create s in *)
(*     let new_collection = Collection.add new_item collection in *)
(*     Storage.save (new_collection, path); *)
(*     Commands.exit_ok *)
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
