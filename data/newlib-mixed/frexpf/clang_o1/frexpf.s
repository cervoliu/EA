frexpf:
fmov w8, s0
mov w10, #0x80800000 // #-2139095040
orr w11, w10, #0x1
str wzr, [x0]
and w9, w8, #0x7fffffff
add w10, w9, w10
cmp w10, w11
b.cc .Ltmp1  // b.lo, b.ul, b.last
lsr w10, w9, #23
cbnz w10, .Ltmp0
movi v1.2s, #0x4c, lsl #24
mov w10, #0xffffffe7 // #-25
str w10, [x0]
fmul s0, s0, s1
fmov w8, s0
and w9, w8, #0x7fffffff
.Ltmp0:
ldr w10, [x0]
and w8, w8, #0x807fffff
orr w8, w8, #0x3f000000
add w9, w10, w9, lsr #23
sub w9, w9, #0x7e
fmov s0, w8
str w9, [x0]
.Ltmp1:
ret
