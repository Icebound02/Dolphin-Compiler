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

define i32 @dolphin_main () {
 %x7 = alloca ptr
 %x6 = alloca ptr
 %x2 = alloca i64
 %x1 = alloca ptr
 store i64 0, ptr %x2
 %x3 = getelementptr i64, ptr null, i32 1
 %x4 = ptrtoint ptr %x3 to i32
 %x5 = call ptr @allocate_array (i32 %x4, i64 25, ptr %x2)
 store ptr %x5, ptr %x1
 %x10 = add i64 1, 1
 store ptr null, ptr %x7
 %x8 = getelementptr ptr, ptr null, i32 1
 %x9 = ptrtoint ptr %x8 to i32
 %x11 = call ptr @allocate_array (i32 %x9, i64 %x10, ptr %x7)
 store ptr %x11, ptr %x6
 ret i32 %x4
x12:
 unreachable
}
