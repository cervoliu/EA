mempcpy:
subs x8, x2, #0x20
b.cs .Ltmp1  // b.hs, b.nlast
.Ltmp0:
mov x8, x0
cbnz x2, .Ltmp2
b .Ltmp6
.Ltmp1:
orr w9, w1, w0
tst x9, #0x7
b.eq .Ltmp7  // b.none
.Ltmp2:
cmp x2, #0x20
b.cc .Ltmp4  // b.lo, b.ul, b.last
sub x8, x0, x1
cmp x8, #0x20
b.cc .Ltmp4  // b.lo, b.ul, b.last
and x11, x2, #0xffffffffffffffe0
and x10, x2, #0x1f
add x9, x1, x11
add x8, x0, x11
add x12, x0, #0x10
add x13, x1, #0x10
mov x14, x11
.Ltmp3:
ldp q0, q1, [x13, #-16]
add x13, x13, #0x20
subs x14, x14, #0x20
stp q0, q1, [x12, #-16]
add x12, x12, #0x20
b.ne .Ltmp3  // b.any
cmp x2, x11
b.ne .Ltmp5  // b.any
b .Ltmp6
.Ltmp4:
mov x9, x1
mov x8, x0
mov x10, x2
.Ltmp5:
ldrb w11, [x9], #1
subs x10, x10, #0x1
strb w11, [x8], #1
b.ne .Ltmp5  // b.any
.Ltmp6:
mov x0, x8
ret
.Ltmp7:
cmp x8, #0x60
b.cc .Ltmp8  // b.lo, b.ul, b.last
and x9, x2, #0xffffffffffffffe0
add x10, x1, x9
cmp x10, x0
b.ls .Ltmp13  // b.plast
add x9, x0, x9
cmp x9, x1
b.ls .Ltmp13  // b.plast
.Ltmp8:
mov x8, x1
mov x9, x0
.Ltmp9:
ldr x10, [x8]
add x11, x8, #0x20
sub x2, x2, #0x20
cmp x2, #0x1f
str x10, [x9]
ldr x10, [x8, #8]
str x10, [x9, #8]
ldr x10, [x8, #16]
str x10, [x9, #16]
add x10, x9, #0x20
ldr x12, [x8, #24]
mov x8, x11
str x12, [x9, #24]
mov x9, x10
b.hi .Ltmp9  // b.pmore
mov x8, x11
mov x9, x10
.Ltmp10:
subs x10, x2, #0x8
b.cc .Ltmp12  // b.lo, b.ul, b.last
cmp x10, #0x18
b.cc .Ltmp15  // b.lo, b.ul, b.last
sub x11, x9, x8
cmp x11, #0x20
b.cc .Ltmp15  // b.lo, b.ul, b.last
lsr x10, x10, #3
add x10, x10, #0x1
and x11, x10, #0x3ffffffffffffffc
lsl x12, x11, #3
add x1, x8, x12
add x0, x9, x12
sub x2, x2, x12
add x9, x9, #0x10
add x8, x8, #0x10
mov x12, x11
.Ltmp11:
ldp q0, q1, [x8, #-16]
add x8, x8, #0x20
subs x12, x12, #0x4
stp q0, q1, [x9, #-16]
add x9, x9, #0x20
b.ne .Ltmp11  // b.any
cmp x10, x11
b.ne .Ltmp16  // b.any
b .Ltmp0
.Ltmp12:
mov x0, x9
mov x1, x8
b .Ltmp0
.Ltmp13:
lsr x8, x8, #5
add x13, x1, #0x40
add x10, x8, #0x1
and x11, x10, #0xffffffffffffffc
lsl x12, x11, #5
mov x14, x11
add x8, x1, x12
add x9, x0, x12
sub x2, x2, x12
add x12, x0, #0x40
.Ltmp14:
ldp q1, q0, [x13, #-64]
subs x14, x14, #0x4
ldp q3, q2, [x13, #-32]
ldp q5, q4, [x13]
ldp q7, q6, [x13, #32]
add x13, x13, #0x80
stp q1, q0, [x12, #-64]
stp q3, q2, [x12, #-32]
stp q7, q6, [x12, #32]
stp q5, q4, [x12], #128
b.ne .Ltmp14  // b.any
cmp x10, x11
b.ne .Ltmp9  // b.any
b .Ltmp10
.Ltmp15:
mov x1, x8
mov x0, x9
.Ltmp16:
ldr x8, [x1], #8
sub x2, x2, #0x8
cmp x2, #0x7
str x8, [x0], #8
b.hi .Ltmp16  // b.pmore
b .Ltmp0