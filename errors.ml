(* Errors module *)
module Sym = Symbol
module TAst = TypedAst
module TPretty = TypedPretty

type error =
| TypeMismatch of {expected : TAst.rettyp; actual : TAst.rettyp; loc : Location.location}
| IncorrectParamLength of {expected : int; actual : int; loc : Location.location}
| ExpectedFunctionIdentifier of {name : string; loc : Location.location}
| IdentifierDoesNotExist of {name : string; loc : Location.location}
| DeclCantBeVoid of {name: string; loc : Location.location}
| MissingReturnStatement
| ComparingIncompatibleTypes of {left: TAst.rettyp; right : TAst.rettyp; loc : Location.location}
| InvalidExpressionStmt of {loc : Location.location}
| BreakOutsideLoop of {loc : Location.location}
| ContinueOutsideLoop of {loc : Location.location}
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
  | ExpectedFunctionIdentifier {name; loc; _} ->
    Printf.sprintf "Expected a function identifier but found a variable identifier: %s." 
        (name)
  | IdentifierDoesNotExist {name; loc; _} ->
    Printf.sprintf "Identifier \"%s\" is not declared" 
        (name)
  | DeclCantBeVoid {name; loc} ->
    Printf.sprintf "Declaration \"%s\" cannot be of type void" 
        (name)
  | MissingReturnStatement ->
    Printf.sprintf "Program is missing a return statement"
  | ComparingIncompatibleTypes {left; right; loc; _} ->
    Printf.sprintf "Expressions of incompatible types compared: %s and %s." 
        (TPretty.rettyp_to_string left) (TPretty.rettyp_to_string right)
  | InvalidExpressionStmt {loc; _} -> 
    Printf.sprintf "Invalid Expression statement. Only assignments and function calls are accepted."
  | BreakOutsideLoop {loc; _} -> 
    Printf.sprintf "Break encountered outside any loop."
  | ContinueOutsideLoop {loc; _} -> 
    Printf.sprintf "Continue encountered outside any loop"
    

    