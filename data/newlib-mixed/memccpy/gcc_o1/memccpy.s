memccpy:
and w2, w2, #0xff
cmp x3, #0x7
b.ls .Ltmp0  // b.plast
orr x5, x1, x0
ands x5, x5, #0x7
b.eq .Ltmp2  // b.none
.Ltmp0:
add x4, x1, x3
.Ltmp1:
cmp x1, x4
b.eq .Ltmp5  // b.none
ldrb w3, [x1], #1
strb w3, [x0], #1
cmp w3, w2
b.ne .Ltmp1  // b.any
b .Ltmp6
.Ltmp2:
mov w4, #0x8 // #8
mov w6, w2
.Ltmp3:
add x5, x6, x5, lsl #8
subs w4, w4, #0x1
b.ne .Ltmp3  // b.any
mov x8, #0xfefefefefefefefe // #-72340172838076674
movk x8, #0xfeff
.Ltmp4:
ldr x6, [x1]
eor x4, x6, x5
add x7, x4, x8
bic x4, x7, x4
tst x4, #0x8080808080808080
b.ne .Ltmp0  // b.any
add x1, x1, #0x8
str x6, [x0], #8
sub x3, x3, #0x8
cmp x3, #0x7
b.hi .Ltmp4  // b.pmore
b .Ltmp0
.Ltmp5:
mov x0, #0x0 // #0
.Ltmp6:
ret
