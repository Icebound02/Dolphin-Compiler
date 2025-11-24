(* Compilers lecture demo 2025-09-18 *)

(* This file is incomplete, see multiple placeholders raising Unimplemented *)

exception Unimplemented

module TAst = TypedAst

let rec typecheck_typ typ (env : Env.environment) : TAst.typ = match typ with
| Ast.Int _  -> TAst.Int
| Ast.Bool _-> TAst.Bool
| Ast.Str _ -> TAst.Str
| Ast.Byte _ -> TAst.Byte
| Ast.Array {typ; _} -> TAst.Array {typ =  (typecheck_typ typ env)}; 
| Ast.Record {recordname = Ast.RecordName {name = name; loc}} -> 
            let lookuprec = Env.lookup_record env (Symbol.symbol name) in
            (match lookuprec with
            | Some _ -> TAst.Record {recordname = TAst.RecordName {name = Symbol.symbol name}}
            | None -> env.errors := !(env.errors) @ [Errors.InvalidRecordType {name = name; loc}];
              TAst.ErrorType
              )
| _ -> failwith "Type not implemented"

let typecheck_rettyp typ (env : Env.environment) : TAst.rettyp = match typ with
| Ast.Void _ -> TAst.Void
| Ast.RetTyp typ -> TAst.RetTyp (typecheck_typ typ env)

let typecheck_gentyp typ env : TAst.typ = match typ with
 | TAst.Undetermined _ -> failwith "nah"
 | Determined rt -> typecheck_rettyp rt env

let typecheck_binop = function
| Ast.Plus _-> TAst.Plus
| Ast.Minus _-> TAst.Minus
| Ast.Mul _-> TAst.Mul
| Ast.Div _-> TAst.Div
| Ast.Rem _-> TAst.Rem
| Ast.Lt _ -> TAst.Lt
| Ast.Le _-> TAst.Le
| Ast.Gt _-> TAst.Gt
| Ast.Ge _-> TAst.Ge
| Ast.Lor _-> TAst.Lor
| Ast.Land _-> TAst.Land
| Ast.Eq _-> TAst.Eq
| Ast.NEq _-> TAst.NEq

let get_expr_location = function
| Ast.Integer {loc; _} -> loc
| Ast.Boolean {loc; _} -> loc
| Ast.String {loc; _} -> loc
| Ast.BinOp {loc; _} -> loc
| Ast.UnOp {loc; _} -> loc
| Ast.Lval (Var (Ident {loc; _})) -> loc
| Ast.Lval (Fld {loc; _}) -> loc
| Ast.Lval (Idx {loc; _}) -> loc
| Ast.Assignment {loc; _} -> loc
| Ast.Call {loc; _} -> loc
| Ast.CommaExpr {loc; _} -> loc
| Ast.Rcrd {loc; _} -> loc
| Ast.LengthOf {loc; _} -> loc
| Ast.Nil {loc;_} -> loc
| Ast.Arr {loc; _} -> loc
| _ -> failwith "expr_location not implemented yet"

