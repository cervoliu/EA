finite:
sub sp, sp, #0x20
str d0, [sp, #8]
ldr d31, [sp, #8]
str d31, [sp, #16]
ldr w0, [sp, #20]
str w0, [sp, #28]
ldr w0, [sp, #28]
and w1, w0, #0x7fffffff
mov w0, #0x80100000 // #-2146435072
add w0, w1, w0
lsr w0, w0, #31
add sp, sp, #0x20
ret