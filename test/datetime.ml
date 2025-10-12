open Alcotest
open Collections

let datetime_testable = testable Datetime.pp Datetime.equal
let mock_time = Datetime.of_float 0.

let to_float () =
  let expected = 0. in
  let actual = Datetime.to_float mock_time in
  check (float 1e-10) "Zero epoch" expected actual

let of_float () =
  let expected = mock_time in
  let actual = Datetime.of_float 0. in
  check datetime_testable "Zero epoch" expected actual

let () =
  run "Datetime" [ ("Conversion", [ test_case "to_float" `Quick to_float ]) ]
