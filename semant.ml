(* Compilers lecture demo 2025-09-18 *)

(* This file is incomplete, see multiple placeholders raising Unimplemented *)

module TAst = TypedAst

exception Unimplemented

let typecheck_typ = function
| Ast.Int -> TAst.Int
| Ast.Bool -> TAst.Bool

let typecheck_binop = function
| Ast.Plus -> TAst.Plus
| Ast.Minus -> TAst.Minus
| Ast.Mul -> TAst.Mul
| Ast.Div -> TAst.Div
| Ast.Rem -> TAst.Rem
| Ast.Lt -> TAst.Lt
| Ast.Le -> TAst.Le
| Ast.Gt -> TAst.Gt
| Ast.Ge -> TAst.Ge
| Ast.Lor -> TAst.Lor
| Ast.Land -> TAst.Land
| Ast.Eq -> TAst.Eq
| Ast.NEq -> TAst.NEq



(* should return a pair of a typed expression and its inferred type. you can/should use typecheck_expr inside infertype_expr. *)
let rec infertype_expr env expr : (TAst.expr * TAst.rettyp) =
  match expr with
  | Ast.Integer {int = i} -> TAst.Integer {int = i}, RetTyp Int
  | Ast.Boolean {bool = b} -> TAst.Boolean {bool = b}, RetTyp Bool
    | Ast.BinOp {left = lexpr; op = bop; right = rexpr;} -> (
      match bop with
        | Plus| Minus | Mul | Div | Rem -> 
          let ltexpr = typecheck_expr env lexpr (RetTyp Int) in
          let rtexpr = typecheck_expr env rexpr (RetTyp Int) in 
          TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = TAst.Int}, RetTyp Int
        | Lt | Le | Gt | Ge -> 
          let ltexpr = typecheck_expr env lexpr (RetTyp Int) in
          let rtexpr = typecheck_expr env rexpr (RetTyp Int) in 
          TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = TAst.Bool}, RetTyp Bool
        | Eq | NEq -> 
          let (ltexpr, ltype) = infertype_expr env lexpr in 
          let (rtexpr, rtype) = infertype_expr env rexpr in 
            (match (ltype, rtype) with
              | RetTyp Int, RetTyp Int | RetTyp Bool, RetTyp Bool -> 
                    TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = TAst.Bool}, RetTyp Bool
              | _ -> 
                    env.errors := !(env.errors) @ [Errors.ComparingIncompatibleTypes {left = ltype; right = rtype}] ;
                    TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = ErrorType}, RetTyp ErrorType)
        | Lor | Land -> 
          let ltexpr = typecheck_expr env lexpr (RetTyp Bool) in 
          let rtexpr = typecheck_expr env rexpr (RetTyp Bool) in
          TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = TAst.Bool}, RetTyp Bool)                                   
  | Ast.UnOp {op = unop; operand = expr} -> 
      (
        match unop with 
          | Neg -> 
            let texpr = typecheck_expr env expr (RetTyp Int) in 
            TAst.UnOp {op = TAst.Neg; operand = texpr; tp = TAst.Int}, RetTyp Int
          | Lnot -> 
            let texpr = typecheck_expr env expr (RetTyp Bool) in 
            TAst.UnOp {op = TAst.Lnot; operand = texpr; tp = TAst.Bool}, RetTyp Bool
      )
  | Ast.Lval lval -> 
    let tlvl, tp = infertype_lval env lval in TAst.Lval tlvl, tp
  | Ast.Assignment {lvl = lval; rhs = expr} -> 
    let tlvl, lvltp = infertype_lval env lval in 
    let texpr, exprt = infertype_expr env expr in 
    (
      match (lvltp, exprt) with
        | RetTyp Int, RetTyp Int -> 
            TAst.Assignment {lvl = tlvl; rhs = texpr; tp = TAst.Int}, exprt
        | RetTyp Bool, RetTyp Bool -> 
            TAst.Assignment {lvl = tlvl; rhs = texpr; tp = TAst.Bool}, exprt
        | _ -> 
            typecheck_expr env expr lvltp, RetTyp ErrorType
    )
  | Ast.Call {fname = (Ident i); args = exprls} -> 
      let f = Env.lookup_var_fun env (Symbol.symbol i.name) in 
            let tident = TAst.Ident {sym = Symbol.symbol i.name} in (* Convert the ident to a Typed ast ident*)
            let targs = List.map (fun x -> let texpr, _ = infertype_expr env x in texpr) exprls in (* Convert all the expr params to typed ast expr params*)
                (
                  match f with
                    | Some (Fun (FunTyp {ret = rtp; params = prmls})) -> 
                      let l1_length = List.length exprls in (*Actual length of the expr parameter list*) 
                      let l2_length = List.length prmls in (*Expected Length of the parameters*)
                      if l1_length <> l2_length (*Check if the actual params length matches the expected*)
                        then 
                          let _ = env.errors := !(env.errors) @ [Errors.IncorrectParamLength {expected = l2_length; actual = l1_length}] in (* Update the environment with the errors*)
                          TAst.Call {fname = tident; args = targs; tp = rtp}, rtp 
                        else                     
                          let is_param_types_correct = List.for_all2 
                          (fun (TAst.Param {typ = tp; _}) y ->
                            let _, typ = infertype_expr env y in 
                              if typ <> RetTyp tp
                                then let _ = env.errors := !(env.errors) @ [Errors.TypeMismatch {expected = RetTyp tp; actual = typ}] in
                                  false
                                else 
                                    true
                                ) prmls exprls in
                          if not is_param_types_correct 
                            then  TAst.Call {fname = tident; args = targs; tp = RetTyp TAst.ErrorType}, RetTyp TAst.ErrorType 
                            else TAst.Call {fname = tident; args = targs; tp = rtp}, rtp    
                  | Some (Var _) -> (* This is the case where a variable identifier is used as a function call - not allowed*)
                        env.errors := !(env.errors) @ [Errors.ExpectedFunctionIdentifier {name = i.name}] ;
                        TAst.Call {fname = tident; args = targs; tp = RetTyp TAst.ErrorType}, RetTyp TAst.ErrorType 
                  | None -> (* Case where the identifier was not found in the environment. *)
                        env.errors := !(env.errors) @ [Errors.IdentifierDoesNotExist {name = i.name}] ;
                        TAst.Call {fname = tident; args = targs; tp = RetTyp TAst.ErrorType}, RetTyp TAst.ErrorType 
                )



  and infertype_lval env lvl : (TAst.lval * TAst.rettyp) =
  match lvl with
  | Var (Ident i) -> 
    let r = Env.lookup_var_fun env (Symbol.symbol i.name) in 
    (
      match r with 
        | Some varOrFun -> 
          (
            match varOrFun with 
              | Var (t) ->  
                  TAst.Var {ident = (Ident {sym = Symbol.symbol i.name}); tp = t}, RetTyp t
              | Fun (_) -> 
                  TAst.Var {ident = (Ident {sym = Symbol.symbol i.name}); tp = ErrorType}, RetTyp ErrorType
          ) 
        | None -> 
          TAst.Var {ident = (Ident {sym = Symbol.symbol i.name}); tp = ErrorType}, RetTyp ErrorType
    )
