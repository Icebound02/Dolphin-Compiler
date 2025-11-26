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
 %x241 = alloca i64
 %x239 = alloca ptr
 %x172 = alloca i64
 %x158 = alloca ptr
 %x157 = alloca ptr
 %x104 = alloca ptr
 %x86 = alloca i1
 %x81 = alloca i64
 %x54 = alloca i64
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
 store i64 0, ptr %x54
 %x55 = getelementptr i64, ptr null, i32 1
 %x56 = ptrtoint ptr %x55 to i32
 %x57 = call ptr @allocate_array (i32 %x56, i64 2, ptr %x54)
 %x58 = getelementptr %array_type, ptr %x57, i32 0, i32 0
 %x59 = load i64, ptr %x58
 %x60 = icmp slt i64 1, 0
 br i1 %x60, label %x61, label %x62
x61:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x62:
 %x63 = icmp sgt i64 1, %x59
 br i1 %x63, label %x64, label %x65
x64:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x65:
 %x66 = getelementptr %array_type, ptr %x57, i32 0, i32 1, i64 1
 store i64 5, ptr %x66
 %x67 = load ptr, ptr %x2
 %x68 = getelementptr %array_type, ptr %x67, i32 0, i32 0
 %x69 = load i64, ptr %x68
 %x70 = icmp slt i64 4, 0
 br i1 %x70, label %x71, label %x72
x71:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x72:
 %x73 = icmp sgt i64 4, %x69
 br i1 %x73, label %x74, label %x75
x74:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x75:
 %x76 = getelementptr %array_type, ptr %x67, i32 0, i32 1, i64 4
 store i64 1, ptr %x76
 store i64 0, ptr %x81
 br label %x78
x77:
 %x84 = load i64, ptr %x81
 %x85 = add i64 %x84, 1
 store i64 %x85, ptr %x81
 br label %x78
x78:
 %x82 = load i64, ptr %x81
 %x83 = icmp sgt i64 %x82, 20
 br i1 %x83, label %x79, label %x80
x79:
 store i1 0, ptr %x86
 %x89 = load i64, ptr %x81
 %x90 = srem i64 %x89, 2
 %x91 = icmp eq i64 %x90, 0
 br i1 %x91, label %x87, label %x88
x87:
 store i1 1, ptr %x86
 br label %x88
x88:
 %x92 = load ptr, ptr %x9
 %x93 = load i64, ptr %x81
 %x94 = getelementptr %array_type, ptr %x92, i32 0, i32 0
 %x95 = load i64, ptr %x94
 %x96 = icmp slt i64 %x93, 0
 br i1 %x96, label %x97, label %x98
x97:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x98:
 %x99 = icmp sgt i64 %x93, %x95
 br i1 %x99, label %x100, label %x101
x100:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x101:
 %x102 = getelementptr %array_type, ptr %x92, i32 0, i32 1, i64 %x93
 %x103 = load i1, ptr %x86
 store i1 %x103, ptr %x102
 br label %x77
x80:
 %x105 = getelementptr %dolphin_record_Pair, ptr null, i32 1
 %x106 = ptrtoint ptr %x105 to i32
 %x107 = call ptr @allocate_record (i32 %x106)
 %x108 = getelementptr %dolphin_record_Pair, ptr %x107, i32 0, i32 0
 store i64 2, ptr %x108
 %x109 = getelementptr %dolphin_record_Pair, ptr %x107, i32 0, i32 1
 store i64 3, ptr %x109
 store ptr %x107, ptr %x104
 %x110 = load ptr, ptr %x44
 %x111 = getelementptr %array_type, ptr %x110, i32 0, i32 0
 %x112 = load i64, ptr %x111
 %x113 = icmp slt i64 0, 0
 br i1 %x113, label %x114, label %x115
x114:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x115:
 %x116 = icmp sgt i64 0, %x112
 br i1 %x116, label %x117, label %x118
x117:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x118:
 %x119 = getelementptr %array_type, ptr %x110, i32 0, i32 1, i64 0
 %x120 = load ptr, ptr %x104
 store ptr %x120, ptr %x119
 %x133 = load ptr, ptr %x2
 %x134 = getelementptr %array_type, ptr %x133, i32 0, i32 0
 %x135 = load i64, ptr %x134
 %x136 = icmp slt i64 4, 0
 br i1 %x136, label %x137, label %x138
