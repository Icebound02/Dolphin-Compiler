module TAst = TypedAst
open CfgBuilder

module StringSet = Set.Make(String)

let function_prefix = "dolphin_"
let arg_prefix = "arg_" 
let string_prefix = "string_literal_"
let record_prefix = "dolphin_record_"
let ctr = ref 0

let rst = fun ctr -> ctr := 0
let inc = fun ctr -> ctr := !ctr + 1 ; !ctr - 1

let fresh_variable_gen () : Symbol.symbol = Symbol.symbol ("x" ^ string_of_int (inc ctr))

type environment = { id : (Ll.operand * Ll.ty) Symbol.Table.t ;
                     records : ((Symbol.symbol * int * Ll.ty) list) Symbol.Table.t ; (* id * index * typ *)
                     loop_labels : (Ll.lbl * Ll.lbl) option ;
                     strings : Ll.operand Symbol.Table.t
                   }

let insert_decl env sym (x, ty) =
  {env with id = Symbol.Table.add sym ((Ll.Id x), ty) env.id}

let insert_record (env : environment) (sym : Symbol.symbol) (fields : ((Symbol.symbol * int * Ll.ty) list)) : environment =
  {env with records = Symbol.Table.add sym (fields) env.records}

let insert_func env sym (x, ty) =
  {env with id = Symbol.Table.add sym ((Ll.Gid x), ty) env.id}
let lookup_operand env sym = 
  Symbol.Table.find sym env.id
let lookup_string env sym =
  Symbol.Table.find sym env.strings

let lookup_record env sym =
  Symbol.Table.find sym env.records

let lookup_field_index (field_sym : Symbol.symbol) (fields : (Symbol.symbol * int * Ll.ty) list) : int =
  let f = List.find_opt
    (
      fun field -> 
        (match field with
          | (sym, _, _) -> 
              sym = field_sym
        )
    ) fields in
  (match f with
  | Some (_, idx, _) -> idx
  | None -> failwith "should never happen")
      

let translate_typ = function
 | TAst.Int -> Ll.I64
 | TAst.Bool -> Ll.I1
 | TAst.Str -> Ll.Ptr
 | TAst.Byte -> Ll.I8
 | TAst.Record _ -> Ll.Ptr
 | TAst.Array _ -> Ll.Ptr
 | _ -> failwith ("AST type should never be ErrorType")

let translate_rettyp = function
  | TAst.Void -> Ll.Void
  | TAst.RetTyp ty -> translate_typ ty

 let translate_binop = function
 | TAst.Plus -> Ll.Add
 | TAst.Minus -> Ll.Sub
 | TAst.Mul -> Ll.Mul
 | TAst.Div -> Ll.SDiv 
 | TAst.Rem -> Ll.SRem
 | TAst.Lor -> Ll.Or
 | TAst.Land -> Ll.And
 | _ -> failwith ("TAST binop is not correct")

 let translate_cnd = function
 | TAst.Lt -> Ll.Slt
 | TAst.Le -> Ll.Sle
 | TAst.Gt -> Ll.Sgt
 | TAst.Ge -> Ll.Sge
 | TAst.Eq -> Ll.Eq
 | TAst.NEq -> Ll.Ne 
 |_ -> failwith ("TAST binop is not correct for condition statement")

let rec type_of_expr = function
  | TAst.Integer _ -> TAst.RetTyp TAst.Int
  | TAst.Boolean _ -> TAst.RetTyp TAst.Bool
  | TAst.String _ -> TAst.RetTyp TAst.Str
  | TAst.BinOp {tp; _} -> TAst.RetTyp tp
  | TAst.UnOp {tp; _} -> TAst.RetTyp tp
  | TAst.Lval lvl -> type_of_lval lvl
  | TAst.Assignment {tp; _} -> TAst.RetTyp tp
  | TAst.Rcrd {rcrdtp; _} -> TAst.RetTyp (TAst.Record{recordname = rcrdtp})
  | TAst.Arr {tp; _} -> TAst.RetTyp (TAst.Array{typ = tp;})
  | TAst.Call {tp; _} -> tp
  | TAst.CommaExpr {tp; _} -> tp
  | TAst.LengthOf _ -> TAst.RetTyp (TAst.Int)
  | TAst.Nil _ -> failwith "Nil is not implemented"
and type_of_lval = function
  | TAst.Var {tp; _} -> TAst.RetTyp tp
  | TAst.Fld{field = TAst.FieldRecord{typ; _}; _} -> 
    TAst.RetTyp typ
  | TAst.Idx{tp; _} -> 
    TAst.RetTyp tp

and translate_type_to_default (env : environment) (typ: TAst.typ) = match typ with
  | TAst.Int -> Ll.IConst64 0L
  | TAst.Bool -> Ll.IConst1 false
  | TAst.Str -> let str = lookup_string env (Symbol.symbol "") in
    str
  | TAst.Byte -> Ll.IConst8 (Char.chr 0)
  | TAst.Record _ -> Ll.Null
  | TAst.Array _ -> Ll.Null
  | _ -> failwith ("Should never happen")


