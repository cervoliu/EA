stpncpy:
orr x3, x1, x0
tst x3, #0x7
ccmp x2, #0x7, #0x0, eq // eq = none
mov x5, #0xfefefefefefefefe // #-72340172838076674
movk x5, #0xfeff
b.hi .Ltmp1  // b.pmore
.Ltmp0:
cbz x2, .Ltmp2
sub x5, x2, #0x1
mov x3, x0
ldrb w4, [x1], #1
strb w4, [x3], #1
cbz w4, .Ltmp3
mov x2, x5
mov x0, x3
b .Ltmp0
.Ltmp1:
ldr x4, [x1]
add x3, x4, x5
bic x3, x3, x4
tst x3, #0x8080808080808080
b.ne .Ltmp0  // b.any
sub x2, x2, #0x8
add x1, x1, #0x8
str x4, [x0], #8
cmp x2, #0x7
b.hi .Ltmp1  // b.pmore
b .Ltmp0
.Ltmp2:
mov x1, #0x0 // #0
b .Ltmp5
.Ltmp3:
cbz x5, .Ltmp6
add x2, x0, x2
mov x1, x3
.Ltmp4:
strb wzr, [x1], #1
cmp x1, x2
b.ne .Ltmp4  // b.any
mov x1, x0
add x0, x3, x5
.Ltmp5:
cmp x1, #0x0
csel x0, x1, x0, ne // ne = any
ret
.Ltmp6:
mov x1, x0
mov x0, x3
b .Ltmp5