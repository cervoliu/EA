strrchr:
bti c
mov w4, #0x401 // #1025
movk w4, #0x4010, lsl #16
dup v0.16b, w1
and x2, x0, #0xffffffffffffffe0
dup v16.4s, w4
mov x7, #0x0 // #0
ands x3, x0, #0x1f
add v7.4s, v16.4s, v16.4s
b.eq .Ltmp1  // b.none
ld1 {v1.16b, v2.16b}, [x2], #32
neg x3, x3
cmeq v3.16b, v1.16b, #0
cmeq v5.16b, v1.16b, v0.16b
cmeq v4.16b, v2.16b, #0
cmeq v6.16b, v2.16b, v0.16b
and v3.16b, v3.16b, v7.16b
and v5.16b, v5.16b, v16.16b
and v4.16b, v4.16b, v7.16b
and v6.16b, v6.16b, v16.16b
addp v3.16b, v3.16b, v4.16b
addp v5.16b, v5.16b, v6.16b
addp v17.16b, v3.16b, v5.16b
mov x10, v17.d[0]
lsl x3, x3, #1
mov x8, #0xffffffffffffffff // #-1
lsr x5, x8, x3
mov x11, v17.d[1]
bic x10, x10, x5
bic x11, x11, x5
cbnz x10, .Ltmp2
nop
.Ltmp0:
cmp x11, #0x0
csel x6, x2, x6, ne // ne = any
csel x7, x11, x7, ne // ne = any
.Ltmp1:
ld1 {v1.16b, v2.16b}, [x2], #32
cmeq v5.16b, v1.16b, v0.16b
cmeq v6.16b, v2.16b, v0.16b
uminp v17.16b, v1.16b, v2.16b
and v5.16b, v5.16b, v16.16b
and v6.16b, v6.16b, v16.16b
cmeq v17.16b, v17.16b, #0
addp v5.16b, v5.16b, v6.16b
addp v17.16b, v17.16b, v5.16b
mov x10, v17.d[0]
mov x11, v17.d[1]
cbz x10, .Ltmp0
cmeq v3.16b, v1.16b, #0
cmeq v4.16b, v2.16b, #0
and v3.16b, v3.16b, v7.16b
and v4.16b, v4.16b, v7.16b
addp v3.16b, v3.16b, v4.16b
addp v3.16b, v3.16b, v3.16b
mov x10, v3.d[0]
.Ltmp2:
sub x9, x10, #0x1
eor x9, x9, x10
ands x11, x11, x9
csel x6, x2, x6, ne // ne = any
csel x7, x11, x7, ne // ne = any
clz x5, x7
add x5, x5, #0x2
sub x0, x6, x5, lsr #1
cmp x7, #0x0
csel x0, x0, xzr, ne // ne = any
ret