let rec translate_expr (env : environment) (expr:TAst.expr) : (buildlet list * Ll.operand) = match expr with
  | TAst.Integer {int = i} ->  [], Ll.IConst64 i
  | TAst.Boolean {bool = b} -> [], Ll.IConst1 b
  | TAst.String {string = s} ->
    let strop = lookup_string env (Symbol.symbol s) in
    [], strop
  | TAst.BinOp {left = lexp ; op = binop; right = rexp; tp = typ} -> 
    let l, lop = translate_expr env lexp in
    let r, rop = translate_expr env rexp in
    let ty = translate_typ typ in
    let x = fresh_variable_gen () in
      (
        match binop with
          | Plus | Minus | Mul | Rem  -> 
             let boins = add_insn (Some x, Ll.Binop (translate_binop binop, ty, lop, rop)) in
              l @ r @ [boins], Ll.Id x
          | Lor ->
            let res = x in
            let trueb = fresh_variable_gen () in
            let checkr = fresh_variable_gen () in
            let endb = fresh_variable_gen () in
            let xop = fresh_variable_gen () in
            let boins =
              [
                add_alloca (res, Ll.I1);
                term_block (Ll.Cbr (lop, trueb, checkr));
                start_block (trueb);
                add_insn (None, Ll.Store (ty, Ll.IConst1 true, Ll.Id res));
                term_block (Ll.Br (endb));
                start_block (checkr);
              ] in
            let endins = 
              [
                add_insn (None, Ll.Store (ty, rop, Ll.Id res));
                term_block (Ll.Br (endb));
                start_block (endb);
                add_insn (Some xop, Ll.Load (ty, Ll.Id res))
              ] in
            l @ boins @ r @ endins, Ll.Id xop
          | Land ->
            let res = x in
            let falseb = fresh_variable_gen () in
            let checkr = fresh_variable_gen () in
            let endb = fresh_variable_gen () in
            let xop = fresh_variable_gen () in
            let boins =
              [
                add_alloca (res, Ll.I1);
                term_block (Ll.Cbr (lop, checkr, falseb));
                start_block (falseb);
                add_insn (None, Ll.Store (ty, Ll.IConst1 false, Ll.Id res));
                term_block (Ll.Br (endb));
                start_block (checkr);
              ] in
            let endins = 
              [
                add_insn (None, Ll.Store (ty, rop, Ll.Id res));
                term_block (Ll.Br (endb));
                start_block (endb);
                add_insn (Some xop, Ll.Load (ty, Ll.Id res))
              ] in
            l @ boins @ r @ endins, Ll.Id xop
          | Div ->
            let res = fresh_variable_gen () in
            let is_zero = fresh_variable_gen () in
            let contb = fresh_variable_gen () in
            let divzerob = fresh_variable_gen () in
            let divzerof = Symbol.symbol "report_error_division_by_zero" in
            let boins = 
              [
                add_alloca (res, Ll.I1);
                add_insn (Some is_zero, Ll.Icmp (Ll.Eq, ty, rop, Ll.IConst64 0L));
                term_block (Ll.Cbr (Ll.Id is_zero, divzerob, contb));
                start_block (divzerob);
                add_insn(None, Ll.Call (Ll.Void, Ll.Gid divzerof, []));
                term_block (Ll.Unreachable);
                start_block (contb);
                add_insn (Some x, Ll.Binop (translate_binop binop, ty, lop, rop))
              ] in
            l @ r @ boins, Ll.Id x
          | Lt | Le | Gt | Ge | Eq | NEq -> 
            let exprtp = type_of_expr rexp in
            let translated_typ = translate_rettyp exprtp in
            let boins =
            (
              match exprtp with
                | TAst.RetTyp TAst.Str -> 
                  let callres_x = fresh_variable_gen () in
                    [
                      add_insn (Some callres_x, Ll.Call(Ll.I64, Ll.Gid(Symbol.symbol "compare_strings"), [translated_typ, lop; translated_typ, rop]));
                      add_insn (Some x, Ll.Icmp (translate_cnd binop, Ll.I64, Ll.Id (callres_x), Ll.IConst64(0L) ))
                    ]
                | _ -> 
                  let ins = add_insn (Some x, Ll.Icmp (translate_cnd binop, translated_typ, lop, rop)) in
                  [ins]
            ) in
              l @ r @ boins, Ll.Id x
      )
  | TAst.UnOp {op = unop; operand = opexpr; _} ->
    let opins, op = translate_expr env opexpr in
    let x = fresh_variable_gen ()in
    let ins = 
    (
      match unop with
        | Neg ->
          [
            add_insn (Some x, Ll.Binop (Ll.Sub, I64, (Ll.IConst64 0L), op))
          ]
        | Lnot -> 
          [
            add_insn (Some x, Ll.Binop (Ll.Xor, I1, (Ll.IConst1 true), op))
          ]
    ) in
    opins @ ins, Ll.Id x
  | TAst.LengthOf{expr = exp} -> 
      let exp_ins, op = translate_expr env exp in 
      let length_ptr = fresh_variable_gen() in
      let length_x = fresh_variable_gen() in
      let length_ins = 
        [
          add_insn(Some length_ptr, Ll.Gep((Ll.Namedt (Symbol.symbol "array_type")), op, [Ll.IConst32 0l]));
          add_insn(Some length_x, Ll.Load(Ll.I64, Ll.Id length_ptr))
        ] in
        exp_ins @ length_ins, Ll.Id length_x
  | TAst.Lval lval ->
    let lval_ins, lvalop, typ = translate_lval env lval in
    let x = fresh_variable_gen() in
    let load_ins = [
      add_insn(Some x, Ll.Load(typ, lvalop));
    ] in
    lval_ins @ load_ins, Ll.Id x

  | TAst.Assignment {lvl = lval; rhs = rexp; tp} ->
    let lvalins, lvalop, _ = translate_lval env lval in
    let rexpins, rexpop = translate_expr env rexp in
    let ins = 
      [
        add_insn (None, Ll.Store(translate_typ tp, rexpop, lvalop));
      ] in
    lvalins @ rexpins @ ins, rexpop
  | TAst.Rcrd {rcrdtp = TAst.RecordName{name; }; fields} ->
      let recname = Symbol.symbol ( record_prefix ^ (Symbol.name name) )in
      let rc = lookup_record env recname in
      let sizeptrx = fresh_variable_gen() in
      let size = fresh_variable_gen() in
      let record_ptr = fresh_variable_gen() in
      let size_ins = [
        add_insn(Some sizeptrx, Ll.Gep(Ll.Namedt recname, Ll.Null, [Ll.IConst32 1l]));
        add_insn(Some size, Ll.Ptrtoint(Ll.Id sizeptrx, Ll.I32));
        add_insn(Some record_ptr, Ll.Call(Ll.Ptr, Ll.Gid(Symbol.symbol "allocate_record"), [Ll.I32, Ll.Id size]))
      ] in
      let field_ins = List.fold_left(
        fun ins field -> 
          ( 
              match field with
            | (TAst.FieldRecord{name = fname; typ = ftyp}, expr) ->
              let exp_ins, op = translate_expr env expr in
              let idx = lookup_field_index fname rc in
              let ptr_access_x = fresh_variable_gen() in
              let access_ins = 
              [
                add_insn(Some ptr_access_x, Ll.Gep(Ll.Namedt recname, Ll.Id record_ptr, [Ll.IConst32 0l; Ll.IConst32 (Int32.of_int idx)]));
                add_insn(None, Ll.Store(translate_typ ftyp, op, Ll.Id ptr_access_x))
              ] in
               exp_ins @ ins @ access_ins
          )
      ) [] fields in
      size_ins @ field_ins, Ll.Id record_ptr

  | TAst.Arr {tp; len;} -> 
      let elemdefaultop = translate_type_to_default env tp in
      let typ = translate_typ tp in
      let defaultx = fresh_variable_gen () in
      let size_ptr_x = fresh_variable_gen () in
      let size_x = fresh_variable_gen () in
      let allocate_fn = Symbol.symbol "allocate_array" in
      let length_ins, length_op = translate_expr env len in
      let arrop_x = fresh_variable_gen () in
      let default_ins = [
        add_alloca (defaultx, Ll.Ptr);
        add_insn (None, Ll.Store (typ, elemdefaultop, Ll.Id defaultx));
        add_insn (Some size_ptr_x, Ll.Gep (typ, Ll.Null, [Ll.IConst32 1l]));
        add_insn (Some size_x, Ll.Ptrtoint (Ll.Id size_ptr_x, Ll.I32));
        add_insn (Some arrop_x, Ll.Call (Ll.Ptr, Ll.Gid allocate_fn, [(Ll.I32, Ll.Id size_x); (Ll.I64, length_op); (Ll.Ptr, Ll.Id defaultx) ]));
      ] in
      length_ins @ default_ins, Ll.Id arrop_x

  | TAst.Call {fname = Ident {sym}; args = expls; tp = typ} ->
    let translated_sym, _ = lookup_operand env sym in
    let var = 
    (
      match typ with
      | Void -> None
      | RetTyp _ -> Some (fresh_variable_gen ())
    ) in
    let (insls, paramls) = List.fold_left (
      fun (paramins, acc) arg -> 
        let pins, pop = translate_expr env arg in
        (paramins @ pins, acc @ [(translate_rettyp (type_of_expr arg), pop)])
      ) ([],[]) expls in
    let cins = add_insn (var, Ll.Call (translate_rettyp typ, translated_sym, paramls)) in
      insls @ [cins], if Option.is_some var then Ll.Id (Option.get var) else Ll.Null
  | TAst.CommaExpr {left; right; _} -> let leftins, _ = translate_expr env left in
                                        let rightins, rop = translate_expr env right in
                                        let all_ins = leftins @ rightins in
                                        (all_ins, rop)
  | _ -> failwith "Expression not implemented" 

