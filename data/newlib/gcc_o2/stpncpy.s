stpncpy:
mov x3, x0
orr x0, x1, x0
mov x5, #0xfefefefefefefefe // #-72340172838076674
tst x0, #0x7
movk x5, #0xfeff
ccmp x2, #0x7, #0x0, eq // eq = none
b.ls .Ltmp1  // b.plast
b .Ltmp3
.Ltmp0:
ldrb w4, [x1], #1
sub x5, x2, #0x1
strb w4, [x0], #1
cbz w4, .Ltmp4
mov x2, x5
mov x3, x0
.Ltmp1:
mov x0, x3
cbnz x2, .Ltmp0
mov x0, x3
.Ltmp2:
ret
.Ltmp3:
ldr x4, [x1]
add x0, x4, x5
bic x0, x0, x4
tst x0, #0x8080808080808080
b.ne .Ltmp1  // b.any
sub x2, x2, #0x8
str x4, [x3], #8
add x1, x1, #0x8
cmp x2, #0x7
b.hi .Ltmp3  // b.pmore
b .Ltmp1
.Ltmp4:
cbz x5, .Ltmp6
add x2, x3, x2
mov x1, x0
.Ltmp5:
strb wzr, [x1], #1
cmp x1, x2
b.ne .Ltmp5  // b.any
add x0, x0, x5
.Ltmp6:
cbz x3, .Ltmp2
mov x0, x3
b .Ltmp2