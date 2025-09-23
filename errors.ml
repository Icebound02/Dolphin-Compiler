(* Errors module *)
module Sym = Symbol
module TAst = TypedAst
module TPretty = TypedPretty

type error =
| TypeMismatch of {expected : TAst.rettyp; actual : TAst.rettyp}
| InccorrectParamLength of {expected : int; actual : int}
(* other errors to be added as needed. *)

(* Useful for printing errors *)
let error_to_string err =
  match err with
  | TypeMismatch {expected; actual; _} -> 
      Printf.sprintf "Type mismatch: expected %s but found %s." 
        (TPretty.rettyp_to_string expected) (TPretty.rettyp_to_string actual)
  | InccorrectParamLength {expected; actual; _} -> 
    Printf.sprintf "Incorrect Param List Length: expected %s but found %s." 
        (string_of_int expected) (string_of_int actual)