(* Should always return a pointer *)
and translate_lval (env : environment) (lval : TAst.lval) : (buildlet list * Ll.operand * Ll.ty) =
  match lval with
    | TAst.Idx {arr; index; tp;} ->
      let arr_ins, arr_op = translate_expr env arr in
      let index_ins, index_op = translate_expr env index in
      let lltp = translate_typ tp in
      let array_size_ptr = fresh_variable_gen () in
      let array_size = fresh_variable_gen () in
      let is_ltzero_res = fresh_variable_gen () in
      let is_ltzero_b = fresh_variable_gen () in
      let is_gtzero_b = fresh_variable_gen () in
      let outofbounds_res = fresh_variable_gen () in
      let outofbounds_b = fresh_variable_gen () in
      let not_outofbounds_b = fresh_variable_gen () in
      let pointer_to_array = fresh_variable_gen () in
      let pointer_to_element = fresh_variable_gen () in
      let index_out_of_bounds_fn = Symbol.symbol "report_error_array_index_out_of_bounds" in
      let ins = [
        add_insn(Some array_size_ptr, Ll.Gep((Ll.Namedt (Symbol.symbol "array_type")), arr_op, [Ll.IConst32 0l; Ll.IConst32 0l]));
        add_insn(Some array_size, Ll.Load(Ll.I64, Ll.Id array_size_ptr));
        add_insn (Some is_ltzero_res, Ll.Icmp (Ll.Slt, Ll.I64, index_op, Ll.IConst64 0L));
        term_block (Ll.Cbr (Ll.Id is_ltzero_res, is_ltzero_b, is_gtzero_b));
        start_block (is_ltzero_b);
        add_insn(None, Ll.Call (Ll.Void, Ll.Gid index_out_of_bounds_fn, []));
        term_block (Ll.Unreachable);
        start_block (is_gtzero_b);
        (*Continue if its less than size*)
        add_insn (Some outofbounds_res, Ll.Icmp (Ll.Sge, Ll.I64, index_op, Ll.Id array_size));
        term_block (Ll.Cbr (Ll.Id outofbounds_res, outofbounds_b, not_outofbounds_b));
        start_block (outofbounds_b);
        add_insn(None, Ll.Call (Ll.Void, Ll.Gid index_out_of_bounds_fn, []));
        term_block (Ll.Unreachable);
        start_block (not_outofbounds_b);
        (* Actually perform the index access*)
        add_insn (Some pointer_to_array, Ll.Gep((Ll.Namedt (Symbol.symbol "array_type")), arr_op, [Ll.IConst32 0l; Ll.IConst32 1l]));
        add_insn (Some pointer_to_element, Ll.Gep(lltp, Ll.Id pointer_to_array, [index_op]));
      ] in
      arr_ins @ index_ins @ ins, Ll.Id pointer_to_element, lltp
    | Fld {rcrd = rc; field = TAst.FieldRecord{name = fname; typ}; rcrdname = TAst.RecordName{name = rname;}} -> 
      let exp_ins, op = translate_expr env rc in
      let rcrd_name = Symbol.symbol (record_prefix ^ Symbol.name rname) in
      let record_fields = lookup_record env rcrd_name in
      let idx = lookup_field_index fname record_fields in
      let field_ptr = fresh_variable_gen() in
      let access_ins = 
        [
          add_insn(Some field_ptr, Ll.Gep(Ll.Namedt rcrd_name, op, [Ll.IConst32 0l; Ll.IConst32 (Int32.of_int idx)]));
        ] in
      exp_ins @ access_ins, Ll.Id field_ptr, translate_typ typ
    | Var {ident = Ident {sym}; tp} -> 
      let op, _ = lookup_operand env sym in
      [], op, translate_typ tp
