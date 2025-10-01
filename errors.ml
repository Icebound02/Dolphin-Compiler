(* Errors module *)
module Sym = Symbol
module TAst = TypedAst
module TPretty = TypedPretty

type error =
| TypeMismatch of {expected : TAst.rettyp; actual : TAst.rettyp}
| IncorrectParamLength of {expected : int; actual : int}
| ExpectedFunctionIdentifier of {name : string}
| IdentifierDoesNotExist of {name : string}
| DeclCantBeVoid of {name: string}
| MissingReturnStatement
| ComparingIncompatibleTypes of {left: TAst.rettyp; right : TAst.rettyp}
| InvalidExpressionStmt
| BreakOutsideLoop
| ContinueOutsideLoop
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
  | ComparingIncompatibleTypes {left; right; _} ->
    Printf.sprintf "Expressions of incompatible types compared: %s and %s" 
        (TPretty.rettyp_to_string left) (TPretty.rettyp_to_string right)
  | InvalidExpressionStmt -> Printf.sprintf "Invalid Expression statement. Only assignments and function calls are accepted "
  | BreakOutsideLoop -> Printf.sprintf "Break encountered outside any loop." 
  | ContinueOutsideLoop -> Printf.sprintf "Continue encountered outside any loop." 
    

    