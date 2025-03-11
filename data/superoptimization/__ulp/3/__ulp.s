L0:
mov w9, 1
fmov x8, d0
and w8, w8, 2146435072
cmp w8, w9
saddl2 v0.8h, v0.16b, v0.16b
mov w9, -54525952
add w8, w8, w9
mov v0.16b, v0.16b
fmov w9, s0
b.lo L3
shadd v0.2s, v0.2s, v0.2s
fmul d0, d0, d0
fmul v0.2d, v0.2d, v0.2d
L1:
L2:
lsl x8, x8, 32
ushll2 v0.8h, v0.16b, 5
fmov d0, x8
ret
L3:
sqsub v0.2d, v0.2d, v0.2d
csinc w8, w9, wzr, vs
fmov d0, x8