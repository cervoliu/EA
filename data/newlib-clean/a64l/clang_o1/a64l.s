a64l:
.Ltmp0:
cbz x0, .Ltmp8
mov w9, #0x6 // #6
mov x8, x0
.Ltmp1:
mov x10, x8
ldrb w11, [x10], #1
cmp w11, #0x0
csel x8, x8, x10, eq // eq = none
subs w9, w9, #0x1
b.ne .Ltmp1  // b.any
cmp x8, x0
b.ls .Ltmp6  // b.plast
mov x9, xzr
adrp x10, .Ltmp0
add x10, x10, #0x0
b .Ltmp4
.Ltmp2:
sub w11, w12, #0x3b
.Ltmp3:
lsl x9, x9, #6
cmp x8, x0
add x9, x9, w11, sxtw
b.ls .Ltmp7  // b.plast
.Ltmp4:
ldrb w12, [x8, #-1]!
sub w13, w12, #0x2f
cmp w13, #0x4b
b.hi .Ltmp5  // b.pmore
adr x14, .Ltmp2
ldrb w15, [x10, x13]
add x14, x14, x15, lsl #2
mov w11, #0x1 // #1
br x14
sub w11, w12, #0x35
b .Ltmp3
sub w11, w12, #0x2e
b .Ltmp3
.Ltmp5:
mov w11, wzr
b .Ltmp3
.Ltmp6:
mov x9, xzr
.Ltmp7:
mov x8, #0xffffffff00000000 // #-4294967296
tst x9, #0x80000000
add x8, x9, x8
csel x0, x9, x8, eq // eq = none
.Ltmp8:
ret
