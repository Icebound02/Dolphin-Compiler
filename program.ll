%array_type = type { i64, [0 x i8] }
%dolphin_record_Pair = type { i64, i64 }

@string_literal_x0 = global { i64, [0 x i8] } {i64 0, [0 x i8] c""}

declare ptr @bytes_array_to_string(ptr)
declare ptr @string_to_bytes_array(ptr)
declare i64 @byte_to_int_unsigned(i8)
declare i64 @byte_to_int_signed(i8)
declare i8 @int_to_byte_unsigned(i64)
declare i8 @int_to_byte_signed(i64)
declare i64 @ascii_ord(ptr)
declare ptr @ascii_chr(i64)
declare ptr @string_concat(ptr, ptr)
declare ptr @substring(ptr, i64, i64)
declare ptr @int_to_string(i64)
declare i64 @string_to_int(ptr)
declare i64 @input_byte(ptr)
declare i1 @output_byte(i8, ptr)
declare ptr @input_bytes_array(i64, ptr)
declare void @output_bytes_array(ptr, ptr)
declare void @output_string(ptr, ptr)
declare i1 @seek_in_file(i64, i1, ptr)
declare i64 @pos_in_file(ptr)
declare i1 @close_file(ptr)
declare i1 @flush_file(ptr)
declare i1 @error_in_file(ptr)
declare i1 @end_of_file(ptr)
declare i64 @get_eof()
declare ptr @open_file(ptr, ptr)
declare ptr @get_stdin()
declare ptr @get_stderr()
declare ptr @get_stdout()
declare ptr @get_cmd_args()
declare void @exit(i64)
declare void @print_integer(i64)
declare i64 @read_integer()
declare i64 @compare_strings(ptr, ptr)
declare ptr @allocate_record(i32)
declare ptr @raw_allocate_on_heap(i32)
declare ptr @allocate_array(i32, i64, ptr)
declare void @report_error_array_index_out_of_bounds()
declare void @report_error_nil_access()
declare void @report_error_division_by_zero()

