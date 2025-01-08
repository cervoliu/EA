memchr:
bti c
cbz x2, .Ltmp4
mov w5, #0x401 // #1025
movk w5, #0x4010, lsl #16
dup v0.16b, w1
and x3, x0, #0xffffffffffffffe0
dup v5.4s, w5
ands x9, x0, #0x1f
and x10, x2, #0x1f
b.eq .Ltmp0  // b.none
ld1 {v1.16b, v2.16b}, [x3], #32
sub x4, x9, #0x20
adds x2, x2, x4
cmeq v3.16b, v1.16b, v0.16b
cmeq v4.16b, v2.16b, v0.16b
and v3.16b, v3.16b, v5.16b
and v4.16b, v4.16b, v5.16b
addp v6.16b, v3.16b, v4.16b
addp v6.16b, v6.16b, v6.16b
mov x6, v6.d[0]
lsl x4, x9, #1
lsr x6, x6, x4
lsl x6, x6, x4
b.ls .Ltmp2  // b.plast
cbnz x6, .Ltmp3
.Ltmp0:
ld1 {v1.16b, v2.16b}, [x3], #32
subs x2, x2, #0x20
cmeq v3.16b, v1.16b, v0.16b
cmeq v4.16b, v2.16b, v0.16b
b.ls .Ltmp1  // b.plast
orr v6.16b, v3.16b, v4.16b
addp v6.2d, v6.2d, v6.2d
mov x6, v6.d[0]
cbz x6, .Ltmp0
.Ltmp1:
and v3.16b, v3.16b, v5.16b
and v4.16b, v4.16b, v5.16b
addp v6.16b, v3.16b, v4.16b
addp v6.16b, v6.16b, v6.16b
mov x6, v6.d[0]
b.cs .Ltmp3  // b.hs, b.nlast
.Ltmp2:
add x4, x10, x9
and x4, x4, #0x1f
sub x4, x4, #0x20
neg x4, x4, lsl #1
lsl x6, x6, x4
lsr x6, x6, x4
.Ltmp3:
rbit x6, x6
sub x3, x3, #0x20
cmp x6, #0x0
clz x6, x6
add x0, x3, x6, lsr #1
csel x0, xzr, x0, eq // eq = none
ret
.Ltmp4:
mov x0, #0x0 // #0
ret