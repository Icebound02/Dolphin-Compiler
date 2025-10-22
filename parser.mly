%{
  open Ast
%}

%start <Ast.program option> prog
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


%nonassoc LT LE GT GE EQ NEQ

%left PLUS MINUS
%left MUL DIV REM
%nonassoc NEG LNOT 
%left LOR
%left LAND


%%


bool:
    | TRUE {true}
    | FALSE {false}

%inline op: 
    | PLUS {Plus {loc = $startpos}}
    | MINUS {Minus {loc = $startpos}}
    | MUL {Mul {loc = $startpos}}
    | DIV {Div {loc = $startpos}}
    | REM {Rem {loc = $startpos}}
    | LT {Lt {loc = $startpos}}
    | LE {Le {loc = $startpos}}
    | GT {Gt {loc = $startpos}}
    | GE {Ge {loc = $startpos}}
    | LOR {Lor {loc = $startpos}}
    | LAND {Land {loc = $startpos}}
    | EQ {Eq {loc = $startpos}}
    | NEQ {NEq {loc = $startpos}}

%inline unop:
    | MINUS %prec NEG {Neg {loc = $startpos}}
    | LNOT {Lnot {loc = $startpos}}


%inline lval:
    | i = IDENT {Var (Ident {name = i; loc = $startpos})}

%inline args: 
    | exp = expr { [exp] }
    | exp = expr COMMA ls = args { [exp] @ ls }


expr: 
    | i = INT_LIT { Integer {int = i; loc = $startpos}}
    | b = bool { Boolean {bool = b; loc = $startpos}}
    | left = expr op = op right = expr {BinOp {left = left; op = op; right = right; loc = $startpos}}
    | unop = unop exp = expr {UnOp {op = unop; operand = exp; loc = $startpos}}
    | lval = lval {Lval {lval}}
    | lvl = lval ASSIGN rhs = expr { Assignment {lvl = lvl; rhs = rhs; loc = $startpos}}
    | name = IDENT LPAREN args = args RPAREN {Call {fname = name; args = args; loc = $startpos}}

exprstmt:
    |   { None }
    | exp = expr { Some exp }

typ:
    | BOOL { Bool {loc = $startpos}}
    | INT { Int {loc = $startpos}}

conditionalexpr:
    | LPAREN exp = expr RPAREN {exp}

conditionalbody:
    | body = stmt {body}

elseopt:
    |  {None}
    | ELSE body = conditionalbody {Some conditionalbody} 

forinit:
    |   {None}
    | exp = expr { Some exp}
    | db = declblock {Some db}

forcondorupdate:
    |   {None}
    | exp = expr {Some exp}

singledecl:
    | id = IDENT ASSIGN exp = expr { Declaration {name = id; tp = None; body = exp; loc = $startpos} }
    | id = IDENT COLON typ = typ ASSIGN exp = expr { Declaration {name = id; tp = Some typ; body = exp; loc = $startpos} }
declblock:
    | sdecl = singledecl SEMICOLON { [sdecl] }
    | sdecl = singledecl COMMA ls = declblock { [sdecl] @ ls } 
compoundstmt:
    | stmt = stmt { [stmt]}
    | stmt = stmt ls = compoundstmt { [stmt] @ ls}
stmt:
    | VAR decls = declblock { VarDeclStm (DeclBlock {declarations = decls; loc = $startpos}) }
    | exp = exprstmt SEMICOLON { ExprStm {expr = exp; loc = $startpos}} 
    | IF cexp = conditionalexpr tcb = conditionalbody elseoption = elseopt { IfThenElseStm {cond = cexp; thbr = tcb; elbro = elseoption; loc = $startpos}}
    | WHILE cexp = conditionalexpr bstmt = conditionalbody {WhileStm {cond = cexpr; body = bstmt; loc = $startpos} }
    | FOR LPAREN forinit = forinit SEMICOLON forcond = forcondorupdate SEMICOLON forupdate = forcondorupdate RPAREN bod = conditionalbody 
        { ForStm {init = forinit; cond = forcond; update = forupdate; body = bod; loc = $startpos}}
    | BREAK SEMICOLON { BreakStm {loc = $startpos} }
    | CONTINUE SEMICOLON { ContinueStm {loc = $startpos} }
    | RETURN exp = expr { ReturnStm {ret = exp; loc = $startpos} }
    | LBRACKET cmpstmt = compoundstmt RBRACKET { CompoundStm {stms = cmpstmt; loc = $startpos} }
prog:
    | stmts = stmt* EOF {stmts};
