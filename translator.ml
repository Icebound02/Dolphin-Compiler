module TAst = TypedAst
open CfgBuilder
open Ll


exception Unimplemented (* your code should eventually compile without this exception *)


let translate_expr (expr:TAst.expr) : cfg_builder = match expr with
| TAst.Integer {int = i} ->  raise Unimplemented
| _ -> raise Unimplemented


let translate_prog prog = raise Unimplemented


