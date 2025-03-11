frexpf:
fmov w8, s0
mov w10, #0x80800000 // #-2139095040
orr w11, w10, #0x1
str wzr, [x0]
and w9, w8, #0x7fffffff
add w10, w9, w10
cmp w10, w11
b.cc .Ltmp0  // b.lo, b.ul, b.last
mov w10, #0x4c000000 // #1275068416
cmp w9, #0x800, lsl #12
mov w12, #0xffffffe7 // #-25
fmov s1, w10
fmul s0, s0, s1
fmov w10, s0
csel w8, w10, w8, cc // cc = lo, ul, last
and w11, w10, #0x7f800000
and w8, w8, #0x807fffff
csel w9, w11, w9, cc // cc = lo, ul, last
orr w8, w8, #0x3f000000
csel w10, w12, wzr, cc // cc = lo, ul, last
add w9, w10, w9, lsr #23
sub w9, w9, #0x7e
fmov s0, w8
str w9, [x0]
.Ltmp0:
ret
