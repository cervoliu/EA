mempcpy:
cmp x2, #0x1f
b.ls .Ltmp2  // b.plast
mov x6, x1
mov x5, x0
orr x3, x1, x0
tst x3, #0x7
b.ne .Ltmp3  // b.any
sub x3, x2, #0x20
and x4, x3, #0xffffffffffffffe0
add x4, x4, #0x20
add x4, x0, x4
.Ltmp0:
ldr x7, [x1]
str x7, [x0]
ldr x7, [x1, #8]
str x7, [x0, #8]
ldr x7, [x1, #16]
str x7, [x0, #16]
add x1, x1, #0x20
add x0, x0, #0x20
ldur x7, [x1, #-8]
stur x7, [x0, #-8]
cmp x0, x4
b.ne .Ltmp0  // b.any
and x4, x2, #0x1f
and x1, x3, #0xffffffffffffffe0
add x0, x5, x1
add x0, x0, #0x20
add x3, x6, x1
add x8, x3, #0x20
mov x1, x8
tst x2, #0x18
b.eq .Ltmp6  // b.none
sub x4, x4, #0x8
and x4, x4, #0xfffffffffffffff8
add x3, x3, x4
add x3, x3, #0x28
sub x5, x5, x6
.Ltmp1:
add x6, x1, x5
mov x7, x1
add x1, x1, #0x8
ldr x7, [x7]
str x7, [x6]
cmp x1, x3
b.ne .Ltmp1  // b.any
and x2, x2, #0x7
add x3, x4, #0x8
add x1, x3, x8
add x0, x3, x0
.Ltmp2:
cbz x2, .Ltmp5
.Ltmp3:
mov x3, #0x0 // #0
.Ltmp4:
ldrb w4, [x1, x3]
strb w4, [x0, x3]
add x3, x3, #0x1
cmp x2, x3
b.ne .Ltmp4  // b.any
add x0, x0, x3
.Ltmp5:
ret
.Ltmp6:
mov x2, x4
b .Ltmp2