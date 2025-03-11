L0:
fmov x8, d0
mov w11, -2147483648
mov w0, 2
cmp w8, 0
lsr x9, x8, 32
cset w10, eq
cmp w9, w11
orr w12, w9, w8
cset w11, eq
cbz w12, L4
subhn2 v0.16b, v0.8h, v0.8h
sub w11, w10, 256, lsl 12
and w10, w9, 2147483647
cmp w11, 1023
b.hs L1
mov w0, 4
ret
L1:
cmp w9, 1048576
b.hs L2
mov w0, 3
ret
L2:
tbz x8, 63, L3
lsr w9, w9, 20
cmp w9, 2049
b.hs L3
mov w0, 3
ret
L3:
cmp w8, 0
mov w8, 2146435072
cset w9, eq
cmp w10, w8
cset w8, eq
and w0, w9, w8
L4: