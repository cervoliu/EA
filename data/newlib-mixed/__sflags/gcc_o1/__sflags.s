__sflags:
ldrb w3, [x1]
cmp w3, #0x72
b.eq .Ltmp5  // b.none
cmp w3, #0x77
b.eq .Ltmp6  // b.none
cmp w3, #0x61
b.eq .Ltmp10  // b.none
mov w1, #0x16 // #22
str w1, [x0]
mov w0, #0x0 // #0
b .Ltmp9
.Ltmp0:
and w0, w0, #0xffffffe3
orr w0, w0, #0x10
and w3, w3, #0xfffffffc
orr w3, w3, #0x2
.Ltmp1:
ldrb w1, [x4, #1]!
cbz w1, .Ltmp8
.Ltmp2:
cmp w1, #0x62
b.eq .Ltmp3  // b.none
cmp w1, #0x78
b.eq .Ltmp4  // b.none
cmp w1, #0x2b
b.ne .Ltmp1  // b.any
b .Ltmp0
.Ltmp3:
orr w3, w3, #0x10000
b .Ltmp1
.Ltmp4:
orr w3, w3, #0x800
b .Ltmp1
.Ltmp5:
mov w5, #0x0 // #0
mov w3, #0x0 // #0
mov w0, #0x4 // #4
b .Ltmp7
.Ltmp6:
mov w5, #0x600 // #1536
mov w3, #0x1 // #1
mov w0, #0x8 // #8
.Ltmp7:
add x4, x1, #0x1
ldrb w1, [x1, #1]
cbnz w1, .Ltmp2
.Ltmp8:
orr w1, w5, w3
str w1, [x2]
.Ltmp9:
ret
.Ltmp10:
mov w5, #0x208 // #520
mov w3, #0x1 // #1
mov w0, #0x108 // #264
b .Ltmp7