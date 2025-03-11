strncat:
mov x8, x0
tst x0, #0x7
b.ne .Ltmp1  // b.any
mov x9, #0xfefefefefefefefe // #-72340172838076674
sub x8, x0, #0x8
movk x9, #0xfeff
.Ltmp0:
ldr x10, [x8, #8]!
add x11, x10, x9
bic x10, x11, x10
tst x10, #0x8080808080808080
b.eq .Ltmp0  // b.none
.Ltmp1:
sub x8, x8, #0x1
.Ltmp2:
ldrb w9, [x8, #1]!
cbnz w9, .Ltmp2
cbz x2, .Ltmp4
mov x9, xzr
.Ltmp3:
ldrb w10, [x1, x9]
strb w10, [x8, x9]
cbz w10, .Ltmp4
add x9, x9, #0x1
cmp x2, x9
b.ne .Ltmp3  // b.any
strb wzr, [x8, x9]
.Ltmp4:
ret