let translate_single_declaration (env : environment) (decl : TAst.single_declaration) : (environment * buildlet list) =
  match decl with
  | Declaration {name = Ident {sym}; tp = typ; body = exp}-> 
    (* Should allocate memory for the variable and store it in the env *)
    let x = fresh_variable_gen () in
    let xtp = translate_typ typ in
    let ins = add_alloca (x, xtp) in
    let upenv = insert_decl env sym (x, xtp) in
    let bins, bop = translate_expr env exp in
    let mins = add_insn (None, Ll.Store (xtp, bop, Ll.Id x)) in
    upenv, [ins] @ bins @ [mins]

let translate_declaration_block (env : environment) (decl_block : TAst.declaration_block) : (environment * buildlet list) = 
  match decl_block with
  | DeclBlock ls -> let (up_env, typed_sd) = 
    List.fold_left
    (
      fun (e, typed_sd) sd -> 
        let (updated_env, tsd) = translate_single_declaration e sd in
        (updated_env, typed_sd @ tsd)
    ) (env, []) ls in
    (up_env, typed_sd)

let translate_for_init (env : environment) (for_init : TAst.for_init) : (environment * buildlet list) = 
  match for_init with
    | FIDecl decl_block -> 
      translate_declaration_block env decl_block
    | FIExpr expr -> 
      let ins, _ = translate_expr env expr in
      env, ins


