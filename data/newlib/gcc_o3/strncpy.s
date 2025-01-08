strncpy:
orr x3, x1, x0
mov x4, x0
tst x3, #0x7
ccmp x2, #0x7, #0x0, eq // eq = none
b.hi .Ltmp7  // b.pmore
.Ltmp0:
cbz x2, .Ltmp2
nop
nop
.Ltmp1:
ldrb w3, [x1], #1
sub x5, x2, #0x1
strb w3, [x4], #1
cbz w3, .Ltmp3
mov x2, x5
cbnz x2, .Ltmp1
.Ltmp2:
ret
.Ltmp3:
sub x2, x2, #0x2
cbz x5, .Ltmp2
cmp x2, #0xe
b.ls .Ltmp9  // b.plast
and x6, x5, #0xfffffffffffffff0
mov x1, x4
movi v31.4s, #0x0
add x3, x4, x6
nop
.Ltmp4:
str q31, [x1], #16
cmp x3, x1
b.ne .Ltmp4  // b.any
sub x2, x2, x6
mov x1, x2
cmp x5, x6
b.eq .Ltmp2  // b.none
.Ltmp5:
add x5, x2, #0x1
cmp x2, #0x6
b.ls .Ltmp6  // b.plast
and x2, x5, #0xfffffffffffffff8
str xzr, [x4, x6]
sub x1, x1, x2
add x3, x3, x2
tst x5, #0x7
b.eq .Ltmp2  // b.none
.Ltmp6:
strb wzr, [x3]
cbz x1, .Ltmp2
strb wzr, [x3, #1]
cmp x1, #0x1
b.eq .Ltmp2  // b.none
strb wzr, [x3, #2]
cmp x1, #0x2
b.eq .Ltmp2  // b.none
strb wzr, [x3, #3]
cmp x1, #0x3
b.eq .Ltmp2  // b.none
strb wzr, [x3, #4]
cmp x1, #0x4
b.eq .Ltmp2  // b.none
strb wzr, [x3, #5]
cmp x1, #0x5
b.eq .Ltmp2  // b.none
strb wzr, [x3, #6]
ret
.Ltmp7:
mov x6, #0xfefefefefefefefe // #-72340172838076674
movk x6, #0xfeff
nop
nop
nop
.Ltmp8:
ldr x5, [x1]
add x3, x5, x6
bic x3, x3, x5
tst x3, #0x8080808080808080
b.ne .Ltmp0  // b.any
sub x2, x2, #0x8
str x5, [x4], #8
add x1, x1, #0x8
cmp x2, #0x7
b.hi .Ltmp8  // b.pmore
b .Ltmp0
.Ltmp9:
mov x1, x2
mov x3, x4
mov x6, #0x0 // #0
b .Ltmp5