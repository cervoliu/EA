mempcpy:
cmp x2, #0x1f
b.ls .Ltmp3  // b.plast
orr x4, x1, x0
mov x10, x1
ands x4, x4, #0x7
mov x9, x0
b.ne .Ltmp10  // b.any
add x3, x0, #0x1f
sub x8, x2, #0x20
sub x3, x3, x1
cmp x3, #0x3e
b.ls .Ltmp15  // b.plast
lsr x5, x8, #5
add x7, x1, #0x10
add x6, x0, #0x10
add x5, x5, #0x1
mov x3, #0x0 // #0
.Ltmp0:
ldr q30, [x1, x3]
add x4, x4, #0x1
ldr q31, [x7, x3]
str q30, [x0, x3]
str q31, [x6, x3]
add x3, x3, #0x20
cmp x4, x5
b.cc .Ltmp0  // b.lo, b.ul, b.last
.Ltmp1:
and x3, x8, #0xffffffffffffffe0
add x10, x10, #0x20
add x9, x3, x9
add x5, x10, x3
add x4, x9, #0x20
mov x1, x5
mov x0, x4
and x6, x2, #0x1f
tst x2, #0x18
b.eq .Ltmp13  // b.none
ldr x1, [x10, x3]
sub x0, x6, #0x8
str x1, [x9, #32]
cmp x0, #0x7
b.ls .Ltmp2  // b.plast
ldr x1, [x5, #8]
sub x6, x6, #0x10
str x1, [x4, #8]
cmp x6, #0x7
b.ls .Ltmp2  // b.plast
ldr x1, [x5, #16]
str x1, [x4, #16]
.Ltmp2:
lsr x0, x0, #3
and x2, x2, #0x7
add w0, w0, #0x1
add x1, x5, x0, lsl #3
add x0, x4, x0, lsl #3
.Ltmp3:
sub x5, x2, #0x1
cbz x2, .Ltmp9
cmp x5, #0x6
b.ls .Ltmp11  // b.plast
add x3, x1, #0x1
sub x3, x0, x3
cmp x3, #0xe
b.ls .Ltmp11  // b.plast
cmp x5, #0xe
b.ls .Ltmp14  // b.plast
.Ltmp4:
and x4, x2, #0xfffffffffffffff0
mov x3, #0x0 // #0
.Ltmp5:
ldr q31, [x1, x3]
str q31, [x0, x3]
add x3, x3, #0x10
cmp x3, x4
b.ne .Ltmp5  // b.any
sub x3, x5, x4
add x7, x1, x4
add x6, x0, x4
cmp x4, x2
b.eq .Ltmp8  // b.none
add x2, x3, #0x1
cmp x3, #0x6
b.ls .Ltmp7  // b.plast
.Ltmp6:
ldr d31, [x1, x4]
and x1, x2, #0xfffffffffffffff8
sub x3, x3, x1
add x7, x7, x1
add x6, x6, x1
str d31, [x0, x4]
tst x2, #0x7
b.eq .Ltmp8  // b.none
.Ltmp7:
ldrb w1, [x7]
strb w1, [x6]
cbz x3, .Ltmp8
ldrb w1, [x7, #1]
strb w1, [x6, #1]
cmp x3, #0x1
b.eq .Ltmp8  // b.none
ldrb w1, [x7, #2]
strb w1, [x6, #2]
cmp x3, #0x2
b.eq .Ltmp8  // b.none
ldrb w1, [x7, #3]
strb w1, [x6, #3]
cmp x3, #0x3
b.eq .Ltmp8  // b.none
ldrb w1, [x7, #4]
strb w1, [x6, #4]
cmp x3, #0x4
b.eq .Ltmp8  // b.none
ldrb w1, [x7, #5]
strb w1, [x6, #5]
cmp x3, #0x5
b.eq .Ltmp8  // b.none
ldrb w1, [x7, #6]
strb w1, [x6, #6]
.Ltmp8:
add x5, x5, #0x1
add x0, x0, x5
.Ltmp9:
ret
.Ltmp10:
add x3, x1, #0x1
sub x5, x2, #0x1
sub x3, x0, x3
cmp x3, #0xe
b.hi .Ltmp4  // b.pmore
nop
nop
.Ltmp11:
mov x2, #0x0 // #0
.Ltmp12:
ldrb w4, [x1, x2]
cmp x2, x5
strb w4, [x0, x2]
add x2, x2, #0x1
b.ne .Ltmp12  // b.any
b .Ltmp8
.Ltmp13:
mov x2, x6
b .Ltmp3
.Ltmp14:
mov x3, x5
mov x7, x1
mov x6, x0
mov x4, #0x0 // #0
b .Ltmp6
.Ltmp15:
and x4, x8, #0xffffffffffffffe0
add x4, x4, #0x20
add x4, x0, x4
.Ltmp16:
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
cmp x4, x0
b.ne .Ltmp16  // b.any
b .Ltmp1