module TAst = TypedAst
module Sym = Symbol

let make_record_name nam = TAst.RecordName{name = Sym.symbol nam}

let library_records =
  [
    (Sym.symbol "stream", TAst.RecDecl{recname = make_record_name "dolphin_record_stream"; fields = []});
    (Sym.symbol "socket", TAst.RecDecl{recname = make_record_name "dolphin_record_socket"; fields = []});
    (Sym.symbol "socket_address", TAst.RecDecl{recname = make_record_name "dolphin_record_socket_address"; fields = []});
    (Sym.symbol "ip_version", TAst.RecDecl{recname = make_record_name "dolphin_record_ip_version"; fields = []});
    (Sym.symbol "accepted_connection", TAst.RecDecl{recname = make_record_name "dolphin_record_accepted_connection"; fields = []});
    (Sym.symbol "udp_recvfrom_result", TAst.RecDecl{recname = make_record_name "dolphin_record_udp_recvfrom_result"; fields = []});
    (Sym.symbol "connection_type", TAst.RecDecl{recname = make_record_name "dolphin_record_connection_type"; fields = []});
  ]