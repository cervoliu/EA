__ten_mul:
fmov d0, #1.000000000000000000e+01
ldr d1, [x0]
mov x8, x0
mov w0, wzr
fmul d0, d1, d0
scvtf d1, w1
fadd d0, d0, d1
str d0, [x8]
ret