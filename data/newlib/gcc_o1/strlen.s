strlen:
bti c
and x4, x0, #0xfff
cmp x4, #0xfe0
b.hi .Ltmp4  // b.pmore
ldp x2, x3, [x0]
mov x8, #0x101010101010101 // #72340172838076673
sub x4, x2, x8
orr x5, x2, #0x7f7f7f7f7f7f7f7f
sub x6, x3, x8
orr x7, x3, #0x7f7f7f7f7f7f7f7f
bics x4, x4, x5
bic x5, x6, x7
ccmp x5, #0x0, #0x0, eq // eq = none
b.eq .Ltmp0  // b.none
csel x4, x4, x5, cc // cc = lo, ul, last
mov x0, #0x8 // #8
rev x4, x4
csel x0, xzr, x0, cc // cc = lo, ul, last
clz x4, x4
add x0, x0, x4, lsr #3
ret
.Ltmp0:
ldp x2, x3, [x0, #16]
sub x4, x2, x8
orr x5, x2, #0x7f7f7f7f7f7f7f7f
sub x6, x3, x8
orr x7, x3, #0x7f7f7f7f7f7f7f7f
bics x4, x4, x5
bic x5, x6, x7
ccmp x5, #0x0, #0x0, eq // eq = none
b.eq .Ltmp1  // b.none
csel x4, x4, x5, cc // cc = lo, ul, last
mov x0, #0x18 // #24
rev x4, x4
mov x6, #0x10 // #16
clz x4, x4
csel x0, x6, x0, cc // cc = lo, ul, last
add x0, x0, x4, lsr #3
ret
nop
.Ltmp1:
and x1, x0, #0xffffffffffffffe0
.Ltmp2:
ldp q1, q2, [x1, #32]!
uminp v0.16b, v1.16b, v2.16b
uminp v0.16b, v0.16b, v0.16b
cmeq v0.8b, v0.8b, #0
fmov x3, d0
cbz x3, .Ltmp2
cmeq v0.16b, v1.16b, #0
sub x0, x1, x0
cbnz w3, .Ltmp3
cmeq v0.16b, v2.16b, #0
add x0, x0, #0x10
.Ltmp3:
shrn v0.8b, v0.8h, #4
fmov x3, d0
rbit x3, x3
clz x2, x3
add x0, x0, x2, lsr #2
ret
.Ltmp4:
and x1, x0, #0xffffffffffffffe0
mov w2, #0xc03 // #3075
movk w2, #0xc030, lsl #16
ld1 {v1.16b, v2.16b}, [x1]
dup v0.4s, w2
cmeq v1.16b, v1.16b, #0
cmeq v2.16b, v2.16b, #0
and v1.16b, v1.16b, v0.16b
and v2.16b, v2.16b, v0.16b
addp v0.16b, v1.16b, v2.16b
addp v0.16b, v0.16b, v0.16b
fmov x3, d0
lsl x4, x0, #1
lsr x3, x3, x4
cbz x3, .Ltmp2
rbit x3, x3
clz x0, x3
lsr x0, x0, #1
ret