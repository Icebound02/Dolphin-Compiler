%{
  open Ast
  open Location
%}

%start <Ast.program option> prog
// end of file
%token EOF
// integer literals
%token <int64> INT_LIT
//String Literal
%token <string> STRING_LIT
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

%nonassoc IF
%nonassoc ELSE

%right ASSIGN

%left COMMA
%left LOR
%left LAND
%nonassoc LT LE GT GE EQ NEQ

%left PLUS MINUS
%left MUL DIV REM
%nonassoc NEG LNOT 
%nonassoc LBRACE RBRACE
%left DOT

%%


bool:
    | TRUE {true}
    | FALSE {false}

typ:
    | INT {Int {loc = make_location ($startpos, $endpos)}}
    | BOOL {Bool {loc = make_location ($startpos, $endpos)}}
    | STRING {Str{loc = make_location ($startpos, $endpos)}}
    | BYTE {Byte{loc = make_location ($startpos, $endpos)}}
    | LBRACE tp = typ RBRACE {Array{typ = tp; loc = make_location ($startpos, $endpos)}}
    | rname = IDENT {Record{recordname = RecordName{name = rname; loc = make_location ($startpos, $endpos) }}}

rettyp:
    | VOID {Void {loc = make_location ($startpos, $endpos)}}
    | t = typ {RetTyp t}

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


lval:
    | i = IDENT {Var (Ident {name = i; loc = make_location ($startpos, $endpos)})}
    | arrexp = restexpr LBRACE idxexp = restexpr RBRACE {Idx{arr = arrexp; index = idxexp; loc = make_location ($startpos, $endpos)}}
    | rcrd = restexpr DOT fname = IDENT {Fld {rcrd = rcrd; field = FieldName{name = fname; loc = make_location ($startpos, $endpos)}; loc = make_location ($startpos, $endpos)}}

args: 
    | exp = restexpr { [exp] }
    | exp = restexpr COMMA ls = args { [exp] @ ls }
    |       { [] }

fcall:
    | name = IDENT LPAREN args = args RPAREN {Call {fname = Ident {name = name; loc = make_location ($startpos, $endpos)}; args = args; loc = make_location ($startpos, $endpos)}}
assignment:
    | lvl = lval ASSIGN rhs = restexpr { Assignment {lvl = lvl; rhs = rhs; loc = make_location ($startpos, $endpos)}}

fieldass:
    | fname = IDENT ASSIGN exp = restexpr SEMICOLON {(FieldName{name = fname; loc = make_location ($startpos, $endpos)}, exp)}

restexpr: 
    | i = INT_LIT { Integer {int = i; loc = make_location ($startpos, $endpos)}}
    | b = bool { Boolean {bool = b; loc = make_location ($startpos, $endpos)}}
    | s = STRING_LIT {String{string = s; loc = make_location ($startpos, $endpos)}}
    | LPAREN exp = expr RPAREN { exp }
    | left = restexpr op = op right = restexpr {BinOp {left = left; op = op; right = right; loc = make_location ($startpos, $endpos)}}
    | unop = unop exp = restexpr %prec NEG {UnOp {op = unop; operand = exp; loc = make_location ($startpos, $endpos)}}
    | LENGTHOF LPAREN exp = restexpr RPAREN {LengthOf {expr = exp; loc = make_location ($startpos, $endpos)}}
    | lval = lval {Lval lval}
    | a = assignment { a }
    | NEW rname = IDENT LBRACKET fields = fieldass* RBRACKET {Rcrd {rcrdtp = RecordName{name = rname; loc = make_location ($startpos, $endpos)}; fields = fields; loc = make_location ($startpos, $endpos)}}
    | NEW tp = typ LBRACE exp = restexpr RBRACE {Arr {tp = tp; len = exp; loc = make_location ($startpos, $endpos)}}
    | NIL {Nil {loc = make_location ($startpos, $endpos)}}
    | fc = fcall { fc }

expr:
    | exp = restexpr {exp}
    | exp1 = expr COMMA exp2 = expr {CommaExpr {left = exp1; right = exp2; loc = make_location ($startpos, $endpos)}}

exprstmt:
    | exp = fcall { Some exp }
    | exp = assignment { Some exp }
    | { None }

conditionalexpr:
    | LPAREN exp = expr RPAREN {exp}

conditionalbody:
    | body = stmt {body}

