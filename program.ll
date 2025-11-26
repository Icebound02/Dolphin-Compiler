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
 %x255 = alloca i64
 %x253 = alloca ptr
 %x180 = alloca ptr
 %x165 = alloca ptr
 %x164 = alloca ptr
 %x107 = alloca ptr
 %x88 = alloca i1
 %x83 = alloca i64
 %x54 = alloca ptr
 %x50 = alloca ptr
 %x49 = alloca ptr
 %x45 = alloca ptr
 %x44 = alloca ptr
 %x40 = alloca ptr
 %x39 = alloca ptr
 %x35 = alloca ptr
 %x34 = alloca ptr
 %x30 = alloca ptr
 %x29 = alloca ptr
 %x25 = alloca ptr
 %x24 = alloca ptr
 %x20 = alloca ptr
 %x19 = alloca ptr
 %x15 = alloca ptr
 %x14 = alloca ptr
 %x10 = alloca ptr
 %x9 = alloca ptr
 %x3 = alloca ptr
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
 %x63 = icmp sge i64 1, %x59
 br i1 %x63, label %x64, label %x65
x64:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x65:
 %x66 = getelementptr %array_type, ptr %x57, i32 0, i32 1, i64 1
 %x67 = getelementptr i64, ptr %x66, i64 1
 store i64 5, ptr %x67
 %x68 = load ptr, ptr %x2
 %x69 = getelementptr %array_type, ptr %x68, i32 0, i32 0
 %x70 = load i64, ptr %x69
 %x71 = icmp slt i64 4, 0
 br i1 %x71, label %x72, label %x73
x72:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x73:
 %x74 = icmp sge i64 4, %x70
 br i1 %x74, label %x75, label %x76
x75:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x76:
 %x77 = getelementptr %array_type, ptr %x68, i32 0, i32 1, i64 4
 %x78 = getelementptr i64, ptr %x77, i64 4
 store i64 1, ptr %x78
 store i64 0, ptr %x83
 br label %x80
x79:
 %x86 = load i64, ptr %x83
 %x87 = add i64 %x86, 1
 store i64 %x87, ptr %x83
 br label %x80
x80:
 %x84 = load i64, ptr %x83
 %x85 = icmp sgt i64 %x84, 20
 br i1 %x85, label %x81, label %x82
x81:
 store i1 0, ptr %x88
 %x91 = load i64, ptr %x83
 %x92 = srem i64 %x91, 2
 %x93 = icmp eq i64 %x92, 0
 br i1 %x93, label %x89, label %x90
x89:
 store i1 1, ptr %x88
 br label %x90
x90:
 %x94 = load ptr, ptr %x9
 %x95 = load i64, ptr %x83
 %x96 = getelementptr %array_type, ptr %x94, i32 0, i32 0
 %x97 = load i64, ptr %x96
 %x98 = icmp slt i64 %x95, 0
 br i1 %x98, label %x99, label %x100
x99:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x100:
 %x101 = icmp sge i64 %x95, %x97
 br i1 %x101, label %x102, label %x103
x102:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x103:
 %x104 = getelementptr %array_type, ptr %x94, i32 0, i32 1, i64 %x95
 %x105 = getelementptr i1, ptr %x104, i64 %x95
 %x106 = load i1, ptr %x88
 store i1 %x106, ptr %x105
 br label %x79
x82:
 %x108 = getelementptr %dolphin_record_Pair, ptr null, i32 1
 %x109 = ptrtoint ptr %x108 to i32
 %x110 = call ptr @allocate_record (i32 %x109)
 %x111 = getelementptr %dolphin_record_Pair, ptr %x110, i32 0, i32 0
 store i64 2, ptr %x111
 %x112 = getelementptr %dolphin_record_Pair, ptr %x110, i32 0, i32 1
 store i64 3, ptr %x112
 store ptr %x110, ptr %x107
 %x113 = load ptr, ptr %x44
 %x114 = getelementptr %array_type, ptr %x113, i32 0, i32 0
 %x115 = load i64, ptr %x114
 %x116 = icmp slt i64 0, 0
 br i1 %x116, label %x117, label %x118
x117:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x118:
 %x119 = icmp sge i64 0, %x115
 br i1 %x119, label %x120, label %x121
x120:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x121:
 %x122 = getelementptr %array_type, ptr %x113, i32 0, i32 1, i64 0
 %x123 = getelementptr ptr, ptr %x122, i64 0
 %x124 = load ptr, ptr %x107
 store ptr %x124, ptr %x123
 %x138 = load ptr, ptr %x2
 %x139 = getelementptr %array_type, ptr %x138, i32 0, i32 0
 %x140 = load i64, ptr %x139
 %x141 = icmp slt i64 4, 0
 br i1 %x141, label %x142, label %x143
