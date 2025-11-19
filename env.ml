(* Env module *)

(* Compilers lecture demo 2025-09-18 *)
(* Based on the version in the lecture slides on 2025-09-16; with some fixes to make it work for 2025 *)

module TAst = TypedAst
module Sym = Symbol


type varOrFun =
| Var of TAst.typ
| Fun of TAst.funtype

type environment = { vars_and_funs : varOrFun Sym.Table.t
                   ; recdecls : TAst.program_fragment Sym.Table.t
                   ; errors : Errors.error list ref
                   ; is_inside_fororwhile : bool
                   ; all_paths_has_return : bool
                   ; function_ret_type : TAst.rettyp}


(* create an initial environment with the given functions defined *)
let make_env function_types records =
      let emp = Sym.Table.empty in (* empty environment *)
      let funenv =
        List.fold_left (fun env (fsym, ftp)
          -> Sym.Table.add fsym (Fun ftp) env) emp function_types in
      let recenv = List.fold_left (fun env (rcname, rc)
          -> Sym.Table.add rcname rc env) emp records
      in {vars_and_funs = funenv; recdecls = recenv; errors = ref []; is_inside_fororwhile = false; all_paths_has_return = false; function_ret_type = TAst.Void}

(* insert a local declaration into the environment *)
let insert_local_decl env sym typ = 
  {env with vars_and_funs = Sym.Table.add sym (Var typ) env.vars_and_funs}

(* Insert a local function into the environment *)
let insert_local_func env sym funtype =
  {env with vars_and_funs = Sym.Table.add sym (Fun funtype) env.vars_and_funs}
  
(* lookup variables and functions. Note: it must first look for a local variable and if not found then look for a function. *)
let lookup_var_fun env sym = 
  Sym.Table.find_opt sym env.vars_and_funs

  let lookup_record env sym =
    Sym.Table.find_opt sym env.recdecls

let insert_record env sym recdecl =
  {env with recdecls = Sym.Table.add sym recdecl env.recdecls}