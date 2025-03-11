L0:
fmov w9, s0
ands w8, w9, 2147483647
b.eq L1
sub w10, w8, 2048, lsl 12
cmp w10, 127
b.hs L2
L1:
mov w0, 2
sqxtun v0.8b, v0.8h
ret
L2:
cmp w9, w10
mov w0, 3
b.lo L3
mov w11, 8388607
cset w0, eq
ssubl2 v0.4s, v0.8h, v0.8h
mov w10, 2147483647
mov w9, 2139095040
L3: