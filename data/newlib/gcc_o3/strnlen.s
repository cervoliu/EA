strnlen:
bti c
and x2, x0, #0xfffffffffffffff0
cbz x1, .Ltmp0
ld1 {v0.16b}, [x2]
cmeq v1.16b, v0.16b, #0
lsl x4, x0, #2
shrn v2.8b, v1.8h, #4
fmov x3, d2
lsr x3, x3, x4
cbz x3, .Ltmp1
rbit x3, x3
clz x3, x3
lsr x0, x3, #2
cmp x1, x0
csel x0, x1, x0, ls // ls = plast
ret
.Ltmp0:
mov x0, x1
ret
.Ltmp1:
sub x4, x2, x0
add x4, x4, #0x11
subs x5, x1, x4
b.cc .Ltmp0  // b.lo, b.ul, b.last
tbz w5, #4, .Ltmp3
sub x2, x2, #0x10
.Ltmp2:
ldr q0, [x2, #32]!
cmeq v1.16b, v0.16b, #0
umaxp v2.16b, v1.16b, v1.16b
fmov x3, d2
cbnz x3, .Ltmp5
.Ltmp3:
ldr q0, [x2, #16]
subs x5, x5, #0x20
cmeq v1.16b, v0.16b, #0
b.cc .Ltmp4  // b.lo, b.ul, b.last
umaxp v2.16b, v1.16b, v1.16b
fmov x3, d2
cbz x3, .Ltmp2
.Ltmp4:
add x2, x2, #0x10
.Ltmp5:
shrn v2.8b, v1.8h, #4
sub x0, x2, x0
fmov x3, d2
rbit x3, x3
clz x3, x3
add x0, x0, x3, lsr #2
cmp x1, x0
csel x0, x1, x0, ls // ls = plast
ret