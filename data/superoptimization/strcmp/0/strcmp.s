strcmp:
sub x10, x1, x0
mov x8, #0x101010101010101 // #72340172838076673
and x6, x0, #0x7
tst x10, #0x7
b.ne .Ltmp4  // b.any
cbnz x6, .Ltmp3
nop
.Ltmp0:
ldr x3, [x0, x10]
ldr x2, [x0], #8
.Ltmp1:
sub x4, x2, x8
orr x6, x2, #0x7f7f7f7f7f7f7f7f
bics x4, x4, x6
ccmp x2, x3, #0x0, eq // eq = none
b.eq .Ltmp0  // b.none
eor x5, x2, x3
orr x6, x5, x4
.Ltmp2:
rev x6, x6
rev x2, x2
rev x3, x3
clz x9, x6
lsl x2, x2, x9
lsl x3, x3, x9
lsr x2, x2, #56
sub x0, x2, x3, lsr #56
ret
nop
nop
.Ltmp3:
and x0, x0, #0xfffffffffffffff8
ldr x3, [x0, x10]
ldr x2, [x0], #8
neg x9, x1, lsl #3
mov x6, #0xffffffffffffffff // #-1
lsr x6, x6, x9
orr x2, x2, x6
orr x3, x3, x6
b .Ltmp1
.Ltmp4:
cbz x6, .Ltmp6
.Ltmp5:
ldrb w2, [x0], #1
ldrb w3, [x1], #1
cmp w2, #0x0
ccmp w2, w3, #0x0, ne // ne = any
b.ne .Ltmp9  // b.any
tst x0, #0x7
b.ne .Ltmp5  // b.any
.Ltmp6:
neg x9, x1, lsl #3
and x1, x1, #0xfffffffffffffff8
ldr x7, [x1], #8
lsr x6, x8, x9
orr x7, x7, x6
sub x4, x7, x8
orr x6, x7, #0x7f7f7f7f7f7f7f7f
bics x4, x4, x6
b.ne .Ltmp8  // b.any
sub x5, x1, x0
nop
.Ltmp7:
ldr x7, [x0, x5]
ldr x3, [x0, x10]
sub x4, x7, x8
orr x6, x7, #0x7f7f7f7f7f7f7f7f
ldr x2, [x0], #8
bics x4, x4, x6
ccmp x2, x3, #0x0, eq // eq = none
b.eq .Ltmp7  // b.none
lsl x6, x4, x9
eor x5, x2, x3
orr x6, x5, x6
cbnz x6, .Ltmp2
.Ltmp8:
ldr x2, [x0]
neg x9, x9
lsr x3, x7, x9
lsr x4, x4, x9
eor x5, x2, x3
orr x6, x5, x4
b .Ltmp2
.Ltmp9:
sub x0, x2, x3
ret