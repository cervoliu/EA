_fcloseall_r:
sub sp, sp, #0x10
str x0, [sp, #8]
mov w0, wzr
add sp, sp, #0x10
ret