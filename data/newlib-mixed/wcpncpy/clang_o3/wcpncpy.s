wcpncpy:
.Ltmp0:
mov x8, x0
cbz x2, .Ltmp4
ldr w9, [x1], #4
mov x0, x8
sub x2, x2, #0x1
str w9, [x0], #4
cbnz w9, .Ltmp0
cbz x2, .Ltmp3
cmp x2, #0x8
b.cc .Ltmp2  // b.lo, b.ul, b.last
and x10, x2, #0xfffffffffffffff8
and x11, x2, #0x7
movi v0.2d, #0x0
add x12, x0, #0x10
add x9, x0, x10, lsl #2
mov x13, x10
.Ltmp1:
stp q0, q0, [x12, #-16]
add x12, x12, #0x20
subs x13, x13, #0x8
b.ne .Ltmp1  // b.any
cmp x2, x10
mov x2, x11
mov x0, x9
b.ne .Ltmp2  // b.any
mov x10, x8
cmp x10, #0x0
csel x0, x9, x10, eq // eq = none
ret
.Ltmp2:
subs x2, x2, #0x1
str wzr, [x0], #4
b.ne .Ltmp2  // b.any
.Ltmp3:
mov x10, x8
cmp x10, #0x0
csel x0, x0, x10, eq // eq = none
ret
.Ltmp4:
mov x10, xzr
cmp x10, #0x0
csel x0, x8, x10, eq // eq = none
ret