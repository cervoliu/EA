L0:
fmov w8, s0
mov w10, -2139095040
orr w11, w10, 1
and w9, w8, 2147483647
add w10, w9, w10
cmp w10, w11
and w8, w8, 2155872255
mov w10, 1275068416
cmp w9, 8388608
mov w12, -25
fmov s1, w10
fmul s0, s0, s1
fmov w10, s0
csel w8, w10, w8, lo
str wzr, [x0]
orr w8, w8, 1056964608
csel w9, w11, w9, lo
and w11, w10, 2139095040
csel w10, w12, wzr, lo
add w9, w10, w9, lsr 23
sub w9, w9, 126
fmov s0, w8
str w9, [x0]
L1: