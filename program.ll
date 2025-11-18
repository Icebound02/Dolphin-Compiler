@string_literal_x1 = global { i64, [5 x i8] } {i64 5, [5 x i8] c"hello"}
@string_literal_x0 = global { i64, [1 x i8] } {i64 1, [1 x i8] c"f"}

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

define void @dolphin_output_strings (ptr %arg_str) {
 %x9 = alloca ptr
 store ptr %arg_str, ptr %x9
 ret void
x10:
 ret void
}

define i64 @dolphin_main () {
 %x4 = alloca i64
 %x3 = alloca ptr
 %x2 = alloca ptr
 store ptr @string_literal_x1, ptr %x2
 store ptr @string_literal_x0, ptr %x3
 %x6 = load ptr, ptr %x3
 %x5 = call i64 @ascii_ord (ptr %x6)
 store i64 %x5, ptr %x4
 %x7 = load i64, ptr %x4
 call void @print_integer (i64 %x7)
 ret i64 1
x8:
 unreachable
}