(* should return a pair of a typed expression and its inferred type. you can/should use typecheck_expr inside infertype_expr. *)
let rec infertype_expr (env: Env.environment) (expr : Ast.expr) : (TAst.expr * TAst.gentype) =
  match expr with
  | Ast.Integer {int = i; _} -> TAst.Integer {int = i},  TAst.Determined (TAst.RetTyp (TAst.Int))
  | Ast.Boolean {bool = b; _} -> TAst.Boolean {bool = b}, TAst.Determined (RetTyp Bool)
  | Ast.String {string = s; _} -> TAst.String {string = s}, TAst.Determined (RetTyp Str)
    | Ast.BinOp {left = lexpr; op = bop; right = rexpr;_} -> (
      match bop with
        | Plus _ | Minus _| Mul _ | Div _ | Rem _-> 
          let ltexpr = typecheck_expr env lexpr (RetTyp Int) in
          let rtexpr = typecheck_expr env rexpr (RetTyp Int) in 
          TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = TAst.Int}, TAst.Determined (RetTyp Int)
        | Lt {loc}| Le {loc}| Gt {loc}| Ge {loc} -> 
          let ltexpr, ltype = infertype_expr env lexpr in
          let rtexpr, rtype = infertype_expr env rexpr in 
          (match (ltype, rtype) with
            | TAst.Determined RetTyp Int, TAst.Determined RetTyp Int | TAst.Determined RetTyp Str, TAst.Determined RetTyp Str |
              TAst.Undetermined _, TAst.Undetermined _ -> 
              TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = TAst.Bool}, TAst.Determined (RetTyp Bool)
            | _ -> env.errors := !(env.errors) @ [Errors.ComparingIncompatibleTypes {left = ltype; right = rtype; loc}] ;
                      TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = ErrorType}, TAst.Determined (RetTyp ErrorType)
          )
        | Eq {loc}| NEq {loc}-> 
          let (ltexpr, ltype) = infertype_expr env lexpr in 
          let (rtexpr, rtype) = infertype_expr env rexpr in 
            (match (ltype, rtype) with
              | TAst.Determined RetTyp r1, TAst.Determined RetTyp r2 ->
                (if r1 = r2 then 
                  (TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = TAst.Bool}, TAst.Determined (RetTyp Bool))
                else
                  (env.errors := !(env.errors) @ [Errors.ComparingIncompatibleTypes {left = ltype; right = rtype; loc}] ;
                    TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = ErrorType}, TAst.Determined (RetTyp ErrorType)))
              | _ -> 
                    env.errors := !(env.errors) @ [Errors.ComparingIncompatibleTypes {left = ltype; right = rtype; loc}] ;
                    TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = ErrorType}, TAst.Determined (RetTyp ErrorType))
        | Lor _| Land _-> 
          let ltexpr = typecheck_expr env lexpr (RetTyp Bool) in 
          let rtexpr = typecheck_expr env rexpr (RetTyp Bool) in
          TAst.BinOp {left = ltexpr; op = typecheck_binop bop; right = rtexpr; tp = TAst.Bool}, TAst.Determined (RetTyp Bool))                                   
  | Ast.UnOp {op = unop; operand = expr; _} -> 
      (
        match unop with 
          | Neg _-> 
            let texpr = typecheck_expr env expr (RetTyp Int) in 
            TAst.UnOp {op = TAst.Neg; operand = texpr; tp = TAst.Int}, Determined (RetTyp Int)
          | Lnot _-> 
            let texpr = typecheck_expr env expr (RetTyp Bool) in 
            TAst.UnOp {op = TAst.Lnot; operand = texpr; tp = TAst.Bool}, Determined (RetTyp Bool)
      )
  | Ast.LengthOf {expr = exp; loc} -> let texpr, rettyp = infertype_expr env exp in
                           (
                              match rettyp with
                              | Determined RetTyp TAst.Str | Determined RetTyp TAst.Array _ -> TAst.LengthOf{expr = texpr}, Determined (RetTyp TAst.Int)
                              | _ -> env.errors := !(env.errors) @ [Errors.LengthOfUsedOnInvalidExpression {loc}];
                                     TAst.LengthOf{expr = texpr}, Determined (RetTyp TAst.ErrorType)
                            ) 
  | Ast.Lval lval -> 
    let tlvl, tp = infertype_lval env lval in TAst.Lval tlvl, Determined tp
  | Ast.Assignment {lvl = lval; rhs = expr; _} -> 
      let tlvl, lvltp = infertype_lval env lval in  
      let texpr = typecheck_expr env expr lvltp in
      (
        match lvltp with
        | Void -> failwith("Lval should never be void")
        | RetTyp r -> TAst.Assignment{lvl = tlvl; rhs = texpr; tp = r},Determined (RetTyp r)
      )
  | Ast.Rcrd {rcrdtp = Ast.RecordName{name; _}; fields; loc} ->
    let rcrd = Env.lookup_record env (Symbol.symbol name) in 
  (
    match rcrd with
      | None -> env.errors := !(env.errors) @ [Errors.InvalidRecordType {name = name; loc}];
                TAst.Rcrd{rcrdtp = TAst.RecordName{name = Symbol.symbol name}; fields = []}, Determined (RetTyp TAst.ErrorType)
      | Some RecDecl{fields = rcfields; _} -> 
        let counter, typed_fields = List.fold_left
        (
          fun (ctr, typed_field) field -> 
            let exp, f_name = 
          (
            match field with
              | Ast.FieldName{name = field_name; _}, expr -> expr, field_name
          ) in
            let found = List.find_opt 
            (
              fun def_field -> 
                (
                  match def_field with
                    | TAst.FieldRecord {name = fname; _} -> Symbol.name fname = f_name
                ) 
            ) rcfields in 
            (
              match found with
              | None -> env.errors := !(env.errors) @ [Errors.FieldIsNotDeclaredInRecord {recordname = name; fieldname = f_name; loc = loc}];
                (ctr, typed_field)
              | Some FieldRecord{name = frcrd_name; typ = f_typ;} -> let texpr = typecheck_expr env exp (TAst.RetTyp f_typ) in
              ctr+1, typed_field @ [(TAst.FieldRecord{name = frcrd_name; typ = f_typ}, texpr)]
            )
        ) (0, []) fields in
        if counter <> (List.length rcfields) then (
          env.errors := !(env.errors) @ [Errors.RecordFieldNotDefined {recordname = name; loc = loc}]; 
          (TAst.Rcrd{rcrdtp = TAst.RecordName{name = Symbol.symbol name}; fields = []}, (Determined (TAst.RetTyp TAst.ErrorType))))
          else 
          TAst.Rcrd{rcrdtp = TAst.RecordName{name = Symbol.symbol name}; fields = typed_fields}, 
              (Determined (TAst.RetTyp (TAst.Record{recordname = TAst.RecordName{name = Symbol.symbol name}})))
      | _ -> failwith("Should never happen")   
  )
  | Ast.Arr {tp; len; _} -> 
    (*Ensure that len is an expression with int type*)
    let texpr = typecheck_expr env len (TAst.RetTyp TAst.Int) in
    let typedtyp = typecheck_typ tp env in
    TAst.Arr {tp = typedtyp; len = texpr}, Determined (TAst.RetTyp (TAst.Array {typ = typedtyp}))
  | Ast.Call {fname = (Ident i); args = exprls; loc} -> 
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
                          let _ = env.errors := !(env.errors) @ [Errors.IncorrectParamLength {expected = l2_length; actual = l1_length; loc}] in (* Update the environment with the errors*)
                          TAst.Call {fname = tident; args = targs; tp = rtp}, Determined rtp 
                        else                     
                          let is_param_types_correct = List.for_all2 
                          (fun (TAst.Param {typ = tp; _}) y ->
                            let _, typ = infertype_expr env y in 
                              if typ <> Determined (RetTyp tp)
                                then let _ = env.errors := !(env.errors) @ [Errors.TypeMismatch {expected = RetTyp tp; actual = typ; loc}] in
                                  false
                                else 
                                    true
                                ) prmls exprls in
                          if not is_param_types_correct 
                            then  TAst.Call {fname = tident; args = targs; tp = RetTyp TAst.ErrorType}, Determined (RetTyp TAst.ErrorType)
                            else TAst.Call {fname = tident; args = targs; tp = rtp}, Determined rtp    
                  | Some (Var _) -> (* This is the case where a variable identifier is used as a function call - not allowed*)
                        env.errors := !(env.errors) @ [Errors.ExpectedFunctionIdentifier {name = i.name; loc}] ;
                        TAst.Call {fname = tident; args = targs; tp = RetTyp TAst.ErrorType}, Determined (RetTyp TAst.ErrorType)
                  | None -> (* Case where the identifier was not found in the environment. *)
                        env.errors := !(env.errors) @ [Errors.IdentifierDoesNotExist {name = i.name; loc}] ;
                        TAst.Call {fname = tident; args = targs; tp = RetTyp TAst.ErrorType}, Determined (RetTyp TAst.ErrorType)
                )
  | CommaExpr {left; right; _} -> let lexpr, _ = infertype_expr env left in
                                    let rexpr, rexprrettyp = infertype_expr env right in
                                    TAst.CommaExpr{left = lexpr; right = rexpr; tp = rexprrettyp}, rexprrettyp
  | _ -> raise Unimplemented
                                    
                                    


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
  | Fld {rcrd; field = FieldName {name = fieldname; _}; loc} ->
    (*Infertype of record expr*)
    let typed_record, typ = infertype_expr env rcrd in
    (match typ with
      | TAst.RetTyp (TAst.Record {recordname = RecordName {name}}) -> 
        let rcfrag = Env.lookup_record env name in
        let rc = (match rcfrag with
        | Some RecDecl rd -> rd
        | _ -> failwith ("Should never happen")) in
        (*Lookup field in record, make sure it has it*)
        let field = List.find_opt
        (
          fun field -> 
          (
            match field with
            | TAst.FieldRecord {name = frname; _}  -> Symbol.name frname = fieldname
          )
        ) rc.fields in
        (match field with
        | Some (TAst.FieldRecord {typ = ftyp; _}) -> 
          TAst.Fld {rcrd = typed_record; field = TAst.FieldRecord {name = (Symbol.symbol fieldname); typ = ftyp}; rcrdname = TAst.RecordName{name = name;}}, RetTyp ftyp
        | None -> 
          env.errors := !(env.errors) @ [Errors.FieldIsNotDeclaredInRecord {recordname = Symbol.name name; fieldname = fieldname; loc}];
          TAst.Fld {rcrd = typed_record; field = TAst.FieldRecord {name = (Symbol.symbol fieldname); typ = ErrorType}; rcrdname = TAst.RecordName{name = name;}}, RetTyp ErrorType
        )
      | _ ->
        env.errors := !(env.errors) @ [Errors.AccessingNonRecordField {typ = typ; loc}];
        TAst.Fld {rcrd = typed_record; field = TAst.FieldRecord {name = (Symbol.symbol fieldname); typ = ErrorType}; rcrdname = TAst.RecordName{name = Symbol.symbol "no_name_johnny";}}, RetTyp ErrorType
    )
  | Idx {arr; index; loc} -> 
    (*Check that index is an int*)
    let typedidx = typecheck_expr env index (TAst.RetTyp TAst.Int) in
    (*Ensure arr is a valid arr type*)
    let typedarr, arrtyp = infertype_expr env arr in
    (
      match arrtyp with
        | TAst.RetTyp TAst.Array {typ} ->
          TAst.Idx{arr = typedarr; index = typedidx; tp = typ}, RetTyp typ
        | _ -> 
          env.errors := !(env.errors) @ [Errors.InvalidArrayTypeIndexed {typ = arrtyp; loc}];
          TAst.Idx{arr = typedarr; index = typedidx; tp = ErrorType}, RetTyp ErrorType

    )

  | _ -> raise Unimplemented

