mempcpy:
cmp x2, #0x1f
b.ls .Ltmp5  // b.plast
orr x3, x0, x1
mov x7, x1
mov x6, x0
sub x5, x2, #0x1
tst x3, #0x7
b.eq .Ltmp2  // b.none
.Ltmp0:
add x6, x5, #0x1
mov x2, #0x0 // #0
.Ltmp1:
ldrb w4, [x1, x2]
cmp x5, x2
strb w4, [x0, x2]
add x2, x2, #0x1
b.ne .Ltmp1  // b.any
add x0, x0, x6
ret
.Ltmp2:
sub x5, x2, #0x20
and x4, x5, #0xffffffffffffffe0
add x4, x4, #0x20
add x4, x0, x4
nop
nop
nop
.Ltmp3:
ldr x3, [x1]
str x3, [x0]
add x1, x1, #0x20
add x0, x0, #0x20
ldur x3, [x1, #-24]
stur x3, [x0, #-24]
ldur x3, [x1, #-16]
stur x3, [x0, #-16]
ldur x3, [x1, #-8]
stur x3, [x0, #-8]
cmp x0, x4
b.ne .Ltmp3  // b.any
and x0, x5, #0xffffffffffffffe0
and x4, x2, #0x1f
add x3, x7, x0
add x0, x6, x0
add x1, x3, #0x20
add x0, x0, #0x20
mov x8, x1
tst x2, #0x18
b.eq .Ltmp6  // b.none
sub x4, x4, #0x8
sub x5, x6, x7
and x4, x4, #0x7fffffff8
add x3, x3, x4
add x3, x3, #0x28
.Ltmp4:
mov x7, x1
add x6, x1, x5
add x1, x1, #0x8
ldr x7, [x7]
str x7, [x6]
cmp x1, x3
b.ne .Ltmp4  // b.any
add x3, x4, #0x8
and x2, x2, #0x7
add x1, x3, x8
add x0, x3, x0
.Ltmp5:
sub x5, x2, #0x1
cbnz x2, .Ltmp0
ret
.Ltmp6:
mov x2, x4
b .Ltmp5