define i64 @dolphin_main () {
 %x222 = alloca i64
 %x220 = alloca ptr
 %x157 = alloca i64
 %x143 = alloca ptr
 %x142 = alloca ptr
 %x91 = alloca ptr
 %x73 = alloca i1
 %x68 = alloca i64
 %x50 = alloca i8
 %x49 = alloca ptr
 %x45 = alloca ptr
 %x44 = alloca ptr
 %x40 = alloca ptr
 %x39 = alloca ptr
 %x35 = alloca i1
 %x34 = alloca ptr
 %x30 = alloca i64
 %x29 = alloca ptr
 %x25 = alloca i8
 %x24 = alloca ptr
 %x20 = alloca ptr
 %x19 = alloca ptr
 %x15 = alloca ptr
 %x14 = alloca ptr
 %x10 = alloca i1
 %x9 = alloca ptr
 %x3 = alloca i64
 %x2 = alloca ptr
 %x1 = alloca i64
 store i64 2, ptr %x1
 %x6 = load i64, ptr %x1
 %x7 = add i64 %x6, 3
 store i64 0, ptr %x3
 %x4 = getelementptr i64, ptr null, i32 1
 %x5 = ptrtoint ptr %x4 to i32
 %x8 = call ptr @allocate_array (i32 %x5, i64 %x7, ptr %x3)
 store ptr %x8, ptr %x2
 store i1 0, ptr %x10
 %x11 = getelementptr i1, ptr null, i32 1
 %x12 = ptrtoint ptr %x11 to i32
 %x13 = call ptr @allocate_array (i32 %x12, i64 20, ptr %x10)
 store ptr %x13, ptr %x9
 store ptr @string_literal_x0, ptr %x15
 %x16 = getelementptr ptr, ptr null, i32 1
 %x17 = ptrtoint ptr %x16 to i32
 %x18 = call ptr @allocate_array (i32 %x17, i64 5, ptr %x15)
 store ptr %x18, ptr %x14
 store ptr null, ptr %x20
 %x21 = getelementptr ptr, ptr null, i32 1
 %x22 = ptrtoint ptr %x21 to i32
 %x23 = call ptr @allocate_array (i32 %x22, i64 2, ptr %x20)
 store ptr %x23, ptr %x19
 store i8 0, ptr %x25
 %x26 = getelementptr i8, ptr null, i32 1
 %x27 = ptrtoint ptr %x26 to i32
 %x28 = call ptr @allocate_array (i32 %x27, i64 25, ptr %x25)
 store ptr %x28, ptr %x24
 store i64 0, ptr %x30
 %x31 = getelementptr i64, ptr null, i32 1
 %x32 = ptrtoint ptr %x31 to i32
 %x33 = call ptr @allocate_array (i32 %x32, i64 5, ptr %x30)
 store ptr %x33, ptr %x29
 store i1 0, ptr %x35
 %x36 = getelementptr i1, ptr null, i32 1
 %x37 = ptrtoint ptr %x36 to i32
 %x38 = call ptr @allocate_array (i32 %x37, i64 2, ptr %x35)
 store ptr %x38, ptr %x34
 store ptr @string_literal_x0, ptr %x40
 %x41 = getelementptr ptr, ptr null, i32 1
 %x42 = ptrtoint ptr %x41 to i32
 %x43 = call ptr @allocate_array (i32 %x42, i64 5, ptr %x40)
 store ptr %x43, ptr %x39
 store ptr null, ptr %x45
 %x46 = getelementptr ptr, ptr null, i32 1
 %x47 = ptrtoint ptr %x46 to i32
 %x48 = call ptr @allocate_array (i32 %x47, i64 2, ptr %x45)
 store ptr %x48, ptr %x44
 store i8 0, ptr %x50
 %x51 = getelementptr i8, ptr null, i32 1
 %x52 = ptrtoint ptr %x51 to i32
 %x53 = call ptr @allocate_array (i32 %x52, i64 25, ptr %x50)
 store ptr %x53, ptr %x49
 %x54 = load ptr, ptr %x2
 %x55 = getelementptr %array_type, ptr %x54, i32 0
 %x56 = load i64, ptr %x55
 %x57 = icmp slt i64 4, 0
 br i1 %x57, label %x58, label %x59
x58:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x59:
 %x60 = icmp sgt i64 4, %x56
 br i1 %x60, label %x61, label %x62
x61:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x62:
 %x63 = getelementptr %array_type, ptr %x54, i64 4
 store i64 1, ptr %x63
 store i64 0, ptr %x68
 br label %x65
x64:
 %x71 = load i64, ptr %x68
 %x72 = add i64 %x71, 1
 store i64 %x72, ptr %x68
 br label %x65
x65:
 %x69 = load i64, ptr %x68
 %x70 = icmp sgt i64 %x69, 20
 br i1 %x70, label %x66, label %x67
x66:
 store i1 0, ptr %x73
 %x76 = load i64, ptr %x68
 %x77 = srem i64 %x76, 2
 %x78 = icmp eq i64 %x77, 0
 br i1 %x78, label %x74, label %x75
x74:
 store i1 1, ptr %x73
 br label %x75
x75:
 %x79 = load ptr, ptr %x9
 %x80 = load i64, ptr %x68
 %x81 = getelementptr %array_type, ptr %x79, i32 0
 %x82 = load i64, ptr %x81
 %x83 = icmp slt i64 %x80, 0
 br i1 %x83, label %x84, label %x85
x84:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x85:
 %x86 = icmp sgt i64 %x80, %x82
 br i1 %x86, label %x87, label %x88
x87:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x88:
 %x89 = getelementptr %array_type, ptr %x79, i64 %x80
 %x90 = load i1, ptr %x73
 store i1 %x90, ptr %x89
 br label %x64
x67:
 %x92 = getelementptr %dolphin_record_Pair, ptr null, i32 1
 %x93 = ptrtoint ptr %x92 to i32
 %x94 = call ptr @allocate_record (i32 %x93)
 %x95 = getelementptr %dolphin_record_Pair, ptr %x94, i32 0, i32 0
 store i64 2, ptr %x95
 %x96 = getelementptr %dolphin_record_Pair, ptr %x94, i32 0, i32 1
 store i64 3, ptr %x96
 store ptr %x94, ptr %x91
 %x97 = load ptr, ptr %x44
 %x98 = getelementptr %array_type, ptr %x97, i32 0
 %x99 = load i64, ptr %x98
 %x100 = icmp slt i64 0, 0
 br i1 %x100, label %x101, label %x102
x101:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x102:
 %x103 = icmp sgt i64 0, %x99
 br i1 %x103, label %x104, label %x105
x104:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x105:
 %x106 = getelementptr %array_type, ptr %x97, i64 0
 %x107 = load ptr, ptr %x91
 store ptr %x107, ptr %x106
 %x120 = load ptr, ptr %x2
 %x121 = getelementptr %array_type, ptr %x120, i32 0
 %x122 = load i64, ptr %x121
 %x123 = icmp slt i64 4, 0
 br i1 %x123, label %x124, label %x125
x124:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x125:
 %x126 = icmp sgt i64 4, %x122
 br i1 %x126, label %x127, label %x128
x127:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x128:
 %x129 = getelementptr %array_type, ptr %x120, i64 4
 %x130 = load ptr, ptr %x2
 %x131 = getelementptr %array_type, ptr %x130, i32 0
 %x132 = load i64, ptr %x131
 %x133 = icmp slt i64 2, 0
 br i1 %x133, label %x134, label %x135
x134:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x135:
 %x136 = icmp sgt i64 2, %x132
 br i1 %x136, label %x137, label %x138
x137:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x138:
 %x139 = getelementptr %array_type, ptr %x130, i64 2
 %x140 = add i64 1, %x139
 %x141 = icmp eq i64 %x129, %x140
 br i1 %x141, label %x118, label %x119
x118:
 %x108 = load ptr, ptr %x2
 %x109 = getelementptr %array_type, ptr %x108, i32 0
 %x110 = load i64, ptr %x109
 %x111 = icmp slt i64 0, 0
 br i1 %x111, label %x112, label %x113
x112:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x113:
 %x114 = icmp sgt i64 0, %x110
 br i1 %x114, label %x115, label %x116
x115:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x116:
 %x117 = getelementptr %array_type, ptr %x108, i64 0
 store i64 1, ptr %x117
 br label %x119
x119:
 store ptr null, ptr %x143
 %x144 = getelementptr ptr, ptr null, i32 1
 %x145 = ptrtoint ptr %x144 to i32
 %x146 = call ptr @allocate_array (i32 %x145, i64 1, ptr %x143)
 store ptr %x146, ptr %x142
 %x147 = load ptr, ptr %x142
 %x148 = getelementptr %array_type, ptr %x147, i32 0
 %x149 = load i64, ptr %x148
 %x150 = icmp slt i64 0, 0
 br i1 %x150, label %x151, label %x152
x151:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x152:
 %x153 = icmp sgt i64 0, %x149
 br i1 %x153, label %x154, label %x155
x154:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x155:
 %x156 = getelementptr %array_type, ptr %x147, i64 0
 %x160 = add i64 1, 1
 store i64 0, ptr %x157
 %x158 = getelementptr i64, ptr null, i32 1
 %x159 = ptrtoint ptr %x158 to i32
 %x161 = call ptr @allocate_array (i32 %x159, i64 %x160, ptr %x157)
 store ptr %x161, ptr %x156
 %x162 = load ptr, ptr %x142
 %x163 = getelementptr %array_type, ptr %x162, i32 0
 %x164 = load i64, ptr %x163
 %x165 = icmp slt i64 0, 0
 br i1 %x165, label %x166, label %x167
x166:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x167:
 %x168 = icmp sgt i64 0, %x164
 br i1 %x168, label %x169, label %x170
x169:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x170:
 %x171 = getelementptr %array_type, ptr %x162, i64 0
 %x172 = getelementptr %array_type, ptr %x171, i32 0
 %x173 = load i64, ptr %x172
 %x174 = icmp slt i64 1, 0
 br i1 %x174, label %x175, label %x176
x175:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x176:
 %x177 = icmp sgt i64 1, %x173
 br i1 %x177, label %x178, label %x179
x178:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x179:
 %x180 = getelementptr %array_type, ptr %x171, i64 1
 store i64 4, ptr %x180
 %x181 = load ptr, ptr %x142
 %x182 = getelementptr %array_type, ptr %x181, i32 0
 %x183 = load i64, ptr %x182
 %x184 = icmp slt i64 0, 0
 br i1 %x184, label %x185, label %x186
x185:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x186:
 %x187 = icmp sgt i64 0, %x183
 br i1 %x187, label %x188, label %x189
x188:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x189:
 %x190 = getelementptr %array_type, ptr %x181, i64 0
 %x191 = getelementptr %array_type, ptr %x190, i32 0
 %x192 = load i64, ptr %x191
 %x193 = icmp slt i64 0, 0
 br i1 %x193, label %x194, label %x195
x194:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x195:
 %x196 = icmp sgt i64 0, %x192
 br i1 %x196, label %x197, label %x198
x197:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x198:
 %x199 = getelementptr %array_type, ptr %x190, i64 0
 %x200 = load ptr, ptr %x142
 %x201 = getelementptr %array_type, ptr %x200, i32 0
 %x202 = load i64, ptr %x201
 %x203 = icmp slt i64 0, 0
 br i1 %x203, label %x204, label %x205
x204:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x205:
 %x206 = icmp sgt i64 0, %x202
 br i1 %x206, label %x207, label %x208
x207:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x208:
 %x209 = getelementptr %array_type, ptr %x200, i64 0
 %x210 = getelementptr %array_type, ptr %x209, i32 0
 %x211 = load i64, ptr %x210
 %x212 = icmp slt i64 1, 0
 br i1 %x212, label %x213, label %x214
x213:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x214:
 %x215 = icmp sgt i64 1, %x211
 br i1 %x215, label %x216, label %x217
x216:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x217:
 %x218 = getelementptr %array_type, ptr %x209, i64 1
 %x219 = sub i64 %x218, 1
 store i64 %x219, ptr %x199
 %x221 = load ptr, ptr %x2
 store ptr %x221, ptr %x220
 %x223 = load ptr, ptr %x220
 %x224 = getelementptr %array_type, ptr %x223, i32 0
 %x225 = load i64, ptr %x224
 %x226 = icmp slt i64 4, 0
 br i1 %x226, label %x227, label %x228
x227:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x228:
 %x229 = icmp sgt i64 4, %x225
 br i1 %x229, label %x230, label %x231
x230:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x231:
 %x232 = getelementptr %array_type, ptr %x223, i64 4
 store i64 %x232, ptr %x222
 %x237 = load ptr, ptr %x220
 %x238 = load ptr, ptr %x2
 %x239 = icmp eq ptr %x237, %x238
 br i1 %x239, label %x235, label %x236
x235:
 %x233 = load i64, ptr %x222
 %x234 = add i64 %x233, 1
 store i64 %x234, ptr %x222
 br label %x236
x236:
 %x240 = load ptr, ptr %x2
 %x241 = getelementptr %array_type, ptr %x240, i32 0
 %x242 = load i64, ptr %x241
 %x243 = icmp slt i64 0, 0
 br i1 %x243, label %x244, label %x245
x244:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x245:
 %x246 = icmp sgt i64 0, %x242
 br i1 %x246, label %x247, label %x248
x247:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x248:
 %x249 = getelementptr %array_type, ptr %x240, i64 0
 %x250 = load i64, ptr %x222
 %x251 = add i64 %x249, %x250
 store i64 %x251, ptr %x222
 %x252 = load i64, ptr %x222
 %x253 = load ptr, ptr %x44
 %x254 = getelementptr %array_type, ptr %x253, i32 0
 %x255 = load i64, ptr %x254
 %x256 = icmp slt i64 0, 0
 br i1 %x256, label %x257, label %x258
x257:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x258:
 %x259 = icmp sgt i64 0, %x255
 br i1 %x259, label %x260, label %x261
x260:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x261:
 %x262 = getelementptr %array_type, ptr %x253, i64 0
 %x263 = getelementptr %dolphin_record_Pair, ptr %x262, i32 0, i32 0
 %x264 = load i64, ptr %x263
 %x265 = add i64 %x252, %x264
 store i64 %x265, ptr %x222
 %x267 = load i64, ptr %x222
 ret i64 %x267
x266:
 unreachable
}
