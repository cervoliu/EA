strncmp:
bti c
cbz x2, .Ltmp13
eor x8, x0, x1
mov x11, #0x101010101010101 // #72340172838076673
tst x8, #0x7
and x13, x0, #0x7
b.ne .Ltmp5  // b.any
cbnz x13, .Ltmp4
.Ltmp0:
ldr x3, [x0], #8
ldr x4, [x1], #8
.Ltmp1:
subs x2, x2, #0x8
sub x8, x3, x11
orr x9, x3, #0x7f7f7f7f7f7f7f7f
eor x6, x3, x4
csinv x14, x6, xzr, hi // hi = pmore
bics x5, x8, x9
ccmp x14, #0x0, #0x0, eq // eq = none
b.eq .Ltmp0  // b.none
.Ltmp2:
orr x7, x6, x5
add x2, x2, #0x8
.Ltmp3:
rev x7, x7
rev x3, x3
clz x12, x7
rev x4, x4
lsl x3, x3, x12
cmp x2, x12, lsr #3
lsl x4, x4, x12
lsr x3, x3, #56
sub x0, x3, x4, lsr #56
csel x0, x0, xzr, hi // hi = pmore
ret
.Ltmp4:
and x0, x0, #0xfffffffffffffff8
and x1, x1, #0xfffffffffffffff8
ldr x3, [x0], #8
neg x10, x13, lsl #3
ldr x4, [x1], #8
mov x9, #0xffffffffffffffff // #-1
lsr x9, x9, x10
adds x2, x2, x13
csinv x2, x2, xzr, cc // cc = lo, ul, last
orr x3, x3, x9
orr x4, x4, x9
b .Ltmp1
nop
.Ltmp5:
cmp x2, #0x10
b.cs .Ltmp8  // b.hs, b.nlast
.Ltmp6:
ldrb w3, [x0], #1
ldrb w4, [x1], #1
subs x2, x2, #0x1
ccmp w3, #0x1, #0x0, hi // hi = pmore
ccmp w3, w4, #0x0, cs // cs = hs, nlast
b.eq .Ltmp6  // b.none
.Ltmp7:
sub x0, x3, x4
ret
.Ltmp8:
cbz x13, .Ltmp10
neg x13, x13
and x13, x13, #0x7
sub x2, x2, x13
.Ltmp9:
ldrb w3, [x0], #1
ldrb w4, [x1], #1
cmp w3, #0x1
ccmp w3, w4, #0x0, cs // cs = hs, nlast
b.ne .Ltmp7  // b.any
subs x13, x13, #0x1
b.hi .Ltmp9  // b.pmore
.Ltmp10:
lsl x12, x1, #3
and x1, x1, #0xfffffffffffffff0
mov x13, #0xffffffffffffffff // #-1
neg x15, x12
ldr x3, [x0], #8
ldp x8, x9, [x1], #16
lsl x13, x13, x15
and x15, x15, #0x3f
tbnz w12, #6, .Ltmp12
.Ltmp11:
lsr x4, x8, x12
lsl x8, x9, x15
subs x2, x2, #0x8
orr x4, x4, x8
sub x5, x3, x11
eor x6, x3, x4
orr x10, x3, #0x7f7f7f7f7f7f7f7f
csinv x14, x6, xzr, hi // hi = pmore
bic x5, x5, x10
orr x10, x14, x5
cbnz x10, .Ltmp2
ldr x3, [x0], #8
.Ltmp12:
lsr x4, x9, x12
sub x5, x3, x11
orr x10, x3, #0x7f7f7f7f7f7f7f7f
eor x6, x4, x3
bic x5, x5, x10
cmp x2, x15, lsr #3
orr x7, x6, x5
bic x7, x7, x13
csinv x10, x7, xzr, hi // hi = pmore
cbnz x10, .Ltmp3
ldp x8, x9, [x1], #16
cmp x2, #0x8
lsl x4, x8, x15
eor x6, x4, x3
orr x7, x6, x5
and x7, x7, x13
csinv x10, x7, xzr, hi // hi = pmore
cbnz x10, .Ltmp3
ldr x3, [x0], #8
sub x2, x2, #0x8
b .Ltmp11
.Ltmp13:
mov x0, #0x0 // #0
ret