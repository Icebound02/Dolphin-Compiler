module TAst = TypedAst
open CfgBuilder


exception Unimplemented (* your code should eventually compile without this exception *)

let ctr = ref 0

let rst = fun ctr -> ctr := 0
let inc = fun ctr -> ctr := !ctr + 1 ; !ctr - 1

let fresh_variable_gen : Symbol.symbol = Symbol.symbol (string_of_int (inc ctr))

type environment = { id : (Ll.operand * Ll.ty) Symbol.Table.t }

let lookup_operand env sym = 
  Symbol.Table.find sym env.id


let translate_typ = function
 | TAst.Int -> Ll.I64
 | TAst.Bool -> Ll.I1
 | _ -> failwith ("Error type - something went wrong")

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
 | _ -> failwith ("Should never happen")

 let translate_cnd = function
 | TAst.Lt -> Ll.Slt
 | TAst.Le -> Ll.Sle
 | TAst.Gt -> Ll.Sgt
 | TAst.Eq -> Ll.Eq
 | TAst.NEq -> Ll.Ne 
 |_ -> failwith ("Should never happen")

let rec type_of_expr = function
  | TAst.Integer _ -> TAst.RetTyp TAst.Int
  | TAst.Boolean _ -> TAst.RetTyp TAst.Bool
  | TAst.BinOp {tp; _} -> TAst.RetTyp tp
  | TAst.UnOp {tp; _} -> TAst.RetTyp tp
  | TAst.Lval lvl -> type_of_lval lvl
  | TAst.Assignment {tp; _} -> TAst.RetTyp tp
  | TAst.Call {tp; _} -> tp
and type_of_lval = function
  | TAst.Var {tp; _} -> TAst.RetTyp tp

let rec translate_expr (env : environment) (expr:TAst.expr) : (buildlet list * Ll.operand) = match expr with
  | TAst.Integer {int = i} ->  [], Ll.IConst64 i
  | TAst.Boolean {bool = b} -> [], Ll.BConst b
  | TAst.BinOp {left = lexp ; op = binop; right = rexp; tp = typ} -> 
    let l, lop = translate_expr env lexp in
    let r, rop = translate_expr env rexp in
    let ty = translate_typ typ in
    let x = fresh_variable_gen in
    let boins = 
      (
        match binop with
          | Plus | Minus | Mul | Rem | Lor | Land -> add_insn (Some x, Ll.Binop (translate_binop binop, ty, lop, rop))
          | Div -> add_insn (Some x, Ll.Binop (Ll.SDiv, ty, lop, rop)) (*Should add code that exits if the divisor is zero (rop)*)
          | Lt | Le | Gt | Ge | Eq | NEq -> add_insn (Some x, Ll.Icmp (translate_cnd binop, ty, lop, rop))
      ) in
    l @ r @ [boins], Ll.Id x
  | TAst.UnOp {op = unop; operand = opexpr; tp = typ} ->
    let opins, op = translate_expr env opexpr in
    let x = fresh_variable_gen in
    let ins = 
    (
      match unop with
        | Neg ->
          [
            add_insn (Some x, Ll.Binop (Ll.Sub, I64, (Ll.IConst64 0L), op))
          ]
        | Lnot -> 
          [
            add_insn (Some x, Ll.Binop (Ll.Xor, I1, (Ll.BConst true), op))
          ]
    ) in
    opins @ ins, Ll.Id x
  | TAst.Lval (Var {ident = Ident {sym}; tp = _}) -> 
    (* Return the operand location of the lval *)
    let x = fresh_variable_gen in
    let op, ty = lookup_operand env sym in
    let loadins = add_insn (Some x, Ll.Load (ty, op)) in
    [loadins], Ll.Id x
  | TAst.Assignment {lvl = (Var {ident = Ident {sym}; tp = _}); rhs = rexp; tp = tp} -> 
    let op, ty = lookup_operand env sym in
    let rexpins, rexpop = translate_expr env rexp in
    let ins = add_insn (None, Ll.Store (ty, rexpop, op)) in
    rexpins @ [ins], op (*Returns the lval operand*)
  | TAst.Call {fname = Ident {sym}; args = expls; tp = typ} ->
    let var = 
    (
      match typ with
      | Void -> None
      | RetTyp _ -> Some fresh_variable_gen
    ) in
    let (insls, paramls) = List.fold_left (
      fun (paramins, acc) arg -> 
        let pins, pop = translate_expr env arg in
        (paramins @ pins, acc @ [(translate_rettyp (type_of_expr arg), pop)])
      ) ([],[]) expls in
    let cins = add_insn (var, Ll.Call (translate_rettyp typ, Ll.Gid sym, paramls)) in
      insls @ [cins], if Option.is_some var then Ll.Id (Option.get var) else Ll.Null

let rec translate_statement (stmt: TAst.statement) = match stmt with
  | VarDeclStm _ -> raise Unimplemented
  | _ -> raise Unimplemented

let translate_prog prog = raise Unimplemented


