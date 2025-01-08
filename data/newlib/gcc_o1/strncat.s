strncat:
mov x3, x0
tst x0, #0x7
b.ne .Ltmp1  // b.any
ldr x3, [x0]
mov x4, #0xfefefefefefefefe // #-72340172838076674
movk x4, #0xfeff
add x4, x3, x4
bic x4, x4, x3
mov x3, x0
mov x6, #0xfefefefefefefefe // #-72340172838076674
movk x6, #0xfeff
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
cbz x2, .Ltmp5
add x4, x3, x2
.Ltmp4:
ldrb w2, [x1], #1
strb w2, [x3], #1
cbz w2, .Ltmp5
cmp x4, x3
b.ne .Ltmp4  // b.any
strb wzr, [x3]
.Ltmp5:
ret
