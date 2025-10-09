open Todolist

let () = Collection.read () |> Collection.to_strings |> List.iter print_endline
