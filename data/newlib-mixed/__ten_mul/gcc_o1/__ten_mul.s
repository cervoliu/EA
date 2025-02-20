__ten_mul:
ldr d31, [x0]
fmov d30, #1.000000000000000000e+01
fmul d31, d31, d30
scvtf d30, w1
fadd d31, d31, d30
str d31, [x0]
mov w0, #0x0 // #0
ret