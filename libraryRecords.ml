module TAst = TypedAst
module Sym = Symbol

let make_record_name nam = TAst.RecordName{name = Sym.symbol nam}

let library_records =
  [
    (Sym.symbol "dolphin_record_stream", TAst.RecDecl{recname = make_record_name "dolphin_record_stream"; fields = []})
  ]