(* Errors module *)
module Sym = Symbol
module TAst = TypedAst
module TPretty = TypedPretty

type error =
| TypeMismatch of {expected : TAst.rettyp; actual : TAst.gentype; loc : Location.location}
| IncorrectParamLength of {expected : int; actual : int; loc : Location.location}
| ExpectedFunctionIdentifier of {name : string; loc : Location.location}
| IdentifierDoesNotExist of {name : string; loc : Location.location}
| DeclCantBeVoid of {name: string; loc : Location.location}
| MissingReturnStatement
| ComparingIncompatibleTypes of {left: TAst.gentype; right : TAst.gentype; loc : Location.location}
| InvalidExpressionStmt of {loc : Location.location}
| BreakOutsideLoop of {loc : Location.location}
| ContinueOutsideLoop of {loc : Location.location}
| DuplicateFunctionName of {name : string; loc : Location.location}
| DuplicateArgumentName of {name : string; loc : Location.location}
| NoMainFunction
| MainNotReturnInt
| MainHasArguments
| NotAllPathsReturn of {name : string}
| VoidFunctionReturnsValue of {loc : Location.location}
| DuplicateRecordName of {name : string; loc : Location.location}
| DuplicateFieldName of {name : string; loc : Location.location}
| InvalidRecordType of {name : string; loc : Location.location}
| AccessingNonRecordField of {typ : TAst.rettyp; loc : Location.location}
| FieldIsNotDeclaredInRecord of {recordname : string; fieldname : string; loc : Location.location}
| RecordFieldNotDefined of {recordname : string; loc : Location.location}
| InvalidArrayTypeIndexed of {typ : TAst.rettyp; loc : Location.location}
| LengthOfUsedOnInvalidExpression of {loc : Location.location}
(* other errors to be added as needed. *)

(* Useful for printing errors *)
let error_to_string err =
  match err with
  | TypeMismatch {expected; actual; loc} -> 
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
      Printf.sprintf "Type mismatch: expected %s but found %s. \n %s" 
        (TPretty.rettyp_to_string expected) (TPretty.gentype_to_string actual) locstr
  | IncorrectParamLength {expected; actual; loc} -> 
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Incorrect Param List Length: expected %s but found %s. \n %s" 
        (string_of_int expected) (string_of_int actual) locstr
  | ExpectedFunctionIdentifier {name; loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Expected a function identifier but found a variable identifier: %s. \n %s" 
        (name) locstr
  | IdentifierDoesNotExist {name; loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Identifier \"%s\" is not declared. \n %s" 
        (name) locstr
  | DeclCantBeVoid {name; loc} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Declaration \"%s\" cannot be of type void. \n %s" 
        (name) locstr
  | MissingReturnStatement ->
    Printf.sprintf "Program is missing a return statement"
  | ComparingIncompatibleTypes {left; right; loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Expressions of incompatible types compared: %s and %s. \n %s" 
        (TPretty.gentype_to_string left) (TPretty.gentype_to_string right) locstr
  | InvalidExpressionStmt {loc; _} -> 
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Invalid Expression statement. Only assignments and function calls are accepted.\n %s" locstr
  | BreakOutsideLoop {loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Break encountered outside any loop.\n%s" locstr
  | ContinueOutsideLoop {loc; _} -> 
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Continue encountered outside any loop.\n%s" locstr
  | DuplicateFunctionName {name; loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Function name '%s' already exists \n%s" name locstr
  | DuplicateArgumentName {name; loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Argument name '%s' already exists in function \n%s" name locstr
  | NoMainFunction -> 
    Printf.sprintf "There is no main function."
  | MainNotReturnInt -> 
    Printf.sprintf "Main function does not return an int." 
  | MainHasArguments -> 
     Printf.sprintf "Main function cannot have any arguments."
  | NotAllPathsReturn {name; _} ->
    Printf.sprintf "Function %s does not always return." name
  | VoidFunctionReturnsValue {loc} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "A void function cannot return a value\n%s" locstr
  | DuplicateRecordName {name; loc} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Record name '%s' already exists \n%s" name locstr
  | DuplicateFieldName {name; loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Field name '%s' already exists in field \n%s" name locstr
  | InvalidRecordType {name; loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "No record with name '%s' is defined \n%s" name locstr
  | AccessingNonRecordField {typ; loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Attempt to access a field from a non-record type '%s'\n%s" (TPretty.rettyp_to_string typ) locstr
  | FieldIsNotDeclaredInRecord {recordname; fieldname; loc; _} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "The field '%s' is not defined in record '%s' \n%s" fieldname recordname locstr
  | RecordFieldNotDefined {recordname; loc} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "All record fields need to be defined in record '%s' \n%s" recordname locstr
  | InvalidArrayTypeIndexed {typ; loc} ->
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Attempt to index a non-array type with type '%s' \n%s" (TPretty.rettyp_to_string typ) locstr
  | LengthOfUsedOnInvalidExpression {loc} -> 
    let locstr = (PrintBox_text.to_string (Location.location_to_tree loc)) in
    Printf.sprintf "Attempt to use LengthOf on a non-applicable expression  \n%s" locstr