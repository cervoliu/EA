memrchr:
bti c
add x8, x0, x2
sub x9, x8, #0x1
and x3, x9, #0xfffffffffffffff0
cbz x2, .Ltmp5
ld1 {v1.16b}, [x3]
dup v0.16b, w1
cmeq v2.16b, v1.16b, v0.16b
neg x6, x8, lsl #2
shrn v3.8b, v2.8h, #4
fmov x5, d3
lsl x5, x5, x6
cbz x5, .Ltmp0
clz x5, x5
sub x0, x9, x5, lsr #2
cmp x2, x5, lsr #2
csel x0, x0, xzr, hi // hi = pmore
ret
nop
.Ltmp0:
subs x4, x3, x0
b.ls .Ltmp5  // b.plast
sub x4, x4, #0x1
tbz w4, #4, .Ltmp2
add x3, x3, #0x10
.Ltmp1:
ldr q1, [x3, #-32]!
cmeq v2.16b, v1.16b, v0.16b
umaxp v3.16b, v2.16b, v2.16b
fmov x5, d3
cbnz x5, .Ltmp4
.Ltmp2:
ldur q1, [x3, #-16]
subs x4, x4, #0x20
cmeq v2.16b, v1.16b, v0.16b
b.cc .Ltmp3  // b.lo, b.ul, b.last
umaxp v3.16b, v2.16b, v2.16b
fmov x5, d3
cbz x5, .Ltmp1
.Ltmp3:
sub x3, x3, #0x10
.Ltmp4:
shrn v3.8b, v2.8h, #4
fmov x5, d3
add x7, x3, #0xf
clz x5, x5
sub x7, x7, x5, lsr #2
cmp x7, x0
csel x0, x7, xzr, cs // cs = hs, nlast
ret
.Ltmp5:
mov x0, #0x0 // #0
ret