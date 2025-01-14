__ten_mul:
sub sp, sp, #0x10
str x0, [sp, #8]
str w1, [sp, #4]
ldr x0, [sp, #8]
ldr d30, [x0]
fmov d31, #1.000000000000000000e+01
fmul d31, d30, d31
ldr x0, [sp, #8]
str d31, [x0]
ldr x0, [sp, #8]
ldr d30, [x0]
ldr w0, [sp, #4]
scvtf d31, w0
fadd d31, d30, d31
ldr x0, [sp, #8]
str d31, [x0]
mov w0, #0x0 // #0
add sp, sp, #0x10
ret