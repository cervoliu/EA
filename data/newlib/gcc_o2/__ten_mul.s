__ten_mul:
mov x2, x0
fmov d29, #1.000000000000000000e+01
scvtf d31, w1
mov w0, #0x0 // #0
ldr d30, [x2]
fmadd d29, d30, d29, d31
str d29, [x2]
ret