(* checks that an expression has the required type tp by inferring the type and comparing it to tp. *)
and typecheck_expr (env : Env.environment) expr (tp:TAst.rettyp) : TAst.expr =
  let texpr, texprtp = infertype_expr env expr in
  if (texprtp = (Determined tp)) then 
    texpr
  else
  (
    match tp with
     | TAst.RetTyp Array _ | TAst.RetTyp Record _ ->
      (
        match texprtp with
          | Undetermined id -> substitute_undetermined texpr (Undetermined id) tp
          | _ -> 
            let loc = get_expr_location expr in
            env.errors := !(env.errors) @ [Errors.TypeMismatch {expected = tp; actual = texprtp; loc = loc}] ;
            texpr
      )
     | _ -> 
      let loc = get_expr_location expr in
      env.errors := !(env.errors) @ [Errors.TypeMismatch {expected = tp; actual = texprtp; loc = loc}] ;
      texpr
  )
  

let rec substitute_undetermined (e: TAst.expr) (ut: TAst.gentype) (t: TAst.rettyp) : TAst.expr = match e with
 | Nil {gt} -> if gt = ut then (Nil {gt = Determined t}) else e
 | _ -> failwith "work"



let typecheck_single_declaration (decl : Ast.single_declaration) (env : Env.environment) : (Env.environment * TAst.single_declaration) =
  match decl with
  | Declaration {name = Ident id; tp = t; body = exp; loc} -> 
    (
      match t with
      | Some typ -> 
        let tTyp = typecheck_typ typ env in 
        let texpr = typecheck_expr env exp (RetTyp tTyp) in 
        Env.insert_local_decl env (Symbol.symbol id.name) tTyp, TAst.Declaration {name = (Ident {sym = Symbol.symbol id.name}); tp = tTyp; body = texpr}
      | None -> 
        let (texpr, typ) = infertype_expr env exp in 
        (
          match typ with
            | TAst.Determined Void -> 
              env.errors := !(env.errors) @ [Errors.DeclCantBeVoid {name = id.name; loc}];
              env, TAst.Declaration  {name = (Ident {sym = Symbol.symbol id.name}); tp = ErrorType; body = texpr} (* Case where a decl is void - Not valid!*) (*Dont update the env*)
            | TAst.Determined RetTyp t -> 
              Env.insert_local_decl env (Symbol.symbol id.name) t, TAst.Declaration  {name = (Ident {sym = Symbol.symbol id.name}); tp = t; body = texpr}
            | _ -> raise Unimplemented
        )
  )

