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

let run s () =
  let open Result in
  let open Result.Let_syntax in
  let%bind c, p = Storage.load () |> map_error ~f:(fun e -> StorageError e) in
  let new_item = Item.create s in
  let new_c = Collection.add new_item c in
  let%bind res =
    Storage.save (new_c, p) |> map_error ~f:(fun e -> StorageError e)
  in
  Ok res

let term =
  let arg_term =
    Arg.(
      required
      & pos 0 (some string) None
      & info [] ~doc:"The text of the new item")
  in
  const (fun s -> handler (fun () -> run s ())) $ arg_term

let info = Cmd.info ~doc:"Add a new todo item to your collection" "add"
let cmd = Cmd.v info term
