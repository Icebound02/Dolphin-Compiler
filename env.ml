(* Env module *)

(* Compilers lecture demo 2025-09-18 *)
(* Based on the version in the lecture slides on 2025-09-16; with some fixes to make it work for 2025 *)

(* This file is incomplete, see multiple placeholders raising Unimplemented *)

exception Unimplemented (* your code should eventually compile without this exception *)
module TAst = TypedAst
module Sym = Symbol


type varOrFun =
| Var of TAst.typ
| Fun of TAst.funtype

type environment = { vars_and_funs : varOrFun Sym.Table.t
                   ; errors : Errors.error list ref}


(* create an initial environment with the given functions defined *)
let make_env function_types =
      let emp = Sym.Table.empty in (* empty environment *)
      let env =
        List.fold_left (fun env (fsym, ftp)
          -> Sym.Table.add fsym (Fun ftp) env) emp function_types
      in {vars_and_funs = env; errors = ref []}

(* insert a local declaration into the environment *)
let insert_local_decl env sym typ = raise Unimplemented

(* lookup variables and functions. Note: it must first look for a local variable and if not found then look for a function. *)
let lookup_var_fun env sym = raise Unimplemented