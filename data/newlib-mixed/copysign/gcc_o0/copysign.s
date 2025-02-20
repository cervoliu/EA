copysign:
sub sp, sp, #0x30
str d0, [sp, #8]
str d1, [sp]
ldr d31, [sp, #8]
str d31, [sp, #32]
ldr w0, [sp, #36]
str w0, [sp, #44]
ldr d31, [sp]
str d31, [sp, #24]
ldr w0, [sp, #28]
str w0, [sp, #40]
ldr d31, [sp, #8]
str d31, [sp, #16]
ldr w0, [sp, #44]
and w1, w0, #0x7fffffff
ldr w0, [sp, #40]
and w0, w0, #0x80000000
orr w0, w1, w0
str w0, [sp, #20]
ldr d31, [sp, #16]
str d31, [sp, #8]
ldr d31, [sp, #8]
fmov d0, d31
add sp, sp, #0x30
ret