(* checks that an expression has the required type tp by inferring the type and comparing it to tp. *)
and typecheck_expr (env : Env.environment) expr (tp:TAst.rettyp) : TAst.expr =
  let texpr, texprtp = infertype_expr env expr in
  if texprtp <> tp then 
    env.errors := !(env.errors) @ [Errors.TypeMismatch {expected = tp; actual = texprtp}] ;
  texpr


let typecheck_single_declaration (dec : Ast.single_declaration) (env : Env.environment) : (Env.environment * TAst.single_declaration) =
  match dec with
  | Declaration {name = Ident id; tp = t; body = exp} -> 
    (
      match t with
      | Some typ -> 
        let tTyp = typecheck_typ typ in let texpr = typecheck_expr env exp (RetTyp tTyp) in 
        Env.insert_local_decl env (Symbol.symbol id.name) tTyp, TAst.Declaration {name = (Ident {sym = Symbol.symbol id.name}); tp = tTyp; body = texpr}
      | None -> 
        let (texpr, typ) = infertype_expr env exp in 
        (
          match typ with
            | Void -> 
              env.errors := !(env.errors) @ [Errors.DeclCantBeVoid {name = id.name}];
              env, TAst.Declaration  {name = (Ident {sym = Symbol.symbol id.name}); tp = ErrorType; body = texpr} (* Case where a decl is void - Not valid!*) (*Dont update the env*)
            | RetTyp t -> 
              Env.insert_local_decl env (Symbol.symbol id.name) t, TAst.Declaration  {name = (Ident {sym = Symbol.symbol id.name}); tp = t; body = texpr}  
        )
  )

let typecheck_declaration_block( decl_block : Ast.declaration_block) (env : Env.environment) : (Env.environment * TAst.declaration_block) =
match decl_block with
  | DeclBlock ls -> let (up_env, typed_sd_ls) = List.fold_left (fun (e, typed_sd) sd -> let (updated_env, tsd) = typecheck_single_declaration sd e 
  in (updated_env, typed_sd @ [tsd])) (env, []) ls 
  in let tdecl_block = TAst.DeclBlock typed_sd_ls in (up_env, tdecl_block)

let typecheck_for_init (env : Env.environment) (fi : Ast.for_init) : (Env.environment * TAst.for_init) =
  match fi with
  | FIDecl db -> 
    let upenv, tdeclb = typecheck_declaration_block db env in
    upenv, TAst.FIDecl tdeclb
  | FIExpr exp -> 
    let texp, _ =  infertype_expr env exp in 
    env, TAst.FIExpr texp



