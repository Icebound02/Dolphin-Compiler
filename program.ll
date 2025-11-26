%array_type = type { i64, [0 x i8] }

@string_literal_x5 = global { i64, [4 x i8] } {i64 4, [4 x i8] c"yep\0A"}
@string_literal_x4 = global { i64, [7 x i8] } {i64 7, [7 x i8] c"World!\0A"}
@string_literal_x3 = global { i64, [1 x i8] } {i64 1, [1 x i8] c"N"}
@string_literal_x2 = global { i64, [7 x i8] } {i64 7, [7 x i8] c"Hello, "}
@string_literal_x1 = global { i64, [13 x i8] } {i64 13, [13 x i8] c"Hello world!\0A"}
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
 %x37 = alloca ptr
 %x34 = alloca i64
 %x33 = alloca ptr
 %x25 = alloca ptr
 %x19 = alloca ptr
 %x18 = alloca ptr
 %x17 = alloca ptr
 %x12 = alloca ptr
 %x10 = alloca ptr
 %x8 = alloca ptr
 %x6 = alloca ptr
 %x7 = call ptr @get_stdout ()
 store ptr %x7, ptr %x6
 %x9 = call ptr @get_stderr ()
 store ptr %x9, ptr %x8
 %x11 = call ptr @get_stdin ()
 store ptr %x11, ptr %x10
 store ptr @string_literal_x1, ptr %x12
 %x13 = load ptr, ptr %x12
 %x14 = load ptr, ptr %x6
 call void @output_string (ptr %x13, ptr %x14)
 %x15 = load ptr, ptr %x12
 %x16 = load ptr, ptr %x8
 call void @output_string (ptr %x15, ptr %x16)
 store ptr @string_literal_x2, ptr %x17
 store ptr @string_literal_x4, ptr %x18
 %x21 = load ptr, ptr %x17
 %x22 = load ptr, ptr %x18
 %x20 = call ptr @string_concat (ptr %x21, ptr %x22)
 store ptr %x20, ptr %x19
 %x23 = load ptr, ptr %x19
 %x24 = load ptr, ptr %x6
 call void @output_string (ptr %x23, ptr %x24)
 %x27 = load ptr, ptr %x19
 %x28 = load ptr, ptr %x19
 %x29 = getelementptr %array_type, ptr %x28, i32 0
 %x30 = load i64, ptr %x29
 %x26 = call ptr @substring (ptr %x27, i64 6, i64 %x30)
 store ptr %x26, ptr %x25
 %x31 = load ptr, ptr %x25
 %x32 = load ptr, ptr %x6
 call void @output_string (ptr %x31, ptr %x32)
 store ptr @string_literal_x3, ptr %x33
 %x36 = load ptr, ptr %x33
 %x35 = call i64 @ascii_ord (ptr %x36)
 store i64 %x35, ptr %x34
 %x39 = load i64, ptr %x34
 %x38 = call ptr @ascii_chr (i64 %x39)
 store ptr %x38, ptr %x37
 %x43 = load ptr, ptr %x33
 %x44 = load ptr, ptr %x37
 %x45 = icmp eq ptr %x43, %x44
 br i1 %x45, label %x41, label %x42
x41:
 %x40 = load ptr, ptr %x6
 call void @output_string (ptr @string_literal_x5, ptr %x40)
 br label %x42
x42:
 call void @exit (i64 0)
 ret i64 0
x46:
 unreachable
}