let rec translate_statement (env : environment) (stmt: TAst.statement) : (environment * buildlet list)= match stmt with
  | TAst.VarDeclStm decl_block -> 
    translate_declaration_block env decl_block
  | TAst.ExprStm {expr = expo} ->
    (
      match expo with
        | Some (exp) ->
          let expins, _ = translate_expr env exp in
          env, expins
        | None -> env, []
    )
  | TAst.IfThenElseStm {cond = cexp; thbr = thstmt; elbro = elstmto} ->
    let _, thstmtins = translate_statement env thstmt in
    let tx = fresh_variable_gen () in (* Label for then branch*)
    let nextx = fresh_variable_gen () in (* Label for return branch from ifel*)
    let tblock = start_block tx in
    let cins, cop = translate_expr env cexp in
    let nextblock = start_block nextx in
    let endins = term_block (Ll.Br (nextx)) in
    (
      match elstmto with
        | Some (elstmt) ->
          let ex = fresh_variable_gen ()in (* Label for else branch*)
          let bins = term_block (Ll.Cbr (cop, tx, ex)) in
          let _, elstmtins = translate_statement env elstmt in
          let eblock = start_block ex in
          env, cins @ [bins] @ [tblock] @ thstmtins @ [endins] @ [eblock] @ elstmtins @ [endins] @ [nextblock]
        | None -> 
          let bins = term_block (Ll.Cbr (cop, tx, nextx)) in
          env, cins @ [bins] @ [tblock] @ thstmtins @ [endins] @ [nextblock]
    )
  | CompoundStm {stms = stmtls} -> 
    let _, insls = List.fold_left 
    (
      fun (env, ls) stmt ->
        let upenv, ins = translate_statement env stmt in
        (upenv, ls @ ins)
    ) (env, []) stmtls in
    env, insls
  | ReturnStm {ret = retexp} -> 
    let x = fresh_variable_gen() in
    (match retexp with
    | Some e ->
      let rins, rop = translate_expr env e in
      let rettyp = type_of_expr e in
      let tbins = term_block (Ll.Ret (translate_rettyp rettyp, Some rop)) in
        env, (rins @ [tbins] @ [
        start_block(x)
      ])
    | None ->
      let tbins = term_block (Ll.Ret (Void, None)) in
      env, ([tbins] @ 
      [
        start_block(x)
      ]))
    (*
    let rins, rop = translate_expr env retexp in
    let tbins = term_block (Ll.Ret (I64, Some rop)) in
     env, rins @ [tbins] @ [
      start_block(fresh_variable_gen())
     ]*)
  | WhileStm {cond = exp; body = stm} -> 
    let condbx = fresh_variable_gen () in
    let (cond_ins_list, c_op) = translate_expr env exp in
    let is_cond_true = fresh_variable_gen () in
    let tbx = fresh_variable_gen () in
    let bbx = fresh_variable_gen () in
    let up_env = {env with loop_labels = Some (condbx, bbx)} in
    let (_, body_ins_list) = translate_statement up_env stm in
    let ins = 
      [
        term_block (Ll.Br (condbx));
        start_block (condbx)
      ] @ cond_ins_list @ 
      [
        add_insn (Some is_cond_true, Ll.Icmp (Ll.Eq, I1, c_op, Ll.IConst1 true));
        term_block (Ll.Cbr (Ll.Id is_cond_true, tbx, bbx));
        start_block (tbx)
      ] @ body_ins_list @ 
      [
        term_block (Ll.Br (condbx));
        start_block (bbx)
      ] in
    (env, ins)
  | BreakStm -> 
    let _, bbx = 
    (
      match env.loop_labels with
      | Some ll-> ll
      | None -> failwith ("Shouldnt be possible")
    ) in
    let ins = 
    [
      term_block (Ll.Br (bbx));
      start_block (fresh_variable_gen ()) (*Hack to make sure we avoid terminating a block twice*)
    ] in
    (env, ins)
  | ContinueStm -> 
    let cbx, _  = 
    (
      match env.loop_labels with
      | Some ll-> ll
      | None -> failwith ("Shouldnt be possible")
    ) in
    let ins = 
      [
        term_block (Ll.Br (cbx));
        start_block (fresh_variable_gen ()) (*Hack to make sure we avoid terminating a block twice*)
      ] in
      (env, ins)
  | ForStm {init = fio; cond = cexpo; update = upexpo; body = bstmt} -> 
    let update_x = fresh_variable_gen () in
    let cond_x = fresh_variable_gen () in
    let loop_x = fresh_variable_gen () in
    let end_x = fresh_variable_gen () in
    let upenv, init_ins = 
    (
      match fio with 
        | Some fi ->
          translate_for_init env fi
        | None ->
          env, []
    ) in
    let cond_ins =
      (
        match cexpo with
          | Some cexp ->
            let ins, cop = translate_expr upenv cexp in
            ins @
            [
              term_block (Ll.Cbr (cop, loop_x, end_x)) ;
            ]
          | None ->
            [
              term_block (Ll.Br (loop_x))
            ]
      ) in
    let update_ins =
      (
        match upexpo with
          | Some upexp ->
            let ins, _ = translate_expr upenv upexp in
          ins
          | None ->
            []
      ) in
    let upenv_looplabels = {upenv with loop_labels = Some (update_x, end_x)} in
    let _, body_ins = translate_statement upenv_looplabels bstmt in
    let for_ins = 
    init_ins @
      [
        term_block (Ll.Br (cond_x)) ;
        start_block (update_x) 
      ] @ update_ins @
      [
        term_block (Ll.Br (cond_x)) ;
        start_block (cond_x) 
      ] @ cond_ins @
      [
        start_block (loop_x) 
      ] @ body_ins @
      [
        term_block (Ll.Br (update_x)) ;
        start_block (end_x) 
      ] in
    env, for_ins
    
