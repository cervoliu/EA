a64l:
.Ltmp0:
cbz x0, .Ltmp7
mov x8, x0
ldrb w9, [x8], #1
cmp w9, #0x0
csel x8, x0, x8, eq // eq = none
mov x9, x8
ldrb w10, [x9], #1
cmp w10, #0x0
csel x8, x8, x9, eq // eq = none
mov x9, x8
ldrb w10, [x9], #1
cmp w10, #0x0
csel x8, x8, x9, eq // eq = none
mov x9, x8
ldrb w10, [x9], #1
cmp w10, #0x0
csel x8, x8, x9, eq // eq = none
mov x9, x8
ldrb w10, [x9], #1
cmp w10, #0x0
csel x8, x8, x9, eq // eq = none
mov x9, x8
ldrb w10, [x9], #1
cmp w10, #0x0
csel x8, x8, x9, eq // eq = none
cmp x8, x0
b.ls .Ltmp5  // b.plast
mov x9, xzr
adrp x10, .Ltmp0
add x10, x10, #0x0
b .Ltmp3
.Ltmp1:
sub w11, w12, #0x3b
.Ltmp2:
lsl x9, x9, #6
cmp x8, x0
add x9, x9, w11, uxtw
b.ls .Ltmp6  // b.plast
.Ltmp3:
ldrb w12, [x8, #-1]!
sub w13, w12, #0x2f
cmp w13, #0x4b
b.hi .Ltmp4  // b.pmore
adr x14, .Ltmp1
ldrb w15, [x10, x13]
add x14, x14, x15, lsl #2
mov w11, #0x1 // #1
br x14
sub w11, w12, #0x35
b .Ltmp2
sub w11, w12, #0x2e
b .Ltmp2
.Ltmp4:
mov w11, wzr
b .Ltmp2
.Ltmp5:
mov x9, xzr
.Ltmp6:
mov x8, #0xffffffff00000000 // #-4294967296
tst x9, #0x80000000
add x8, x9, x8
csel x0, x9, x8, eq // eq = none
.Ltmp7:
ret
