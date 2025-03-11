L0:
str wzr, [x0]
mov w10, -2139095040
fmov w8, s0
and w9, w8, 2147483647
add w10, w9, w10
cmp w10, w9
L1:
mov w10, 1275068416
orr w8, w8, 1056964608
fmov s1, w10
cmp w9, 8388608
fmov w10, s0
csinv w11, w10, w8, lo
fmov s1, w8
mov w12, -25
csel w10, w12, wzr, lo
fmul s0, s0, s1
and w11, w10, 2139095040
add w9, w10, w9, lsr 23
sub w9, w9, 126
str w9, [x0]
b.lo L0
fmov w11, s0