x137:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x138:
 %x139 = icmp sgt i64 4, %x135
 br i1 %x139, label %x140, label %x141
x140:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x141:
 %x142 = getelementptr %array_type, ptr %x133, i32 0, i32 1, i64 4
 %x143 = load i64, ptr %x142
 %x144 = load ptr, ptr %x2
 %x145 = getelementptr %array_type, ptr %x144, i32 0, i32 0
 %x146 = load i64, ptr %x145
 %x147 = icmp slt i64 2, 0
 br i1 %x147, label %x148, label %x149
x148:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x149:
 %x150 = icmp sgt i64 2, %x146
 br i1 %x150, label %x151, label %x152
x151:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x152:
 %x153 = getelementptr %array_type, ptr %x144, i32 0, i32 1, i64 2
 %x154 = load i64, ptr %x153
 %x155 = add i64 1, %x154
 %x156 = icmp eq i64 %x143, %x155
 br i1 %x156, label %x131, label %x132
x131:
 %x121 = load ptr, ptr %x2
 %x122 = getelementptr %array_type, ptr %x121, i32 0, i32 0
 %x123 = load i64, ptr %x122
 %x124 = icmp slt i64 0, 0
 br i1 %x124, label %x125, label %x126
x125:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x126:
 %x127 = icmp sgt i64 0, %x123
 br i1 %x127, label %x128, label %x129
x128:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x129:
 %x130 = getelementptr %array_type, ptr %x121, i32 0, i32 1, i64 0
 store i64 1, ptr %x130
 br label %x132
x132:
 store ptr null, ptr %x158
 %x159 = getelementptr ptr, ptr null, i32 1
 %x160 = ptrtoint ptr %x159 to i32
 %x161 = call ptr @allocate_array (i32 %x160, i64 1, ptr %x158)
 store ptr %x161, ptr %x157
 %x162 = load ptr, ptr %x157
 %x163 = getelementptr %array_type, ptr %x162, i32 0, i32 0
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
 %x171 = getelementptr %array_type, ptr %x162, i32 0, i32 1, i64 0
 %x175 = add i64 1, 1
 store i64 0, ptr %x172
 %x173 = getelementptr i64, ptr null, i32 1
 %x174 = ptrtoint ptr %x173 to i32
 %x176 = call ptr @allocate_array (i32 %x174, i64 %x175, ptr %x172)
 store ptr %x176, ptr %x171
 %x177 = load ptr, ptr %x157
 %x178 = getelementptr %array_type, ptr %x177, i32 0, i32 0
 %x179 = load i64, ptr %x178
 %x180 = icmp slt i64 0, 0
 br i1 %x180, label %x181, label %x182
x181:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x182:
 %x183 = icmp sgt i64 0, %x179
 br i1 %x183, label %x184, label %x185
x184:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x185:
 %x186 = getelementptr %array_type, ptr %x177, i32 0, i32 1, i64 0
 %x187 = load ptr, ptr %x186
 %x188 = getelementptr %array_type, ptr %x187, i32 0, i32 0
 %x189 = load i64, ptr %x188
 %x190 = icmp slt i64 1, 0
 br i1 %x190, label %x191, label %x192
x191:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x192:
 %x193 = icmp sgt i64 1, %x189
 br i1 %x193, label %x194, label %x195
x194:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x195:
 %x196 = getelementptr %array_type, ptr %x187, i32 0, i32 1, i64 1
 store i64 4, ptr %x196
 %x197 = load ptr, ptr %x157
 %x198 = getelementptr %array_type, ptr %x197, i32 0, i32 0
 %x199 = load i64, ptr %x198
 %x200 = icmp slt i64 0, 0
 br i1 %x200, label %x201, label %x202
x201:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x202:
 %x203 = icmp sgt i64 0, %x199
 br i1 %x203, label %x204, label %x205
x204:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x205:
 %x206 = getelementptr %array_type, ptr %x197, i32 0, i32 1, i64 0
 %x207 = load ptr, ptr %x206
 %x208 = getelementptr %array_type, ptr %x207, i32 0, i32 0
 %x209 = load i64, ptr %x208
 %x210 = icmp slt i64 0, 0
 br i1 %x210, label %x211, label %x212
x211:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x212:
 %x213 = icmp sgt i64 0, %x209
 br i1 %x213, label %x214, label %x215
x214:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x215:
 %x216 = getelementptr %array_type, ptr %x207, i32 0, i32 1, i64 0
 %x217 = load ptr, ptr %x157
 %x218 = getelementptr %array_type, ptr %x217, i32 0, i32 0
 %x219 = load i64, ptr %x218
 %x220 = icmp slt i64 0, 0
 br i1 %x220, label %x221, label %x222
x221:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x222:
 %x223 = icmp sgt i64 0, %x219
 br i1 %x223, label %x224, label %x225
x224:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x225:
 %x226 = getelementptr %array_type, ptr %x217, i32 0, i32 1, i64 0
 %x227 = load ptr, ptr %x226
 %x228 = getelementptr %array_type, ptr %x227, i32 0, i32 0
 %x229 = load i64, ptr %x228
 %x230 = icmp slt i64 1, 0
 br i1 %x230, label %x231, label %x232
x231:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x232:
 %x233 = icmp sgt i64 1, %x229
 br i1 %x233, label %x234, label %x235
x234:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x235:
 %x236 = getelementptr %array_type, ptr %x227, i32 0, i32 1, i64 1
 %x237 = load i64, ptr %x236
 %x238 = sub i64 %x237, 1
 store i64 %x238, ptr %x216
 %x240 = load ptr, ptr %x2
 store ptr %x240, ptr %x239
 %x242 = load ptr, ptr %x239
 %x243 = getelementptr %array_type, ptr %x242, i32 0, i32 0
 %x244 = load i64, ptr %x243
 %x245 = icmp slt i64 4, 0
 br i1 %x245, label %x246, label %x247
x246:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x247:
 %x248 = icmp sgt i64 4, %x244
 br i1 %x248, label %x249, label %x250
x249:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x250:
 %x251 = getelementptr %array_type, ptr %x242, i32 0, i32 1, i64 4
 %x252 = load i64, ptr %x251
 store i64 %x252, ptr %x241
 %x253 = load i64, ptr %x241
 call void @print_integer (i64 %x253)
 %x258 = load ptr, ptr %x239
 %x259 = load ptr, ptr %x2
 %x260 = icmp eq ptr %x258, %x259
 br i1 %x260, label %x256, label %x257
x256:
 %x254 = load i64, ptr %x241
 %x255 = add i64 %x254, 1
 store i64 %x255, ptr %x241
 br label %x257
x257:
 %x261 = load i64, ptr %x241
 call void @print_integer (i64 %x261)
 %x262 = load ptr, ptr %x2
 %x263 = getelementptr %array_type, ptr %x262, i32 0, i32 0
 %x264 = load i64, ptr %x263
 %x265 = icmp slt i64 0, 0
 br i1 %x265, label %x266, label %x267
x266:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x267:
 %x268 = icmp sgt i64 0, %x264
 br i1 %x268, label %x269, label %x270
x269:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x270:
 %x271 = getelementptr %array_type, ptr %x262, i32 0, i32 1, i64 0
 %x272 = load i64, ptr %x271
 %x273 = load i64, ptr %x241
 %x274 = add i64 %x272, %x273
 store i64 %x274, ptr %x241
 %x275 = load i64, ptr %x241
 call void @print_integer (i64 %x275)
 %x276 = load i64, ptr %x241
 %x277 = load ptr, ptr %x44
 %x278 = getelementptr %array_type, ptr %x277, i32 0, i32 0
 %x279 = load i64, ptr %x278
 %x280 = icmp slt i64 0, 0
 br i1 %x280, label %x281, label %x282
x281:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x282:
 %x283 = icmp sgt i64 0, %x279
 br i1 %x283, label %x284, label %x285
x284:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x285:
 %x286 = getelementptr %array_type, ptr %x277, i32 0, i32 1, i64 0
 %x287 = load ptr, ptr %x286
 %x288 = getelementptr %dolphin_record_Pair, ptr %x287, i32 0, i32 0
 %x289 = load i64, ptr %x288
 %x290 = add i64 %x276, %x289
 store i64 %x290, ptr %x241
 %x291 = load i64, ptr %x241
 call void @print_integer (i64 %x291)
 %x293 = load i64, ptr %x241
 ret i64 %x293
x292:
 unreachable
}
