__isinfd:
sub sp, sp, #0x20
str d0, [sp, #8]
ldr d31, [sp, #8]
str d31, [sp, #16]
ldr w0, [sp, #20]
str w0, [sp, #28]
ldr w0, [sp, #16]
str w0, [sp, #24]
ldr w0, [sp, #28]
and w0, w0, #0x7fffffff
str w0, [sp, #28]
ldr w0, [sp, #24]
neg w1, w0
ldr w0, [sp, #24]
orr w0, w1, w0
lsr w1, w0, #31
ldr w0, [sp, #28]
orr w0, w1, w0
str w0, [sp, #28]
mov w1, #0x7ff00000 // #2146435072
ldr w0, [sp, #28]
sub w0, w1, w0
str w0, [sp, #28]
ldr w0, [sp, #28]
neg w1, w0
ldr w0, [sp, #28]
orr w0, w1, w0
lsr w0, w0, #31
mov w1, w0
mov w0, #0x1 // #1
sub w0, w0, w1
add sp, sp, #0x20
ret