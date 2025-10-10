open Todolist

let todolist = Collection.read ()

let () =
  todolist |> Collection.to_strings |> List.iter print_endline;
  Collection.write todolist
