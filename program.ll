%dolphin_record_Tuple = type { i64, i64 }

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
 %x12 = alloca ptr
 %x6 = alloca ptr
 %x0 = alloca ptr
 %x1 = getelementptr %dolphin_record_Tuple, ptr null, i32 1
 %x2 = ptrtoint ptr %x1 to i32
 %x3 = call ptr @allocate_record (i32 %x2)
 %x4 = getelementptr %dolphin_record_Tuple, ptr %x3, i32 0, i32 0
 store i64 0, ptr %x4
 %x5 = getelementptr %dolphin_record_Tuple, ptr %x3, i32 0, i32 1
 store i64 1, ptr %x5
 store ptr %x3, ptr %x0
 %x7 = getelementptr %dolphin_record_Tuple, ptr null, i32 1
 %x8 = ptrtoint ptr %x7 to i32
 %x9 = call ptr @allocate_record (i32 %x8)
 %x10 = getelementptr %dolphin_record_Tuple, ptr %x9, i32 0, i32 0
 store i64 0, ptr %x10
 %x11 = getelementptr %dolphin_record_Tuple, ptr %x9, i32 0, i32 1
 store i64 1, ptr %x11
 store ptr %x9, ptr %x6
 %x13 = load ptr, ptr %x0
 store ptr %x13, ptr %x12
 %x17 = load ptr, ptr %x6
 %x18 = load ptr, ptr %x12
 %x19 = icmp eq ptr %x17, %x18
 br i1 %x19, label %x15, label %x16
x15:
 ret i64 0
x14:
 br label %x16
x16:
 %x23 = load ptr, ptr %x0
 %x24 = load ptr, ptr %x12
 %x25 = icmp eq ptr %x23, %x24
 br i1 %x25, label %x21, label %x22
x21:
 ret i64 1
x20:
 br label %x22
x22:
 ret i64 2
x26:
 unreachable
}
