strncpy:
orr x3, x1, x0
mov x4, x0
tst x3, #0x7
ccmp x2, #0x7, #0x0, eq // eq = none
b.ls .Ltmp1  // b.plast
b .Ltmp5
.Ltmp0:
ldrb w5, [x1], #1
sub x6, x2, #0x1
strb w5, [x3], #1
cbz w5, .Ltmp3
mov x4, x3
mov x2, x6
.Ltmp1:
mov x3, x4
cbnz x2, .Ltmp0
.Ltmp2:
ret
.Ltmp3:
add x4, x4, x2
cbz x6, .Ltmp2
.Ltmp4:
strb wzr, [x3], #1
cmp x3, x4
b.ne .Ltmp4  // b.any
ret
.Ltmp5:
mov x6, #0xfefefefefefefefe // #-72340172838076674
movk x6, #0xfeff
nop
.Ltmp6:
ldr x5, [x1]
add x3, x5, x6
bic x3, x3, x5
tst x3, #0x8080808080808080
b.ne .Ltmp1  // b.any
sub x2, x2, #0x8
str x5, [x4], #8
add x1, x1, #0x8
cmp x2, #0x7
b.hi .Ltmp6  // b.pmore
b .Ltmp1