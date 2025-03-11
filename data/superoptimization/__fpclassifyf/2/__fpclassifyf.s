L0:
fmov w9, s0
ands w8, w9, 2147483647
b.eq L1
sub w10, w8, 2048, lsl 12
lsr w10, w10, 24
cmp w10, 127
b.hs L2
mov w0, 4
ret
L1:
mov w0, 2
ret
L2:
mov w0, 3
cmp w9, 8388608
b.lo L3
mov w10, 2147483647
add w9, w9, w10
mov w10, 8388607
cmp w9, w10
b.lo L3
cmp w8, w9
cset w0, eq
L3:
ret