strncpy:
cmp x2, #0x8
b.cc .Ltmp1  // b.lo, b.ul, b.last
orr w8, w1, w0
and x8, x8, #0x7
cbnz x8, .Ltmp7
mov x9, #0xfefefefefefefefe // #-72340172838076674
mov x8, x0
movk x9, #0xfeff
.Ltmp0:
ldr x10, [x1]
add x11, x10, x9
bic x11, x11, x10
tst x11, #0x8080808080808080
b.ne .Ltmp2  // b.any
sub x2, x2, #0x8
add x1, x1, #0x8
cmp x2, #0x7
str x10, [x8], #8
b.hi .Ltmp0  // b.pmore
b .Ltmp2
.Ltmp1:
mov x8, x0
.Ltmp2:
cbz x2, .Ltmp8
.Ltmp3:
ldrb w10, [x1], #1
sub x9, x2, #0x1
strb w10, [x8], #1
cbz w10, .Ltmp4
cmp x2, #0x1
mov x2, x9
b.ne .Ltmp3  // b.any
.Ltmp4:
cbz x9, .Ltmp6
.Ltmp5:
subs x9, x9, #0x1
strb wzr, [x8], #1
b.ne .Ltmp5  // b.any
.Ltmp6:
ret
.Ltmp7:
mov x8, x0
cbnz x2, .Ltmp3
.Ltmp8:
mov x9, xzr
cbnz x9, .Ltmp5
b .Ltmp6