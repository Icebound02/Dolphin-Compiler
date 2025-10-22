%{
  open Ast
  open Location
%}

%start <Ast.program> prog
// end of file
%token EOF
// integer literals
%token <int64> INT_LIT
// booleans
%token TRUE FALSE
// length operation; for arrays and strings
%token LENGTHOF
// arithmetic oprations
%token PLUS MINUS MUL DIV REM
// comparison operators
%token LT LE GT GE
// logical operations
%token LOR LAND LNOT
// equality
%token EQ NEQ
// assignment
%token ASSIGN
// punctuation
%token COLON COMMA SEMICOLON
// accessors
%token DOT LBRACKET RBRACKET
// braces
%token LBRACE RBRACE
// parentheses
%token LPAREN RPAREN
// identifiers
%token <string> IDENT
// keywords
%token NIL VAR IF ELSE WHILE FOR BREAK CONTINUE RETURN NEW
// types
%token INT BOOL STRING BYTE VOID RECORD

%nonassoc ELSE
%nonassoc IF

%left PLUS MINUS
%left MUL DIV REM
%nonassoc NEG LNOT 
%left LOR
%left LAND

%nonassoc LT LE GT GE EQ NEQ

%right ASSIGN
%%


bool:
    | TRUE {true}
    | FALSE {false}

%inline op: 
    | PLUS {Plus {loc = make_location ($startpos, $endpos)}}
    | MINUS {Minus {loc = make_location ($startpos, $endpos)}}
    | MUL {Mul {loc = make_location ($startpos, $endpos)}}
    | DIV {Div {loc = make_location ($startpos, $endpos)}}
    | REM {Rem {loc = make_location ($startpos, $endpos)}}
    | LT {Lt {loc = make_location ($startpos, $endpos)}}
    | LE {Le {loc = make_location ($startpos, $endpos)}}
    | GT {Gt {loc = make_location ($startpos, $endpos)}}
    | GE {Ge {loc = make_location ($startpos, $endpos)}}
    | LOR {Lor {loc = make_location ($startpos, $endpos)}}
    | LAND {Land {loc = make_location ($startpos, $endpos)}}
    | EQ {Eq {loc = make_location ($startpos, $endpos)}}
    | NEQ {NEq {loc = make_location ($startpos, $endpos)}}

unop:
    | LNOT {Lnot {loc = make_location ($startpos, $endpos)}}
    | MINUS {Neg {loc = make_location ($startpos, $endpos)}}


%inline lval:
    | i = IDENT {Var (Ident {name = i; loc = make_location ($startpos, $endpos)})}

args: 
    | exp = expr { [exp] }
    | exp = expr COMMA ls = args { [exp] @ ls }


expr: 
    | i = INT_LIT { Integer {int = i; loc = make_location ($startpos, $endpos)}}
    | b = bool { Boolean {bool = b; loc = make_location ($startpos, $endpos)}}
    | left = expr op = op right = expr {BinOp {left = left; op = op; right = right; loc = make_location ($startpos, $endpos)}}
    | unop = unop exp = expr %prec NEG {UnOp {op = unop; operand = exp; loc = make_location ($startpos, $endpos)}}
    | lval = lval {Lval lval}
    | lvl = lval ASSIGN rhs = expr { Assignment {lvl = lvl; rhs = rhs; loc = make_location ($startpos, $endpos)}}
    | name = IDENT LPAREN args = args RPAREN {Call {fname = Ident {name = name; loc = make_location ($startpos, $endpos)}; args = args; loc = make_location ($startpos, $endpos)}}

exprstmt:
    | exp = expr { Some exp }
    |   { None }

typ:
    | BOOL { Bool {loc = make_location ($startpos, $endpos)}}
    | INT { Int {loc = make_location ($startpos, $endpos)}}

conditionalexpr:
    | LPAREN exp = expr RPAREN {exp}

conditionalbody:
    | body = stmt {body}

%inline elseopt:
    | ELSE body = conditionalbody {Some body}
    |       { None }



singledecl:
    | id = IDENT ASSIGN exp = expr { Declaration {name = Ident {name = id; loc = make_location ($startpos, $endpos)}; tp = None; body = exp; loc = make_location ($startpos, $endpos)} }
    | id = IDENT COLON typ = typ ASSIGN exp = expr { Declaration {name = Ident {name = id; loc = make_location ($startpos, $endpos)}; tp = Some typ; body = exp; loc = make_location ($startpos, $endpos)} }
declblock:
    | sdecl = singledecl SEMICOLON { [sdecl] }
    | sdecl = singledecl COMMA ls = declblock { [sdecl] @ ls } 
compoundstmt:
    | stmt = stmt { [stmt]}
    | stmt = stmt ls = compoundstmt { [stmt] @ ls}
ifstmt:   
    | IF cexp = conditionalexpr tcb = conditionalbody elseoption = elseopt { IfThenElseStm {cond = cexp; thbr = tcb; elbro = elseoption; loc = make_location ($startpos, $endpos)}}
forinit:
    | exp = expr { Some (FIExpr exp)}
    | VAR db = declblock {Some (FIDecl (DeclBlock {declarations = db; loc = make_location ($startpos, $endpos)}))}
    |           { None }
forcondorupdate:
    | exp = expr {Some exp}
    |            { None }

forstmt:
    | FOR LPAREN forinit = forinit SEMICOLON forcond = forcondorupdate SEMICOLON forupdate = forcondorupdate RPAREN bod = conditionalbody 
        { ForStm {init = forinit; cond = forcond; update = forupdate; body = bod; loc = make_location ($startpos, $endpos)}}

stmt:
    | VAR decls = declblock { VarDeclStm (DeclBlock {declarations = decls; loc = make_location ($startpos, $endpos)}) }
    | exp = exprstmt SEMICOLON { ExprStm {expr = exp; loc = make_location ($startpos, $endpos)}}
    | ifstmt = ifstmt { ifstmt }
    | WHILE cexp = conditionalexpr bstmt = conditionalbody {WhileStm {cond = cexp; body = bstmt; loc = make_location ($startpos, $endpos)} }
    | fstmt = forstmt { fstmt }
    | BREAK SEMICOLON { BreakStm {loc = make_location ($startpos, $endpos)} }
    | CONTINUE SEMICOLON { ContinueStm {loc = make_location ($startpos, $endpos)} }
    | RETURN exp = expr SEMICOLON { ReturnStm {ret = exp; loc = make_location ($startpos, $endpos)} }
    | LBRACKET cmpstmt = compoundstmt RBRACKET { CompoundStm {stms = cmpstmt; loc = make_location ($startpos, $endpos)} }
prog:
    | stmts = stmt* EOF {stmts};
