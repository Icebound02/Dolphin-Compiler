%array_type = type { i64, [0 x i8] }

@string_literal_x2 = global { i64, [3 x i8] } {i64 3, [3 x i8] c"bob"}
@string_literal_x1 = global { i64, [5 x i8] } {i64 5, [5 x i8] c"Hello"}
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
 %x13 = alloca i64
 %x9 = alloca i64
 %x8 = alloca ptr
 %x4 = alloca i64
 %x3 = alloca ptr
 store i64 0, ptr %x4
 %x5 = getelementptr i64, ptr null, i32 1
 %x6 = ptrtoint ptr %x5 to i32
 %x7 = call ptr @allocate_array (i32 %x6, i64 67, ptr %x4)
 store ptr %x7, ptr %x3
 store ptr @string_literal_x1, ptr %x8
 store i64 0, ptr %x9
 %x10 = getelementptr i64, ptr null, i32 1
 %x11 = ptrtoint ptr %x10 to i32
 %x12 = call ptr @allocate_array (i32 %x11, i64 2, ptr %x9)
 store ptr %x12, ptr %x3
 store ptr @string_literal_x2, ptr %x8
 %x14 = load ptr, ptr %x8
 %x15 = getelementptr %array_type, ptr %x14, i32 0
 %x16 = load i64, ptr %x15
 store i64 %x16, ptr %x13
 %x18 = load ptr, ptr %x8
 %x19 = getelementptr %array_type, ptr %x18, i32 0
 %x20 = load i64, ptr %x19
 %x21 = load ptr, ptr %x3
 %x22 = getelementptr %array_type, ptr %x21, i32 0
 %x23 = load i64, ptr %x22
 %x24 = add i64 %x20, %x23
 ret i64 %x24
x17:
 unreachable
}
