wcpncpy:
mov x10, xzr
.Ltmp0:
cbz x2, .Ltmp3
ldr w8, [x1, x10]
sub x2, x2, #0x1
str w8, [x0, x10]
add x10, x10, #0x4
cbnz w8, .Ltmp0
add x9, x0, x10
sub x8, x9, #0x4
cbz x2, .Ltmp4
cmp x2, #0x8
b.cc .Ltmp2  // b.lo, b.ul, b.last
lsr x14, x2, #3
add x13, x9, #0x10
movi v0.2d, #0x0
and x12, x2, #0xfffffffffffffff8
add x9, x0, x14, lsl #5
and x11, x2, #0x7
add x9, x9, x10
lsl x10, x14, #3
.Ltmp1:
stp q0, q0, [x13, #-16]
add x13, x13, #0x20
subs x10, x10, #0x8
b.ne .Ltmp1  // b.any
cmp x2, x12
mov x2, x11
b.eq .Ltmp4  // b.none
.Ltmp2:
subs x2, x2, #0x1
str wzr, [x9], #4
b.ne .Ltmp2  // b.any
b .Ltmp4
.Ltmp3:
mov x8, xzr
add x9, x0, x10
.Ltmp4:
cmp x8, #0x0
csel x0, x9, x8, eq // eq = none
ret