memccpy:
and w2, w2, #0xff
cmp x3, #0x7
b.ls .Ltmp0  // b.plast
orr x5, x1, x0
ands x5, x5, #0x7
b.eq .Ltmp4  // b.none
.Ltmp0:
add x4, x1, x3
b .Ltmp2
.Ltmp1:
ldrb w3, [x1], #1
strb w3, [x0], #1
cmp w3, w2
b.eq .Ltmp3  // b.none
.Ltmp2:
cmp x1, x4
b.ne .Ltmp1  // b.any
mov x0, #0x0 // #0
.Ltmp3:
ret
.Ltmp4:
mov w6, w2
mov w4, #0x8 // #8
.Ltmp5:
add x5, x6, x5, lsl #8
subs w4, w4, #0x1
b.ne .Ltmp5  // b.any
mov x8, #0xfefefefefefefefe // #-72340172838076674
movk x8, #0xfeff
nop
.Ltmp6:
ldr x6, [x1]
eor x4, x6, x5
add x7, x4, x8
bic x4, x7, x4
tst x4, #0x8080808080808080
b.ne .Ltmp0  // b.any
sub x3, x3, #0x8
str x6, [x0], #8
add x1, x1, #0x8
cmp x3, #0x7
b.hi .Ltmp6  // b.pmore
b .Ltmp0