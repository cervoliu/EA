__sflags:
ldrb w3, [x1]
mov x4, x0
cmp w3, #0x72
b.eq .Ltmp9  // b.none
cmp w3, #0x77
b.eq .Ltmp0  // b.none
cmp w3, #0x61
b.eq .Ltmp8  // b.none
mov w1, #0x16 // #22
mov w0, #0x0 // #0
str w1, [x4]
ret
.Ltmp0:
mov w5, #0x601 // #1537
mov w7, #0x600 // #1536
mov w4, #0x1 // #1
mov w0, #0x8 // #8
.Ltmp1:
ldrb w3, [x1, #1]
add x1, x1, #0x1
cbnz w3, .Ltmp4
b .Ltmp6
.Ltmp2:
and w6, w0, #0xffffffe3
and w5, w4, #0xfffffffc
cmp w3, #0x2b
b.ne .Ltmp3  // b.any
orr w0, w6, #0x10
orr w4, w5, #0x2
.Ltmp3:
ldrb w3, [x1, #1]!
cbz w3, .Ltmp5
.Ltmp4:
cmp w3, #0x62
b.eq .Ltmp7  // b.none
cmp w3, #0x78
b.ne .Ltmp2  // b.any
ldrb w3, [x1, #1]!
orr w4, w4, #0x800
cbnz w3, .Ltmp4
.Ltmp5:
orr w5, w7, w4
.Ltmp6:
str w5, [x2]
ret
.Ltmp7:
orr w4, w4, #0x10000
b .Ltmp3
.Ltmp8:
mov w5, #0x209 // #521
mov w7, #0x208 // #520
mov w4, #0x1 // #1
mov w0, #0x108 // #264
b .Ltmp1
.Ltmp9:
mov w5, #0x0 // #0
mov w7, #0x0 // #0
mov w4, #0x0 // #0
mov w0, #0x4 // #4
b .Ltmp1