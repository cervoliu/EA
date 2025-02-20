memccpy:
and w2, w2, #0xff
cmp x3, #0x7
b.ls .Ltmp1  // b.plast
orr x4, x1, x0
tst x4, #0x7
b.ne .Ltmp1  // b.any
mov w6, #0x101 // #257
mov w4, w2
mov x8, #0xfefefefefefefefe // #-72340172838076674
umull x6, w2, w6
movk x8, #0xfeff
add x6, x4, x6, lsl #8
add x6, x4, x6, lsl #8
add x6, x4, x6, lsl #8
add x6, x4, x6, lsl #8
add x6, x4, x6, lsl #8
add x6, x4, x6, lsl #8
.Ltmp0:
ldr x5, [x1]
eor x4, x5, x6
add x7, x4, x8
bic x4, x7, x4
tst x4, #0x8080808080808080
b.ne .Ltmp1  // b.any
sub x3, x3, #0x8
str x5, [x0], #8
add x1, x1, #0x8
cmp x3, #0x7
b.hi .Ltmp0  // b.pmore
.Ltmp1:
add x4, x1, x3
b .Ltmp3
.Ltmp2:
ldrb w3, [x1], #1
strb w3, [x0], #1
cmp w3, w2
b.eq .Ltmp4  // b.none
.Ltmp3:
cmp x1, x4
b.ne .Ltmp2  // b.any
mov x0, #0x0 // #0
.Ltmp4:
ret
