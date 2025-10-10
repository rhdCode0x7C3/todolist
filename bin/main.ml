open Todolist

let todolist = Collection.read ~fn:"todolist"

let () =
  todolist |> Collection.to_strings |> List.iter print_endline;
  Collection.write ~fn:"todolist" todolist
