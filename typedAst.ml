(* -- Use this in your solution without modifications *)
module Sym = Symbol

type recordname = RecordName of {name : Sym.symbol}

type ident = Ident of {sym : Sym.symbol}

type typ = 
| Int 
| Bool
| Str
| Byte
| Array of {typ : typ}
| Record of {recordname : recordname}
| ErrorType

type recordfield = FieldRecord of {name : Sym.symbol; typ : typ}

type rettyp = Void | RetTyp of typ

type gentype =
| Determined of rettyp
| Undetermined of int

type binop = | Plus | Minus | Mul | Div | Rem | Lt 
  | Le | Gt | Ge | Lor | Land | Eq | NEq

type unop = | Neg | Lnot

type expr =
| Integer of {int : int64}
| Boolean of {bool : bool}
| String of {string : string}
| BinOp of {left : expr; op : binop; right : expr; tp : typ}
| UnOp of {op : unop; operand : expr; tp : typ}
| LengthOf of {expr : expr}
| Lval of lval
| Assignment of {lvl : lval; rhs : expr; tp : typ}
| Rcrd of {rcrdtp : recordname; fields : (recordfield * expr) list}
| Arr of {tp: typ; len : expr}
| Nil of {gt : gentype}
| Call of {fname : ident; args : expr list; tp : rettyp}
| CommaExpr of {left : expr; right : expr; tp: rettyp}
and lval =
| Var of {ident : ident; tp : typ}
| Idx of {arr : expr; index : expr; tp : typ}
| Fld of {rcrd : expr; field : recordfield; rcrdname : recordname}

type single_declaration = Declaration of {name : ident; tp : typ; body : expr}

type declaration_block = DeclBlock of single_declaration list

type for_init =
| FIDecl of declaration_block
| FIExpr of expr

type statement =
| VarDeclStm of declaration_block
| ExprStm of {expr : expr option}
| IfThenElseStm of {cond : expr; thbr : statement; elbro : statement option}
| WhileStm of {cond : expr; body : statement}
| ForStm of { init : for_init option 
            ; cond : expr option
            ; update : expr option
            ; body : statement }
| BreakStm
| ContinueStm
| CompoundStm of {stms : statement list}
| ReturnStm of {ret : expr option}

type param = Param of {paramname : ident; typ : typ}

type funtype = FunTyp of {ret : rettyp; params : param list}

type fundecl = {funname : ident; funtyp : funtype; body : statement list}

type recdecl = {recname : recordname; fields: recordfield list;}

type program_fragment = 
| FunDecl of fundecl
| RecDecl of recdecl

type program = program_fragment list