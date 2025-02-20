__sflags:
stp x19, x20, [sp, #-48]!
str x21, [sp, #16]
str x0, [sp, #40]
mov x0, x1
str x2, [sp, #32]
ldrb w1, [x0]
cmp w1, #0x77
b.eq .Ltmp0  // b.none
cmp w1, #0x77
b.gt .Ltmp2
cmp w1, #0x61
b.eq .Ltmp1  // b.none
cmp w1, #0x72
b.ne .Ltmp2  // b.any
mov w20, #0x4 // #4
mov w19, #0x0 // #0
mov w21, #0x0 // #0
b .Ltmp3
.Ltmp0:
mov w20, #0x8 // #8
mov w19, #0x1 // #1
mov w21, #0x600 // #1536
b .Ltmp3
.Ltmp1:
mov w20, #0x108 // #264
mov w19, #0x1 // #1
mov w21, #0x208 // #520
b .Ltmp3
.Ltmp2:
ldr x0, [sp, #40]
mov w1, #0x16 // #22
str w1, [x0]
mov w0, #0x0 // #0
b .Ltmp10
.Ltmp3:
b .Ltmp9
.Ltmp4:
ldrb w1, [x0]
cmp w1, #0x78
b.eq .Ltmp7  // b.none
cmp w1, #0x78
b.gt .Ltmp8
cmp w1, #0x2b
b.eq .Ltmp5  // b.none
cmp w1, #0x62
b.eq .Ltmp6  // b.none
b .Ltmp8
.Ltmp5:
and w1, w20, #0xffffffe3
orr w20, w1, #0x10
and w1, w19, #0xfffffffc
orr w19, w1, #0x2
b .Ltmp9
.Ltmp6:
orr w19, w19, #0x10000
b .Ltmp9
.Ltmp7:
orr w19, w19, #0x800
b .Ltmp9
.Ltmp8:
nop
.Ltmp9:
add x0, x0, #0x1
ldrb w1, [x0]
cmp w1, #0x0
b.ne .Ltmp4  // b.any
orr w1, w19, w21
ldr x0, [sp, #32]
str w1, [x0]
mov w0, w20
.Ltmp10:
ldr x21, [sp, #16]
ldp x19, x20, [sp], #48
ret