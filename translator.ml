module TAst = TypedAst
open CfgBuilder


exception Unimplemented (* your code should eventually compile without this exception *)

let ctr = ref 0

let rst = fun ctr -> ctr := 0
let inc = fun ctr -> ctr := !ctr + 1 ; !ctr - 1

let fresh_variable_gen : Symbol.symbol = Symbol.symbol (string_of_int (inc ctr))

let translate_typ = function
 | TAst.Int -> Ll.I64
 | Bool -> Ll.I1
 | _ -> failwith ("Wtf how?")

 let translate_binop = function
 | TAst.Plus -> Ll.Add
 | TAst.Minus -> Ll.Sub
 | TAst.Mul -> Ll.Mul
 | TAst.Div -> Ll.SDiv 
 | TAst.Rem -> Ll.SRem
 | TAst.Lor -> Ll.Or
 | TAst.Land -> Ll.And
 | _ -> raise Unimplemented

 let translate_cnd = function
 | TAst.Lt -> Ll.Slt
 | TAst.Le -> Ll.Sle
 | TAst.Gt -> Ll.Sgt
 | TAst.Eq -> Ll.Eq
 | TAst.NEq -> Ll.Ne 
 |_ -> raise Unimplemented

let rec translate_expr (expr:TAst.expr) : (buildlet list * Ll.operand) = match expr with
  | TAst.Integer {int = i} ->  [], Ll.IConst64 i
  | TAst.Boolean {bool = b} -> [], Ll.BConst b
  | TAst.BinOp {left = lexp ; op = binop; right = rexp; tp = typ} -> 
    let l, lop = translate_expr lexp in
    let r, rop = translate_expr rexp in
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
    let opins, op = translate_expr opexpr in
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
  | TAst.Lval (Var {ident = i; tp = typ}) -> raise Unimplemented

  | _ -> raise Unimplemented

let rec translate_statement (stmt: TAst.statement) = match stmt with
  | VarDeclStm _ -> raise Unimplemented
  | _ -> raise Unimplemented

let translate_prog prog = raise Unimplemented


