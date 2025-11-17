module TAst = TypedAst
module Sym = Symbol

let make_ident name = TAst.Ident {sym = Sym.symbol name}

let library_functions =
  [
    (Symbol.symbol "read_integer", TAst.FunTyp {ret = TAst.RetTyp (TAst.Int); params = []});
    (Symbol.symbol "print_integer", TAst.FunTyp {ret = TAst.Void; params = [Param {paramname = make_ident "value"; typ = TAst.Int}]});
    (Symbol.symbol "bytes_array_to_string", TAst.FunTyp {ret = TAst.RetTyp (TAst.Str); params = [Param {paramname = make_ident "a"; typ = TAst.Array {typ = TAst.Byte}}]});
    (Symbol.symbol "string_to_bytes_array", TAst.FunTyp {ret = TAst.RetTyp (TAst.Array {typ = TAst.Byte}); params = [Param {paramname = make_ident "str"; typ = TAst.Str}]});
    (Symbol.symbol "byte_to_int_unsigned", TAst.FunTyp {ret = TAst.RetTyp (TAst.Int); params = [Param {paramname = make_ident "c"; typ = TAst.Byte}]});
    (Symbol.symbol "byte_to_int_signed", TAst.FunTyp {ret = TAst.RetTyp (TAst.Int); params = [Param {paramname = make_ident "c"; typ = TAst.Byte}]});
    (Symbol.symbol "int_to_byte_unsigned", TAst.FunTyp {ret = TAst.RetTyp (TAst.Byte); params = [Param {paramname = make_ident "i"; typ = TAst.Int}]});
    (Symbol.symbol "int_to_byte_signed", TAst.FunTyp {ret = TAst.RetTyp (TAst.Byte); params = [Param {paramname = make_ident "i"; typ = TAst.Int}]});
    (Symbol.symbol "ascii_ord", TAst.FunTyp {ret = TAst.RetTyp (TAst.Int); params = [Param {paramname = make_ident "s"; typ = TAst.Str }]});
    (Symbol.symbol "ascii_chr", TAst.FunTyp {ret = TAst.RetTyp (TAst.Str); params = [Param {paramname = make_ident "c"; typ = TAst.Int}]});
    (Symbol.symbol "string_concat", TAst.FunTyp {ret = TAst.RetTyp (TAst.Str); params = [Param {paramname = make_ident "s1"; typ = TAst.Str}; Param {paramname = make_ident "s2"; typ = TAst.Str}]});
    (Symbol.symbol "substring", TAst.FunTyp {ret = TAst.RetTyp (TAst.Str); params = [Param {paramname = make_ident "s"; typ = TAst.Str}; Param {paramname = make_ident "start"; typ = TAst.Int}; Param {paramname = make_ident "len"; typ = TAst.Int}]});
    (Symbol.symbol "int_to_string", TAst.FunTyp {ret = TAst.RetTyp (TAst.Str); params = [Param {paramname = make_ident "i"; typ = TAst.Int}]});
    (Symbol.symbol "string_to_int", TAst.FunTyp {ret = TAst.RetTyp (TAst.Int); params = [Param {paramname = make_ident "s"; typ = TAst.Str}]});
    (Symbol.symbol "input_byte", TAst.FunTyp {ret = TAst.RetTyp (TAst.Int); params = [Param {paramname = make_ident "stream"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "output_byte", TAst.FunTyp {ret = TAst.RetTyp (TAst.Byte); params = [Param {paramname = make_ident "c"; typ = TAst.Byte}; Param {paramname = make_ident "stream"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "input_bytes_array", TAst.FunTyp {ret = TAst.RetTyp (TAst.Array {typ = TAst.Byte}); params = [Param {paramname = make_ident "len"; typ = TAst.Int}; Param {paramname = make_ident "f"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "output_bytes_array", TAst.FunTyp {ret = (TAst.Void); params = [Param {paramname = make_ident "a"; typ = TAst.Array {typ = TAst.Byte}}; Param {paramname = make_ident "f"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "output_string", TAst.FunTyp {ret = (TAst.Void); params = [Param {paramname = make_ident "a"; typ = TAst.Array {typ = TAst.Byte}}; Param {paramname = make_ident "f"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "seek_in_file", TAst.FunTyp {ret = TAst.RetTyp (TAst.Byte); params = [Param {paramname = make_ident "relpos"; typ = TAst.Int};Param {paramname = make_ident "relative"; typ = TAst.Byte}; Param {paramname = make_ident "f"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "pos_in_file", TAst.FunTyp {ret = TAst.RetTyp (TAst.Int); params = [Param {paramname = make_ident "f"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "close_file", TAst.FunTyp {ret = TAst.RetTyp (TAst.Byte); params = [Param {paramname = make_ident "f"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "flush_file", TAst.FunTyp {ret = TAst.RetTyp (TAst.Byte); params = [Param {paramname = make_ident "f"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "error_in_file", TAst.FunTyp {ret = TAst.RetTyp (TAst.Byte); params = [Param {paramname = make_ident "f"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "end_of_file", TAst.FunTyp {ret = TAst.RetTyp (TAst.Byte); params = [Param {paramname = make_ident "f"; typ = TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}}]});
    (Symbol.symbol "get_eof", TAst.FunTyp {ret = TAst.RetTyp (TAst.Int); params = []});
    (Symbol.symbol "open_file", TAst.FunTyp {ret = TAst.RetTyp (TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}); params = [Param {paramname = make_ident "path"; typ = TAst.Str};Param {paramname = make_ident "mode"; typ = TAst.Str}]});
    (Symbol.symbol "get_stdin", TAst.FunTyp {ret = TAst.RetTyp (TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}); params = []});
    (Symbol.symbol "get_stderr", TAst.FunTyp {ret = TAst.RetTyp (TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}); params = []});
    (Symbol.symbol "get_stdout", TAst.FunTyp {ret = TAst.RetTyp (TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}); params = []});
    (Symbol.symbol "get_cmd_args", TAst.FunTyp {ret = TAst.RetTyp (TAst.Record {recordname = RecordName {name = (Symbol.symbol "stream")}}); params = []});
    (Symbol.symbol "exit", TAst.FunTyp {ret = TAst.Void; params = [Param {paramname = make_ident "__status"; typ = TAst.Int}]});

  ]