let get_public_func_list () = 
  let open Ll in
    [
      (* Visible user functions *)
      (Symbol.symbol "bytes_array_to_string", ([Ptr], Ptr));
      (Symbol.symbol "string_to_bytes_array", ([Ptr], Ptr));
      (Symbol.symbol "byte_to_int_unsigned", ([I8], I64));
      (Symbol.symbol "byte_to_int_signed", ([I8], I64));
      (Symbol.symbol "int_to_byte_unsigned", ([I64], I8));
      (Symbol.symbol "int_to_byte_signed", ([I64], I8));
      (Symbol.symbol "ascii_ord", ([Ptr], I64));
      (Symbol.symbol "ascii_chr", ([I64], Ptr));
      (Symbol.symbol "string_concat", ([Ptr; Ptr], Ptr));
      (Symbol.symbol "substring", ([Ptr; I64; I64], Ptr));
      (Symbol.symbol "int_to_string", ([I64], Ptr));
      (Symbol.symbol "string_to_int", ([Ptr], I64));
      (Symbol.symbol "input_byte", ([Ptr], I64));
      (Symbol.symbol "output_byte", ([I8; Ptr], I1));
      (Symbol.symbol "input_bytes_array", ([I64; Ptr], Ptr));
      (Symbol.symbol "output_bytes_array", ([Ptr; Ptr], Void));
      (Symbol.symbol "output_string", ([Ptr; Ptr], Void));
      (Symbol.symbol "seek_in_file", ([I64; I1; Ptr], I1));
      (Symbol.symbol "pos_in_file", ([Ptr], I64));
      (Symbol.symbol "close_file", ([Ptr], I1));
      (Symbol.symbol "flush_file", ([Ptr], I1));
      (Symbol.symbol "error_in_file", ([Ptr], I1));
      (Symbol.symbol "end_of_file", ([Ptr], I1));
      (Symbol.symbol "get_eof", ([], I64));
      (Symbol.symbol "open_file", ([Ptr; Ptr], Ptr));
      (Symbol.symbol "get_stdin", ([], Ptr));
      (Symbol.symbol "get_stderr", ([], Ptr));
      (Symbol.symbol "get_stdout", ([], Ptr));
      (Symbol.symbol "get_cmd_args", ([], Ptr));
      (Symbol.symbol "exit", ([I64], Void));
      (*Others*)
      (Symbol.symbol "print_integer", ([I64], Void));
      (Symbol.symbol "read_integer", ([], I64));
    ]
let create_initial_environment : environment =
  let pubfunclist = get_public_func_list () in
  let emptyenv = {id = Symbol.Table.empty; loop_labels = None ; strings = Symbol.Table.empty; records = Symbol.Table.empty} in
  let init_env = List.fold_left
  (
    fun env func -> 
      match func with
      | (sym, (_, ret)) ->
      let upenv = insert_func env sym (sym, ret) in
      upenv 
  ) emptyenv pubfunclist in
  init_env
let translate_fundecl (fundecl : TAst.fundecl) (env : environment): Ll.gid * Ll.fdecl = 
  match fundecl with
  |  {funname = Ident {sym}; funtyp = FunTyp {ret; params} ; body} -> 
    let gid = Symbol.symbol (function_prefix ^ (Symbol.name sym)) in
    let fparamstyp, label_params, upenv, alloc_store_ins = List.fold_right
    (
      fun param (param_tp_acc, lbl_param_acc, accenv, insacc)  ->
        (
          match param with 
          | TAst.Param {paramname = (TAst.Ident {sym}); typ} ->
            let translated_param_tp = translate_typ typ in
            let param_id = Symbol.symbol (arg_prefix ^ (Symbol.name sym)) in
            let newx = fresh_variable_gen () in
            let alloc_ins = add_alloca (newx, translated_param_tp) in
            let copy_ins = add_insn (None, Ll.Store (translated_param_tp, Ll.Id param_id, Ll.Id newx)) in
            let upenv = insert_decl accenv sym (newx, translated_param_tp) in
            (translated_param_tp :: param_tp_acc, param_id :: lbl_param_acc, upenv, insacc @ [alloc_ins; copy_ins])
        ) 
    ) params ([],[], env, []) 
    in (* A list of all parameter types *)
    let rettyp = translate_rettyp ret in (* The return type of the function *) 
    let terminator = 
    (
      match rettyp with
      | Void -> term_block (Ll.Ret (Void, None))
      | _ -> term_block (Ll.Unreachable)
    ) in
    let _, insn = List.fold_left 
    (
      fun (env, insls) stmt -> 
        let upenv, ins = translate_statement env stmt in
        (upenv, insls @ ins)
    ) (upenv, []) body in
    let all_insn = alloc_store_ins @ insn @ [terminator] in
    let composed_block = seq_buildlets all_insn in
    let cfg = get_cfg (composed_block empty_cfg_builder) in
    (gid, {
        fty = (fparamstyp, rettyp); param = label_params; cfg
      })
