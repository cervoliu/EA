_user_strerror:
sub sp, sp, #0x10
str w0, [sp, #12]
str w1, [sp, #8]
str x2, [sp]
mov x0, #0x0 // #0
add sp, sp, #0x10
ret