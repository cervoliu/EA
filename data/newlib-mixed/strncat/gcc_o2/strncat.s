strncat:
mov x3, x0
tst x0, #0x7
b.ne .Ltmp1  // b.any
ldr x4, [x0]
mov x6, #0xfefefefefefefefe // #-72340172838076674
movk x6, #0xfeff
add x5, x4, x6
bic x4, x5, x4
tst x4, #0x8080808080808080
b.ne .Ltmp1  // b.any
.Ltmp0:
ldr x4, [x3, #8]!
add x5, x4, x6
bic x4, x5, x4
tst x4, #0x8080808080808080
b.eq .Ltmp0  // b.none
.Ltmp1:
ldrb w4, [x3]
cbz w4, .Ltmp3
.Ltmp2:
ldrb w4, [x3, #1]!
cbnz w4, .Ltmp2
.Ltmp3:
add x4, x3, x2
cbz x2, .Ltmp5
nop
nop
nop
.Ltmp4:
ldrb w2, [x1]
add x1, x1, #0x1
strb w2, [x3], #1
cbz w2, .Ltmp5
cmp x4, x3
b.ne .Ltmp4  // b.any
strb wzr, [x4]
.Ltmp5:
ret
