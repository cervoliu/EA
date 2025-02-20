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
sub x2, x2, #0x2
cbz x5, .Ltmp9
cmp x2, #0xe
b.ls .Ltmp10  // b.plast
and x6, x5, #0xfffffffffffffff0
mov x1, x0
movi v31.4s, #0x0
add x4, x0, x6
nop
nop
nop
.Ltmp5:
str q31, [x1], #16
cmp x4, x1
b.ne .Ltmp5  // b.any
sub x2, x2, x6
mov x1, x2
cmp x5, x6
b.eq .Ltmp8  // b.none
.Ltmp6:
add x7, x2, #0x1
cmp x2, #0x6
b.ls .Ltmp7  // b.plast
and x2, x7, #0xfffffffffffffff8
str xzr, [x0, x6]
sub x1, x1, x2
add x4, x4, x2
tst x7, #0x7
b.eq .Ltmp8  // b.none
.Ltmp7:
strb wzr, [x4]
cbz x1, .Ltmp8
strb wzr, [x4, #1]
cmp x1, #0x1
b.eq .Ltmp8  // b.none
strb wzr, [x4, #2]
cmp x1, #0x2
b.eq .Ltmp8  // b.none
strb wzr, [x4, #3]
cmp x1, #0x3
b.eq .Ltmp8  // b.none
strb wzr, [x4, #4]
cmp x1, #0x4
b.eq .Ltmp8  // b.none
strb wzr, [x4, #5]
cmp x1, #0x5
b.eq .Ltmp8  // b.none
strb wzr, [x4, #6]
.Ltmp8:
add x0, x0, x5
.Ltmp9:
cbz x3, .Ltmp2
mov x0, x3
b .Ltmp2
.Ltmp10:
mov x1, x2
mov x4, x0
mov x6, #0x0 // #0
b .Ltmp6