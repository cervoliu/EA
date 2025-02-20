__ten_mul:
sub sp, sp, #0x10
str x0, [sp, #8]
str w1, [sp, #4]
ldr x8, [sp, #8]
ldr d0, [x8]
fmov d1, #1.000000000000000000e+01
fmul d0, d0, d1
str d0, [x8]
ldr s0, [sp, #4]
fmov w8, s0
scvtf d1, w8
ldr x8, [sp, #8]
ldr d0, [x8]
fadd d0, d0, d1
str d0, [x8]
mov w0, wzr
add sp, sp, #0x10
ret