(* should check the validity of a statement and produce the corresponding typed statement. Should use typecheck_expr and/or infertype_expr as necessary. *)
let rec typecheck_statement env stm : (Env.environment * TAst.statement) =
  match stm with
  | Ast.VarDeclStm decl_block -> 
    let (updated_env, td_block) = typecheck_declaration_block decl_block env in updated_env, VarDeclStm td_block
  | ExprStm {expr = exp} -> 
    (
      match exp with
        | Some e -> let (texpr, _) = infertype_expr env e in (match e with
          | Ast.Assignment _ | Call _ ->  env, TAst.ExprStm {expr = Some texpr} (* Only accept assignemts and function calls as ExprStm*)
          | _ -> env.errors := !(env.errors) @ [Errors.InvalidExpressionStmt ] ; env, TAst.ExprStm {expr = Some texpr} ) 
        | None -> 
          env, TAst.ExprStm {expr = None}
    )
  | IfThenElseStm{cond = exp; thbr = thenstmt; elbro = elstmt} -> 
    let tcond = typecheck_expr env exp (RetTyp Bool) in                                                               
    let telstmto = 
      (
        match elstmt with                                                            
          | Some stmt -> let _, tstmt = typecheck_statement env stmt in Some tstmt
          | None -> None 
      ) in 
      let _, tthenstmt = typecheck_statement env thenstmt in 
      env, TAst.IfThenElseStm {cond = tcond; thbr = tthenstmt; elbro = telstmto}
  | CompoundStm{stms = stmtls} -> 
    let tls = typecheck_statement_seq env stmtls in 
    env, TAst.CompoundStm{stms = tls} (*Dont return the updated env*)
  | ReturnStm {ret = exp} -> 
    let texp = typecheck_expr env exp (RetTyp Int) in 
    env, ReturnStm {ret = texp}
  | WhileStm {cond = exp; body = stm} -> 
    let texp = typecheck_expr env exp (RetTyp Bool) in
    let while_env = {env with is_inside_fororwhile = true} in
    let (_, tstm) = typecheck_statement while_env stm in
    env, TAst.WhileStm{cond = texp; body = tstm}
  | BreakStm -> 
    if not env.is_inside_fororwhile then 
      env.errors := !(env.errors) @ [Errors.BreakOutsideLoop] ; 
    env, TAst.BreakStm
  | ContinueStm -> 
    if not env.is_inside_fororwhile then 
      env.errors := !(env.errors) @ [Errors.ContinueOutsideLoop] ; 
    env, TAst.ContinueStm
  | ForStm {init = fio; cond = cexpo; update = upexpo; body = bstmt;} -> 
    let fioenv, tfio = 
    (
      match fio with
        | Some fi -> 
          let upenv, tio = typecheck_for_init env fi in
          upenv, Some tio
        | None -> env, None
    ) in
    let tcexpo = 
    (
        match cexpo with
          | Some exp -> (*Ensure that the condition type is a boolean*)
            Some (typecheck_expr fioenv exp (TAst.RetTyp Bool))
          | None -> None
    ) in
    let tupexpo =
    (
      match upexpo with
       | Some upexp -> 
        let tupexp, _ = infertype_expr fioenv upexp in
        Some tupexp (*No requirements about the update expr type*)
       | None -> None
    ) in
    let extfioenv = {fioenv with is_inside_fororwhile = true} in
    let _, tbstmt = typecheck_statement extfioenv bstmt in
    env, TAst.ForStm {init = tfio; cond = tcexpo; update = tupexpo; body = tbstmt}

  | _ -> raise Unimplemented 

(* should use typecheck_statement to check the block of statements. *)
and typecheck_statement_seq env stms = 
  let _, tstmtls = List.fold_left 
    (
      fun (e, tstmtls) stmt -> 
        let (updatedenv, tstmt) = typecheck_statement e stmt in 
        (updatedenv, tstmtls @ [tstmt])
    ) (env, []) stms in
   tstmtls

(* the initial environment should include all the library functions, no local variables, and no errors. *)

let initial_environment = Env.make_env LibraryFunctions.library_functions

(* should check that the program (sequence of statements) ends in a return statement and make sure that all statements are valid as described in the assignment. Should use typecheck_statement_seq. *)
let typecheck_prog (prg : Ast.program) = 
  let tprog = 
  (
    match List.rev prg with
    | ReturnStm _ :: _ -> 
      let tstmtls = typecheck_statement_seq initial_environment prg in
      tstmtls
    | _ -> 
      initial_environment.errors := !(initial_environment.errors) @ [Errors.MissingReturnStatement] ;
      let tstmtls = typecheck_statement_seq initial_environment prg in tstmtls
  ) in
  let errorls = !(initial_environment.errors) in
  if List.length errorls <> 0 
    then
      let _ = List.map (fun err -> print_endline (Errors.error_to_string err)) errorls in
      None
    else
      Some tprog 
   
  

  (*let _ = Printf.fprintf stdout "typechecking placeholder\n" in 
  [ TAst.ReturnStm {ret = (TAst.Integer {int = 6L}) } ]  (* observe: this is NOT semantically preserving *)*)


