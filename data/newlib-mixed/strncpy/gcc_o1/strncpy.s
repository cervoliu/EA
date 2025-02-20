strncpy:
orr x3, x1, x0
tst x3, #0x7
ccmp x2, #0x7, #0x0, eq // eq = none
mov x4, x0
b.hi .Ltmp1  // b.pmore
.Ltmp0:
cbz x2, .Ltmp5
sub x6, x2, #0x1
mov x3, x4
ldrb w5, [x1], #1
strb w5, [x3], #1
cbz w5, .Ltmp3
mov x4, x3
mov x2, x6
b .Ltmp0
.Ltmp1:
mov x6, #0xfefefefefefefefe // #-72340172838076674
movk x6, #0xfeff
.Ltmp2:
ldr x5, [x1]
add x3, x5, x6
bic x3, x3, x5
tst x3, #0x8080808080808080
b.ne .Ltmp0  // b.any
sub x2, x2, #0x8
add x1, x1, #0x8
str x5, [x4], #8
cmp x2, #0x7
b.hi .Ltmp2  // b.pmore
b .Ltmp0
.Ltmp3:
add x4, x4, x2
cbz x6, .Ltmp5
.Ltmp4:
strb wzr, [x3], #1
cmp x3, x4
b.ne .Ltmp4  // b.any
.Ltmp5:
ret