let typecheck_declaration_block( decl_block : Ast.declaration_block) (env : Env.environment) : (Env.environment * TAst.declaration_block) =
match decl_block with
  | DeclBlock {declarations = ls; _} -> let (up_env, typed_sd_ls) = List.fold_left (fun (e, typed_sd) sd -> let (updated_env, tsd) = typecheck_single_declaration sd e 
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
  | ExprStm {expr = exp; loc} -> 
    (
      match exp with
        | Some e -> let (texpr, _) = infertype_expr env e in (match e with
          | Ast.Assignment _ | Call _ ->  env, TAst.ExprStm {expr = Some texpr} (* Only accept assignemts and function calls as ExprStm*)
          | _ -> env.errors := !(env.errors) @ [Errors.InvalidExpressionStmt {loc}] ; env, TAst.ExprStm {expr = Some texpr} ) 
        | None -> 
          env, TAst.ExprStm {expr = None}
    )
  | IfThenElseStm{cond = exp; thbr = thenstmt; elbro = elstmt; _} -> 
    (let tcond = typecheck_expr env exp (RetTyp Bool) in  
    let thenenv, tthenstmt = typecheck_statement env thenstmt in                                                              
    let upenv, telstmto = 
      (
        match elstmt with                                                            
          | Some stmt -> 
            let elseenv, tstmt = typecheck_statement env stmt in
            let newenv = 
              (if (thenenv.all_paths_has_return && elseenv.all_paths_has_return) then
                {env with all_paths_has_return = true}
              else 
                env) in
            newenv, Some tstmt
          | None -> env, None 
      ) in 
    upenv, TAst.IfThenElseStm {cond = tcond; thbr = tthenstmt; elbro = telstmto})
  | CompoundStm{stms = stmtls; _} -> 
    let updated_env, tls = typecheck_statement_seq env stmtls in 
    let newenv = 
      (
        if (updated_env.all_paths_has_return) then
        {env with all_paths_has_return = true}
      else
        env)
       in
    newenv, TAst.CompoundStm{stms = tls} (*Dont return the updated env*)
  | ReturnStm {ret = exp; loc} -> 
    let typed_ret =
    (
      match exp with 
      | Some e ->
        if env.function_ret_type = TAst.Void then 
          (*Error*)
        env.errors := !(env.errors) @ [Errors.VoidFunctionReturnsValue {loc = loc}] ;
        let texp = typecheck_expr env e (env.function_ret_type) in 
        TAst.ReturnStm {ret = (Some texp)} 
      | None ->
        if env.function_ret_type <> TAst.Void then
          (* Error *)
            env.errors := !(env.errors) @ [Errors.TypeMismatch {expected = env.function_ret_type; actual = TAst.Void; loc = loc}] ;
        ReturnStm {ret = None} 
    ) in
    (* Add returning path to env *)
    let upenv = {env with all_paths_has_return = true} in
    upenv, typed_ret
  | WhileStm {cond = exp; body = stm; _} -> 
    let texp = typecheck_expr env exp (RetTyp Bool) in
    let while_env = {env with is_inside_fororwhile = true} in
    let (_, tstm) = typecheck_statement while_env stm in
    env, TAst.WhileStm{cond = texp; body = tstm}
  | BreakStm {loc} -> 
    if not env.is_inside_fororwhile then 
      env.errors := !(env.errors) @ [Errors.BreakOutsideLoop {loc}] ; 
    env, TAst.BreakStm
  | ContinueStm {loc} -> 
    if not env.is_inside_fororwhile then 
      env.errors := !(env.errors) @ [Errors.ContinueOutsideLoop {loc}] ; 
    env, TAst.ContinueStm
  | ForStm {init = fio; cond = cexpo; update = upexpo; body = bstmt;_} -> 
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

(* should use typecheck_statement to check the block of statements. *)
and typecheck_statement_seq env stms : Env.environment * TAst.statement list = 
  let upenv, tstmtls = List.fold_left 
    (
      fun (e, tstmtls) stmt -> 
        let (updatedenv, tstmt) = typecheck_statement e stmt in 
        (updatedenv, tstmtls @ [tstmt])
    ) (env, []) stms in
   upenv, tstmtls

(* Typecheck a single Ast param into a TAst param*)
let typecheck_param (param : Ast.ident * Ast.typ) (env : Env.environment) : TAst.param =
  match param with
  | (Ident {name; _}, typ) ->
    TAst.Param {paramname = TAst.Ident {sym = Symbol.symbol name}; typ = (typecheck_typ typ env)}

(* Typecheck a list of params into a typed ast param list *)
let typecheck_params (env : Env.environment) (params : (Ast.ident * Ast.typ) list) : TAst.param list =
  (* Make a fake parameter environment using our funandvar environment *)
  let initvarenv = Env.make_env [] [] in
  let typed_params = List.fold_left 
  (
    fun (varenv, acc) param ->
      let name, loc = 
        (
          match (fst param) with
          | Ast.Ident {name; loc} -> name, loc
        ) in
      let paramname = Symbol.symbol name in
      (*Check if the param name exists*)
      let lookupenv = Env.lookup_var_fun varenv paramname in
      let _ =
      (
        match lookupenv with
        | Some _->
          env.errors := !(env.errors) @ [Errors.DuplicateArgumentName {name = name; loc} ] ;
          env
        | None ->
          env
      ) in
      let upvarenv = Env.insert_local_decl varenv paramname (typecheck_typ (snd param) env) in
       upvarenv, acc @ [(typecheck_param param env)]
  )
    (initvarenv,[]) params in
  (snd typed_params)

let check_func_validity (func : Ast.program_fragment) (env : Env.environment) : Env.environment =
  match func with
  | Ast.FunDecl{ret; funname = Ast.Ident {name; _}; params; loc; _} ->
    let funsym = Symbol.symbol name in
    let funlookup = Env.lookup_var_fun env funsym in
    let upenv =
    (
      match funlookup with
      | None ->
        (*Update the environment*)
        let typed_params = typecheck_params env params in
        let funtype = TAst.FunTyp {ret = typecheck_rettyp ret env; params = typed_params} in
        Env.insert_local_func env funsym funtype
      | Some _ ->
        (* Add error to indicate that the function name already exists *)
        env.errors := !(env.errors) @ [Errors.DuplicateFunctionName {name = name; loc} ] ;
        env
    ) in
    upenv
  | _ -> env

let typecheck_field_record (fieldname : Ast.fieldname * Ast.typ) (env : Env.environment) : TAst.recordfield = 
  match fieldname with
  | FieldName{name; _}, typ -> TAst.FieldRecord{name = Symbol.symbol name; typ = typecheck_typ typ env ;}

let collect_recdecl_names (recdecl : Ast.program_fragment) (env : Env.environment) : Env.environment =
    match recdecl with
  | Ast.RecDecl{recname = RecordName{name; loc}; _} -> 
    let rcname = Symbol.symbol name in
    let rclookup = Env.lookup_record env rcname in 
    let upenv = (
      match rclookup with
      | Some _ -> env.errors := !(env.errors) @ [Errors.DuplicateRecordName {name = name; loc}];
        env
      | None -> 
        let rcdecl = TAst.RecDecl{recname = RecordName {name = rcname}; fields = []} in 
        Env.insert_record env rcname rcdecl
    ) in
    upenv
  | _ -> env

let typecheck_function (env : Env.environment) (func : Ast.fundecl) : TAst.program_fragment =
  let typed_func = 
  (  
  match func with
    | {ret; funname = Ident {name;_}; params; body; _} -> 
      let typed_rettyp = (typecheck_rettyp ret env) in
      (* Update environment with the function parameter variables *)
      let upenv = List.fold_left 
      (
        fun env param ->
          let paramname = 
          (
            match (fst param) with
            | Ast.Ident {name;_} ->
              name
          ) in
          Env.insert_local_decl env (Symbol.symbol paramname) (typecheck_typ (snd param) env)
      ) env params in
      let retupenv = {upenv with function_ret_type = typed_rettyp} in
      (* Typecheck the function body using the updated environment *)
      let finalenv, typed_body = typecheck_statement_seq retupenv body in
      let should_have_return_path = (
        match ret with
        | Ast.Void _ -> false
        | _ -> true
      ) in
      (* Check that it has a returning path *)
      if should_have_return_path && finalenv.all_paths_has_return <> true then
        finalenv.errors := !(finalenv.errors) @ [Errors.NotAllPathsReturn {name}];
         (* We can lookup the typedast params in the environment *)
      let funorvaropt = Env.lookup_var_fun env (Symbol.symbol name) in
      let typed_funtype = 
      (
        match funorvaropt with
        | Some v -> 
          (
            match v with
            | Fun ft -> ft 
            | Var _ -> failwith ("Should never happen")
          )
        | None -> failwith ("should never happen")
      ) in
      (TAst.FunDecl {funname = (TAst.Ident {sym = Symbol.symbol name}); funtyp = typed_funtype; body = typed_body})
  ) in
  (* Return the function *)
  typed_func
 
let typecheck_recdecl (env : Env.environment) (recdecl : Ast.recdecl) : TAst.program_fragment =
  match recdecl with
  | {recname = RecordName {name = rcname; _}; fields; _} -> 
    let fakeenv = Env.make_env [] [] in
    let _, recordfields = List.fold_left
    (
      fun (fieldenv, fieldrecords) (Ast.FieldName {name; loc}, typ) -> 
        let fn = Symbol.symbol name in
        let lookupfn = Env.lookup_var_fun fieldenv fn in
        (match lookupfn with
        | Some _-> env.errors := !(env.errors) @ [Errors.DuplicateFieldName {name = name; loc}];
          fieldenv, fieldrecords
        | None -> 
          let fieldtyp =
          (match typ with
          | Ast.Record {recordname = Ast.RecordName {name = namer; loc}} -> 
            let lookuprec = Env.lookup_record env (Symbol.symbol namer) in
            (match lookuprec with
            | Some _ -> TAst.Record {recordname = TAst.RecordName {name = Symbol.symbol namer}}
            | None -> env.errors := !(env.errors) @ [Errors.InvalidRecordType {name = namer; loc}];
              TAst.ErrorType
              )
          | _ -> typecheck_typ typ env
          ) in
          let rfield = TAst.FieldRecord {name = fn; typ = fieldtyp} in
          let upfakeenv = Env.insert_local_decl fieldenv fn fieldtyp in
          upfakeenv, rfield :: fieldrecords
        )
    ) (fakeenv, []) fields in
    (*Recdecl is now correctly typechecked, add it to the real environment*)
    RecDecl {recname = RecordName {name = (Symbol.symbol rcname)}; fields = recordfields}

  

(*let rcfields = List.fold_left(
        fun acc (single_field, typ)
          -> let fi = typecheck_field_record (single_field, typ) in 
          fi :: acc) [] fields in *)
 
let typecheck_prg_frag (env : Env.environment) (prg_frag : Ast.program_fragment) : TAst.program_fragment =
  match prg_frag with
  | RecDecl {recname = RecordName {name; _}; _} -> 
     (* Here we should just do a lookup in the env and return the recdecl*)
     let typed_recdecl = Env.lookup_record env (Symbol.symbol name) in
     Option.get typed_recdecl (*should never error*)
  | FunDecl fd -> typecheck_function env fd

(* should check that the program (sequence of statements) ends in a return statement and make sure that all statements are valid as described in the assignment. Should use typecheck_statement_seq. *)
let typecheck_prog (prg : Ast.program) : TAst.program option = 
(* the initial environment should include all the library functions, no local variables, and no errors. *)
let initial_environment = Env.make_env LibraryFunctions.library_functions LibraryRecords.library_records in

  (*Collect all record names*)
  let recordnameenv = List.fold_left(fun env rcrd -> collect_recdecl_names rcrd env) initial_environment prg in
  (* Typecheck the records and store in the env*)
  let recordenv = List.fold_left
  (
    fun env progfrag -> 
     let upenv = 
    (match progfrag with
      | Ast.FunDecl _ -> env
      | Ast.RecDecl ({recname = RecordName {name; _}; _} as rd) -> 
        let typed_recdecl = typecheck_recdecl recordnameenv rd in
        Env.insert_record env (Symbol.symbol name) typed_recdecl
    ) in
    upenv
  ) initial_environment prg in

  (* Loop through all functions and check validity*)
  let funenv = List.fold_left (fun env func -> check_func_validity func env) recordenv prg in
  let lookformain = Env.lookup_var_fun funenv (Symbol.symbol "main") in 
  (
    match lookformain with
  | None -> funenv.errors := !(funenv.errors) @ [Errors.NoMainFunction]
  | Some main -> 
    (
      match main with
      | Fun (FunTyp {ret; params}) ->
        (* Ensure that main has return type int*)
         if ret <> (TAst.RetTyp (TAst.Int)) then funenv.errors := !(funenv.errors) @ [Errors.MainNotReturnInt] ;
         (* Ensure that main has no arguments*)
         if params <> [] then funenv.errors := !(funenv.errors) @ [Errors.MainHasArguments] 
      | Var _ -> failwith ("Should never happen")
    )
  ) ;
  (* Typecheck functions and recdecls with the funenv*)
  let typed_prog = List.fold_left 
  (
    fun fragments func ->
     (typecheck_prg_frag funenv func) :: fragments
  ) [] prg
    in
  (*let tprog =
  (
    match List.rev prg with
    | ReturnStm _ :: _ -> 
      let tstmtls = typecheck_statement_seq initial_environment prg in
      tstmtls
    | _ -> 
      initial_environment.errors := !(initial_environment.errors) @ [Errors.MissingReturnStatement ] ;
      let tstmtls = typecheck_statement_seq initial_environment prg in tstmtls
  ) in
*)
  let errorls = !(initial_environment.errors) in
  if List.length errorls <> 0 
    then
      let _ = List.map (fun err -> print_endline (Errors.error_to_string err)) errorls in
      None
    else
      Some typed_prog
   
  

  (*let _ = Printf.fprintf stdout "typechecking placeholder\n" in 
  [ TAst.ReturnStm {ret = (TAst.Integer {int = 6L}) } ]  (* observe: this is NOT semantically preserving *)*)