singledecl:
    | id = IDENT ASSIGN exp = restexpr { Declaration {name = Ident {name = id; loc = make_location ($startpos, $endpos)}; tp = None; body = exp; loc = make_location ($startpos, $endpos)} }
    | id = IDENT COLON typ = typ ASSIGN exp = restexpr { Declaration {name = Ident {name = id; loc = make_location ($startpos, $endpos)}; tp = Some typ; body = exp; loc = make_location ($startpos, $endpos)} }
declblock:
    | sdecl = singledecl { [sdecl] }
    | sdecl = singledecl COMMA ls = declblock { [sdecl] @ ls } 

compoundstmt:
    | stmt = compoundstmtlist { stmt }
    |               { [] }
compoundstmtlist:
    | stmt = stmt { [stmt] }
    | stmt = stmt ls = compoundstmtlist { [stmt] @ ls}
%inline ifstmt:
    | IF cexp = conditionalexpr tcb = conditionalbody ELSE elseoption = conditionalbody { IfThenElseStm {cond = cexp; thbr = tcb; elbro = Some elseoption; loc = make_location ($startpos, $endpos)}}
    | IF cexp = conditionalexpr tcb = conditionalbody { IfThenElseStm {cond = cexp; thbr = tcb; elbro = None; loc = make_location ($startpos, $endpos)}}
forinit:
    | exp = restexpr { Some (FIExpr exp)}
    | VAR db = declblock {Some (FIDecl (DeclBlock {declarations = db; loc = make_location ($startpos, $endpos)}))}
    |           { None }
forcondorupdate:
    | exp = expr {Some exp}
    |            { None }

forstmt:
    | FOR LPAREN forinit = forinit SEMICOLON forcond = forcondorupdate SEMICOLON forupdate = forcondorupdate RPAREN bod = conditionalbody 
        { ForStm {init = forinit; cond = forcond; update = forupdate; body = bod; loc = make_location ($startpos, $endpos)}}

returnstmt:
    | RETURN exp = expr SEMICOLON { ReturnStm {ret = Some exp; loc = make_location ($startpos, $endpos)} }
    | RETURN SEMICOLON { ReturnStm {ret = None; loc = make_location ($startpos, $endpos)} }

stmt:
    | VAR decls = declblock SEMICOLON { VarDeclStm (DeclBlock {declarations = decls; loc = make_location ($startpos, $endpos)}) }
    | exp = exprstmt SEMICOLON { ExprStm {expr = exp; loc = make_location ($startpos, $endpos)}}
    | ifstmt = ifstmt { ifstmt }
    | WHILE cexp = conditionalexpr bstmt = conditionalbody {WhileStm {cond = cexp; body = bstmt; loc = make_location ($startpos, $endpos)} }
    | fstmt = forstmt { fstmt }
    | BREAK SEMICOLON { BreakStm {loc = make_location ($startpos, $endpos)} }
    | CONTINUE SEMICOLON { ContinueStm {loc = make_location ($startpos, $endpos)} }
    | rstmt = returnstmt {rstmt}
    | LBRACKET cmpstmt = compoundstmt RBRACKET { CompoundStm {stms = cmpstmt; loc = make_location ($startpos, $endpos)} }

singleparam:
    |  argname = IDENT COLON ty = typ {(Ident{name = argname; loc = make_location ($startpos, $endpos)}, ty)}

params:
    | sparam = singleparam { [sparam] }
    | sparam = singleparam COMMA ls = params { [sparam] @ ls }

fundecl:
    | rt = rettyp fname = IDENT LPAREN p = params RPAREN LBRACKET body = stmt* RBRACKET {FunDecl {ret = rt; funname = Ident {name = fname; loc = make_location ($startpos, $endpos)}; params = p; body = body; loc = make_location ($startpos, $endpos)}}
    | rt = rettyp fname = IDENT LPAREN RPAREN LBRACKET body = stmt* RBRACKET {FunDecl {ret = rt; funname = Ident {name = fname; loc = make_location ($startpos, $endpos)}; params = []; body = body; loc = make_location ($startpos, $endpos)}}

recordfields:
    | fname = IDENT COLON tp = typ SEMICOLON {FieldName{name = fname; loc = make_location ($startpos, $endpos)}, tp}

recdecl:
    | RECORD rname = IDENT LBRACKET rfields = recordfields* RBRACKET {RecDecl{recname = RecordName{name = rname; loc = make_location ($startpos, $endpos)}; fields = rfields; loc = make_location ($startpos, $endpos)}}

prog_frag:
    | fd = fundecl {fd}
    | rd = recdecl {rd}

prog:
    | progfrag = prog_frag* EOF {Some progfrag};
