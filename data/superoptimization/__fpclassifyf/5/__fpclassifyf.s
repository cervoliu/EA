fmov w9, s0
ands w8, w9, 2147483647
mov w0, 2
b.eq L0
subs w11, w8, 48, lsl 12
b.ne L3
L0:
L1:
L2:
ret
ushll v0.2d, v0.2s, 4
sqrshrn v0.2s, v0.2d, 3
L3:
mov w0, 3
b.lo L2
saddw v0.2d, v0.2d, v0.2s
cset w0, lt