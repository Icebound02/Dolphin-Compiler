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
          | Plus -> add_insn (Some x, Ll.Binop (Ll.Add, ty, lop, rop))
          | Minus -> add_insn (Some x, Ll.Binop (Ll.Sub, ty, lop, rop))
          | Mul -> add_insn (Some x, Ll.Binop (Ll.Mul, ty, lop, rop)) 
          | Div -> add_insn (Some x, Ll.Binop (Ll.SDiv, ty, lop, rop)) (*Should add code that exits if the divisor is zero (rop)*)
          | Rem -> add_insn (Some x, Ll.Binop (Ll.SRem, ty, lop, rop))
          | Lt -> add_insn (Some x, Ll.Icmp (Ll.Slt, ty, lop, rop))
          | Le -> add_insn (Some x, Ll.Icmp (Ll.Sle, ty, lop, rop))
          | Gt -> add_insn (Some x, Ll.Icmp (Ll.Sgt, ty, lop, rop))
          | Ge -> add_insn (Some x, Ll.Icmp (Ll.Sge, ty, lop, rop))
          | Lor -> add_insn (Some x, Ll.Binop (Ll.Or, ty, lop, rop))
          | Land -> add_insn (Some x, Ll.Binop (Ll.And, ty, lop, rop))
          | Eq -> add_insn (Some x, Ll.Icmp (Ll.Eq, ty, lop, rop))
          | NEq -> add_insn (Some x, Ll.Icmp (Ll.Sle, ty, lop, rop))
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