x142:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x143:
 %x144 = icmp sge i64 4, %x140
 br i1 %x144, label %x145, label %x146
x145:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x146:
 %x147 = getelementptr %array_type, ptr %x138, i32 0, i32 1, i64 4
 %x148 = getelementptr i64, ptr %x147, i64 4
 %x149 = load i64, ptr %x148
 %x150 = load ptr, ptr %x2
 %x151 = getelementptr %array_type, ptr %x150, i32 0, i32 0
 %x152 = load i64, ptr %x151
 %x153 = icmp slt i64 2, 0
 br i1 %x153, label %x154, label %x155
x154:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x155:
 %x156 = icmp sge i64 2, %x152
 br i1 %x156, label %x157, label %x158
x157:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x158:
 %x159 = getelementptr %array_type, ptr %x150, i32 0, i32 1, i64 2
 %x160 = getelementptr i64, ptr %x159, i64 2
 %x161 = load i64, ptr %x160
 %x162 = add i64 1, %x161
 %x163 = icmp eq i64 %x149, %x162
 br i1 %x163, label %x136, label %x137
x136:
 %x125 = load ptr, ptr %x2
 %x126 = getelementptr %array_type, ptr %x125, i32 0, i32 0
 %x127 = load i64, ptr %x126
 %x128 = icmp slt i64 0, 0
 br i1 %x128, label %x129, label %x130
x129:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x130:
 %x131 = icmp sge i64 0, %x127
 br i1 %x131, label %x132, label %x133
x132:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x133:
 %x134 = getelementptr %array_type, ptr %x125, i32 0, i32 1, i64 0
 %x135 = getelementptr i64, ptr %x134, i64 0
 store i64 1, ptr %x135
 br label %x137
x137:
 store ptr null, ptr %x165
 %x166 = getelementptr ptr, ptr null, i32 1
 %x167 = ptrtoint ptr %x166 to i32
 %x168 = call ptr @allocate_array (i32 %x167, i64 1, ptr %x165)
 store ptr %x168, ptr %x164
 %x169 = load ptr, ptr %x164
 %x170 = getelementptr %array_type, ptr %x169, i32 0, i32 0
 %x171 = load i64, ptr %x170
 %x172 = icmp slt i64 0, 0
 br i1 %x172, label %x173, label %x174
x173:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x174:
 %x175 = icmp sge i64 0, %x171
 br i1 %x175, label %x176, label %x177
x176:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x177:
 %x178 = getelementptr %array_type, ptr %x169, i32 0, i32 1, i64 0
 %x179 = getelementptr ptr, ptr %x178, i64 0
 %x183 = add i64 1, 1
 store i64 0, ptr %x180
 %x181 = getelementptr i64, ptr null, i32 1
 %x182 = ptrtoint ptr %x181 to i32
 %x184 = call ptr @allocate_array (i32 %x182, i64 %x183, ptr %x180)
 store ptr %x184, ptr %x179
 %x185 = load ptr, ptr %x164
 %x186 = getelementptr %array_type, ptr %x185, i32 0, i32 0
 %x187 = load i64, ptr %x186
 %x188 = icmp slt i64 0, 0
 br i1 %x188, label %x189, label %x190
x189:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x190:
 %x191 = icmp sge i64 0, %x187
 br i1 %x191, label %x192, label %x193
x192:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x193:
 %x194 = getelementptr %array_type, ptr %x185, i32 0, i32 1, i64 0
 %x195 = getelementptr ptr, ptr %x194, i64 0
 %x196 = load ptr, ptr %x195
 %x197 = getelementptr %array_type, ptr %x196, i32 0, i32 0
 %x198 = load i64, ptr %x197
 %x199 = icmp slt i64 1, 0
 br i1 %x199, label %x200, label %x201
x200:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x201:
 %x202 = icmp sge i64 1, %x198
 br i1 %x202, label %x203, label %x204
x203:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x204:
 %x205 = getelementptr %array_type, ptr %x196, i32 0, i32 1, i64 1
 %x206 = getelementptr i64, ptr %x205, i64 1
 store i64 4, ptr %x206
 %x207 = load ptr, ptr %x164
 %x208 = getelementptr %array_type, ptr %x207, i32 0, i32 0
 %x209 = load i64, ptr %x208
 %x210 = icmp slt i64 0, 0
 br i1 %x210, label %x211, label %x212
x211:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x212:
 %x213 = icmp sge i64 0, %x209
 br i1 %x213, label %x214, label %x215
x214:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x215:
 %x216 = getelementptr %array_type, ptr %x207, i32 0, i32 1, i64 0
 %x217 = getelementptr ptr, ptr %x216, i64 0
 %x218 = load ptr, ptr %x217
 %x219 = getelementptr %array_type, ptr %x218, i32 0, i32 0
 %x220 = load i64, ptr %x219
 %x221 = icmp slt i64 0, 0
 br i1 %x221, label %x222, label %x223
