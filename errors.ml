(* Errors module *)
module Sym = Symbol
module TAst = TypedAst
module TPretty = TypedPretty

type error =
| TypeMismatch of {expected : TAst.rettyp; actual : TAst.rettyp}
| IncorrectParamLength of {expected : int; actual : int}
| FunParamTypeMismatch of {expected : TAst.rettyp; actual : TAst.rettyp}
| ExpectedFunctionIdentifier of {name : string}
| IdentifierDoesNotExist of {name : string}
| DeclCantBeVoid of {name: string}
| MissingReturnStatement
| InvalidBinOpOperation of {left: TAst.rettyp; right : TAst.rettyp}
(* other errors to be added as needed. *)

(* Useful for printing errors *)
let error_to_string err =
  match err with
  | TypeMismatch {expected; actual; _} -> 
      Printf.sprintf "Type mismatch: expected %s but found %s." 
        (TPretty.rettyp_to_string expected) (TPretty.rettyp_to_string actual)
  | IncorrectParamLength {expected; actual; _} -> 
    Printf.sprintf "Incorrect Param List Length: expected %s but found %s." 
        (string_of_int expected) (string_of_int actual)
  | FunParamTypeMismatch {expected; actual; _} ->
    Printf.sprintf "Type mismatch in function parameter call: expected %s but found %s." 
        (TPretty.rettyp_to_string expected) (TPretty.rettyp_to_string actual)
  | ExpectedFunctionIdentifier {name; _} ->
    Printf.sprintf "Expected a function identifier but found a variable identifier: %s." 
        (name)
  | IdentifierDoesNotExist {name; _} ->
    Printf.sprintf "Identifier \"%s\" is not declared" 
        (name)
  | DeclCantBeVoid {name; _} ->
    Printf.sprintf "Declaration \"%s\" cannot be of type void" 
        (name)
  | MissingReturnStatement ->
    Printf.sprintf "Program is missing a return statement" 
  | InvalidBinOpOperation {left; right; _} ->
    Printf.sprintf "Invalid left %s and right %s type for Binary Operation." 
        (TPretty.rettyp_to_string left) (TPretty.rettyp_to_string right)

    