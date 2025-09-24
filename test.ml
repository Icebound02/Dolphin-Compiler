open OUnit2
open Translator

(*let tests = "test suite for sum" >::: [
  "empty" >:: (fun _ -> assert_equal 1 1);
]*)

let test1 = assert_equal 1 1 

let _ = run_test_tt_main test1