let update_func_env (prog_frag : TAst.program_fragment) (env : environment) : environment =
  match prog_frag with
  | FunDecl {funname = Ident {sym}; funtyp = FunTyp {ret; _} ; _} ->
    insert_func env sym (Symbol.symbol (function_prefix ^ (Symbol.name sym)), (translate_rettyp ret))
  | _ -> env

let rec get_string_from_expr(exp : TAst.expr) (string_set : StringSet.t) : StringSet.t = 
  match exp with
  | String {string = s} -> StringSet.add s string_set
  | BinOp {left; right; _} -> let up_string_set1 = get_string_from_expr left string_set in
                            let up_string_set2 = get_string_from_expr right string_set in
                            StringSet.union up_string_set1 up_string_set2
  | UnOp {operand; _} -> get_string_from_expr operand string_set
  | LengthOf {expr; _} -> get_string_from_expr expr string_set
  | Lval lvl -> (match lvl with
    | Var _ -> string_set
    | Idx {arr; index; _} ->  let up_string_set1 = get_string_from_expr arr string_set in
                            let up_string_set2 = get_string_from_expr index string_set in
                            StringSet.union up_string_set1 up_string_set2
    | Fld {rcrd; _} -> get_string_from_expr rcrd string_set)
  | Assignment {rhs; _} -> get_string_from_expr rhs string_set
  | Rcrd {fields; _} -> let up_string_set = List.fold_left(fun ss field ->
    get_string_from_expr (snd field) ss
    ) string_set fields in 
    up_string_set
  | Call {args; _} -> let up_string_set = List.fold_left(
    fun ss arg -> 
      get_string_from_expr arg ss) string_set args in
      up_string_set
  | CommaExpr {left; right; _} -> let up_string_set1 = get_string_from_expr left string_set in
                            let up_string_set2 = get_string_from_expr right string_set in
                            StringSet.union up_string_set1 up_string_set2
  | _ -> string_set

let get_string_from_decl_block (db : TAst.declaration_block) (string_set : StringSet.t) : StringSet.t =
  (match db with
  | DeclBlock (sdl) -> List.fold_left
    (
    fun ss sd -> 
      get_string_from_expr
      (match sd with
      | TAst.Declaration {body; _} -> body) ss
    ) string_set sdl
      )

let rec get_strings_from_stmt(stm : TAst.statement) (string_set : StringSet.t) : StringSet.t =
  match stm with
  | VarDeclStm db -> get_string_from_decl_block db string_set
  | ExprStm {expr;} -> if Option.is_some expr then
    let exp = Option.get expr in
    get_string_from_expr exp string_set else string_set
  | IfThenElseStm {cond; thbr; elbro} -> let up_string_set1 = get_string_from_expr cond string_set in
                                        let up_string_set2 = get_strings_from_stmt thbr string_set in
                                        let up_string_set3 = if Option.is_some elbro then
                                          get_strings_from_stmt (Option.get elbro) string_set else string_set in
                                          StringSet.union (StringSet.union up_string_set1 up_string_set2) up_string_set3
  | WhileStm {cond; body} -> let up_string_set1 = get_string_from_expr cond string_set in
                            let up_string_set2 = get_strings_from_stmt body string_set in
                            StringSet.union up_string_set1 up_string_set2 
  | ForStm {init; cond; body; update} -> let up_string_set1 = if Option.is_some init then 
    let init_v = Option.get init in
    (match init_v with
      | FIDecl db -> get_string_from_decl_block db string_set
      | FIExpr exp -> get_string_from_expr exp string_set)
      else string_set in
    let up_string_set2 = if Option.is_some cond then 
      let cond_v = Option.get cond in
      get_string_from_expr cond_v string_set 
      else string_set in
    let up_string_set3 = if Option.is_some update then 
      let update_v = Option.get update in
      get_string_from_expr update_v string_set 
    else string_set in
    let up_string_set4 = get_strings_from_stmt body string_set in
    (StringSet.union
      (StringSet.union
        (StringSet.union
          up_string_set4 up_string_set3) up_string_set2) up_string_set1)
  | CompoundStm  {stms} -> let up_string_set = List.fold_left(
                            fun ss stm ->
                              get_strings_from_stmt stm ss) string_set stms in
                              up_string_set 
  | ReturnStm {ret;} -> let up_string_set = if Option.is_some ret then
                        let ret_v = Option.get ret in 
                        get_string_from_expr ret_v string_set else
                        string_set in
                        up_string_set
  | _ -> string_set

let get_strings_from_funs(prog_frag : TAst.program_fragment) (string_set : StringSet.t) : StringSet.t =
  match prog_frag with
  | FunDecl {body; _} -> let up_string_set = List.fold_left(
      fun env stmt -> get_strings_from_stmt stmt env
    ) string_set body in up_string_set
  | RecDecl _-> string_set



