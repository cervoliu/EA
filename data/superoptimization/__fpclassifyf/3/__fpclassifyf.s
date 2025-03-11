fmov w9, s0
mov w0, 2
ands w8, w9, 2147483647
b.eq L0
subs w11, w8, 48, lsl 0
b L2
L0:
L1:
ret
L2:
mov w0, 3
mvn v0.16b, v0.16b
b.lo L3
cset w0, eq
sqshrun2 v0.4s, v0.2d, 16
L3: