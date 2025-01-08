strchrnul:
bti c
mov w4, #0x401 // #1025
movk w4, #0x4010, lsl #16
dup v0.16b, w1
and x2, x0, #0xffffffffffffffe0
dup v7.4s, w4
ands x3, x0, #0x1f
b.eq .Ltmp0  // b.none
ld1 {v1.16b, v2.16b}, [x2], #32
neg x3, x3
cmeq v5.16b, v1.16b, v0.16b
cmeq v6.16b, v2.16b, v0.16b
cmhs v3.16b, v5.16b, v1.16b
cmhs v4.16b, v6.16b, v2.16b
and v5.16b, v3.16b, v7.16b
and v6.16b, v4.16b, v7.16b
lsl x3, x3, #1
addp v16.16b, v5.16b, v6.16b
mov x5, #0xffffffffffffffff // #-1
addp v16.16b, v16.16b, v16.16b
lsr x3, x5, x3
mov x5, v16.d[0]
bic x3, x5, x3
cbnz x3, .Ltmp1
.Ltmp0:
ld1 {v1.16b, v2.16b}, [x2], #32
cmeq v5.16b, v1.16b, v0.16b
cmeq v6.16b, v2.16b, v0.16b
cmhs v3.16b, v5.16b, v1.16b
cmhs v4.16b, v6.16b, v2.16b
orr v16.16b, v3.16b, v4.16b
umaxp v16.16b, v16.16b, v16.16b
mov x3, v16.d[0]
cbz x3, .Ltmp0
and v5.16b, v3.16b, v7.16b
and v6.16b, v4.16b, v7.16b
addp v16.16b, v5.16b, v6.16b
addp v16.16b, v16.16b, v16.16b
mov x3, v16.d[0]
.Ltmp1:
rbit x3, x3
sub x2, x2, #0x20
clz x3, x3
add x0, x2, x3, lsr #1
ret