let translate_recdecl (recdecl : TAst.recdecl) (env : environment) : environment * (Symbol.symbol * Ll.ty) =
  (* Updates the environment with the recdecl and returns it along with a tdecl*)
  match recdecl with
  | {recname = RecordName {name}; fields} -> 
    let rec_name = Symbol.symbol (record_prefix ^ (Symbol.name name)) in
    let _, envfields, rec_types = List.fold_right 
      (
        fun f (ctr, fieldsacc, rectypes) -> 
          (match f with
            | TAst.FieldRecord {name; typ} -> 
              let lltyp = translate_typ typ in
              let field = name, ctr, lltyp in
              ctr+1, field :: fieldsacc,  rectypes @ [lltyp]
          )
      )  fields (0, [], []) in
    let upenv = insert_record env rec_name envfields in
    upenv, (rec_name, Ll.Struct rec_types)

let translate_prog (prog : TAst.program) : Ll.prog = 
  (*foldleft on program -> call translate_fundecl*)
  (* emptyenv contains all external functions *)
  let emptyenv = create_initial_environment in
  (* Generate all the strings *)
  let empty_set = StringSet.empty in

  let up_string_set = List.fold_left 
  (
    fun env frag -> get_strings_from_funs frag env
  ) empty_set prog in 
  let up_string_set_with_empty = StringSet.add "" up_string_set in
  
  let string_list = StringSet.to_list up_string_set_with_empty in
  
  (* Loop through the string set, and add it to environment *)
  (* Loop through the string set and add it to global declarations *)
  let string_empty_env, gdecls = List.fold_left 
  (
    fun (env, gdecls) str -> 
      let str_id = Symbol.symbol (string_prefix ^ (Symbol.name (fresh_variable_gen ()))) in
      let upenv = { env with strings = Symbol.Table.add (Symbol.symbol str) ((Ll.Gid str_id)) env.strings} in
      let str_length = String.length str in
      let ty = Ll.Struct [Ll.I64; (Ll.Array (str_length, Ll.I8))] in
      let gdecl = str_id ,(ty, Ll.GStruct [(Ll.I64, Ll.GInt str_length); (Ll.Array (str_length, Ll.I8), Ll.GString str)]) in
      upenv, gdecl :: gdecls
  ) (emptyenv, []) string_list in
  

  (* Initial environment contains all function declarations to allow for mutual recursion*)
  let initenvironment = List.fold_left 
  (
    fun env frag -> update_func_env frag env
  ) string_empty_env prog in

  let recordenvironment, tdecls = List.fold_left
  (
      fun (env, tdecls) frag -> 
        (
          match frag with
          | TAst.RecDecl rd -> 
            let upenv, tdecl = translate_recdecl rd env in
            upenv, tdecl :: tdecls 
          | _ -> env, tdecls
        ) 
  ) (initenvironment, []) prog in

  (* Generate all function declarations and their body*)
  let functiondecls = List.fold_left 
  (
    fun acc frag -> 
      (match frag with
        | TAst.FunDecl fd -> (translate_fundecl fd recordenvironment) :: acc
        | RecDecl _ -> acc
      )
  ) [] prog in
  let pubfuncs = get_public_func_list () in
  {
    tdecls = [Symbol.symbol "array_type", (Ll.Struct [Ll.I64; Ll.Array (0, Ll.I8)])] @ tdecls ;
    extgdecls = [] ;
    gdecls = gdecls ;
    extfuns = pubfuncs @ [
      (*Not visible by user*)
      (Symbol.symbol "compare_strings", ([Ptr; Ptr], I64));
      (Symbol.symbol "allocate_record", ([I32], Ptr));
      (Symbol.symbol "raw_allocate_on_heap", ([I32], Ptr));
      (Symbol.symbol "allocate_array", ([I32; I64; Ptr], Ptr));
      (Symbol.symbol "report_error_array_index_out_of_bounds", ([], Void));
      (Symbol.symbol "report_error_nil_access", ([], Void));
      (Symbol.symbol "report_error_division_by_zero", ([], Void));
    ] ;
    fdecls = functiondecls
  }
  (*
  let initial_environment = create_initial_environment in
  let _, all_insn = List.fold_left (
    fun (env, insls) stmt -> 
      let upenv, ins = translate_statement env stmt in
      (upenv, insls @ ins)
  ) (initial_environment, []) prog in
  let composed_block = seq_buildlets all_insn in
  let cfg = get_cfg (composed_block empty_cfg_builder) in
  {
    tdecls = [] ;
    extgdecls = [] ;
    gdecls = [] ;
    extfuns = [
      (Symbol.symbol "print_integer", ([I64], Void));
      (Symbol.symbol "read_integer", ([], I64));
      (Symbol.symbol "error_div_by_zero", ([], Void));
    ] ;
    fdecls = [
      (Symbol.symbol "dolphin_main", {
        fty = ([], I64); param = []; cfg
      })
    ]
  }
*)
  