x222:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x223:
 %x224 = icmp sge i64 0, %x220
 br i1 %x224, label %x225, label %x226
x225:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x226:
 %x227 = getelementptr %array_type, ptr %x218, i32 0, i32 1, i64 0
 %x228 = getelementptr i64, ptr %x227, i64 0
 %x229 = load ptr, ptr %x164
 %x230 = getelementptr %array_type, ptr %x229, i32 0, i32 0
 %x231 = load i64, ptr %x230
 %x232 = icmp slt i64 0, 0
 br i1 %x232, label %x233, label %x234
x233:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x234:
 %x235 = icmp sge i64 0, %x231
 br i1 %x235, label %x236, label %x237
x236:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x237:
 %x238 = getelementptr %array_type, ptr %x229, i32 0, i32 1, i64 0
 %x239 = getelementptr ptr, ptr %x238, i64 0
 %x240 = load ptr, ptr %x239
 %x241 = getelementptr %array_type, ptr %x240, i32 0, i32 0
 %x242 = load i64, ptr %x241
 %x243 = icmp slt i64 1, 0
 br i1 %x243, label %x244, label %x245
x244:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x245:
 %x246 = icmp sge i64 1, %x242
 br i1 %x246, label %x247, label %x248
x247:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x248:
 %x249 = getelementptr %array_type, ptr %x240, i32 0, i32 1, i64 1
 %x250 = getelementptr i64, ptr %x249, i64 1
 %x251 = load i64, ptr %x250
 %x252 = sub i64 %x251, 1
 store i64 %x252, ptr %x228
 %x254 = load ptr, ptr %x2
 store ptr %x254, ptr %x253
 %x256 = load ptr, ptr %x253
 %x257 = getelementptr %array_type, ptr %x256, i32 0, i32 0
 %x258 = load i64, ptr %x257
 %x259 = icmp slt i64 4, 0
 br i1 %x259, label %x260, label %x261
x260:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x261:
 %x262 = icmp sge i64 4, %x258
 br i1 %x262, label %x263, label %x264
x263:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x264:
 %x265 = getelementptr %array_type, ptr %x256, i32 0, i32 1, i64 4
 %x266 = getelementptr i64, ptr %x265, i64 4
 %x267 = load i64, ptr %x266
 store i64 %x267, ptr %x255
 %x268 = load i64, ptr %x255
 call void @print_integer (i64 %x268)
 %x273 = load ptr, ptr %x253
 %x274 = load ptr, ptr %x2
 %x275 = icmp eq ptr %x273, %x274
 br i1 %x275, label %x271, label %x272
x271:
 %x269 = load i64, ptr %x255
 %x270 = add i64 %x269, 1
 store i64 %x270, ptr %x255
 br label %x272
x272:
 %x276 = load i64, ptr %x255
 call void @print_integer (i64 %x276)
 %x277 = load ptr, ptr %x2
 %x278 = getelementptr %array_type, ptr %x277, i32 0, i32 0
 %x279 = load i64, ptr %x278
 %x280 = icmp slt i64 0, 0
 br i1 %x280, label %x281, label %x282
x281:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x282:
 %x283 = icmp sge i64 0, %x279
 br i1 %x283, label %x284, label %x285
x284:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x285:
 %x286 = getelementptr %array_type, ptr %x277, i32 0, i32 1, i64 0
 %x287 = getelementptr i64, ptr %x286, i64 0
 %x288 = load i64, ptr %x287
 %x289 = load i64, ptr %x255
 %x290 = add i64 %x288, %x289
 store i64 %x290, ptr %x255
 %x291 = load i64, ptr %x255
 call void @print_integer (i64 %x291)
 %x292 = load i64, ptr %x255
 %x293 = load ptr, ptr %x44
 %x294 = getelementptr %array_type, ptr %x293, i32 0, i32 0
 %x295 = load i64, ptr %x294
 %x296 = icmp slt i64 0, 0
 br i1 %x296, label %x297, label %x298
x297:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x298:
 %x299 = icmp sge i64 0, %x295
 br i1 %x299, label %x300, label %x301
x300:
 call void @report_error_array_index_out_of_bounds ()
 unreachable
x301:
 %x302 = getelementptr %array_type, ptr %x293, i32 0, i32 1, i64 0
 %x303 = getelementptr ptr, ptr %x302, i64 0
 %x304 = load ptr, ptr %x303
 %x305 = getelementptr %dolphin_record_Pair, ptr %x304, i32 0, i32 0
 %x306 = load i64, ptr %x305
 %x307 = add i64 %x292, %x306
 store i64 %x307, ptr %x255
 %x308 = load i64, ptr %x255
 call void @print_integer (i64 %x308)
 %x310 = load i64, ptr %x255
 ret i64 %x310
x309:
 unreachable
}
