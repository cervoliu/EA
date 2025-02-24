__rshift_D2A:
ldr w3, [x0, #20]
asr w2, w1, #5
cmp w3, w2
b.le .Ltmp3
sbfiz x6, x3, #2, #32
add x7, x0, #0x18
sbfiz x5, x2, #2, #32
ands w1, w1, #0x1f
add x9, x7, x6
add x3, x7, x5
b.eq .Ltmp5  // b.none
ldr w4, [x7, x5]
add x3, x3, #0x4
mov w10, #0x20 // #32
sub w10, w10, w1
lsr w4, w4, w1
cmp x9, x3
b.ls .Ltmp2  // b.plast
mov x8, x7
.Ltmp0:
ldr w2, [x3]
lsl w2, w2, w10
orr w2, w2, w4
str w2, [x8], #4
ldr w4, [x3], #4
lsr w4, w4, w1
cmp x9, x3
b.hi .Ltmp0  // b.pmore
sub x3, x6, x5
add x2, x7, #0x4
sub x3, x3, #0x8
add x1, x3, x2
str w4, [x2, x3]
cbnz w4, .Ltmp8
sub x1, x1, x7
asr x1, x1, #2
str w1, [x0, #20]
cbz w1, .Ltmp4
.Ltmp1:
ret
.Ltmp2:
str w4, [x0, #24]
mov x1, x7
cbnz w4, .Ltmp8
.Ltmp3:
str wzr, [x0, #20]
.Ltmp4:
str wzr, [x0, #24]
ret
.Ltmp5:
cmp x9, x3
b.ls .Ltmp3  // b.plast
sub x6, x6, x5
sub x6, x6, #0x1
cmp x6, #0x17
b.ls .Ltmp9  // b.plast
mov x1, #0xfffffffffffffffc // #-4
sub x1, x1, x5
cmp x1, #0x8
b.ls .Ltmp9  // b.plast
lsr x4, x6, #2
add x2, x5, #0x18
add x6, x4, #0x1
add x2, x0, x2
mov x1, #0x0 // #0
lsr x5, x6, #2
lsl x5, x5, #4
nop
nop
nop
.Ltmp6:
ldr q31, [x2, x1]
str q31, [x7, x1]
add x1, x1, #0x10
cmp x1, x5
b.ne .Ltmp6  // b.any
and x1, x6, #0xfffffffffffffffc
lsl x5, x1, #2
add x8, x7, x1, lsl #2
add x1, x3, x1, lsl #2
tst x6, #0x3
b.eq .Ltmp7  // b.none
ldr w3, [x3, x5]
add x2, x1, #0x4
str w3, [x7, x5]
cmp x9, x2
b.ls .Ltmp7  // b.plast
ldr w3, [x1, #4]
add x2, x1, #0x8
str w3, [x8, #4]
cmp x9, x2
b.ls .Ltmp7  // b.plast
ldr w1, [x1, #8]
str w1, [x8, #8]
.Ltmp7:
add x1, x7, #0x4
add x1, x1, x4, lsl #2
sub x1, x1, x7
asr x1, x1, #2
str w1, [x0, #20]
cbnz w1, .Ltmp1
b .Ltmp4
.Ltmp8:
add x1, x1, #0x4
sub x1, x1, x7
asr x1, x1, #2
str w1, [x0, #20]
cbnz w1, .Ltmp1
b .Ltmp4
.Ltmp9:
lsr x4, x6, #2
mov x1, #0x0 // #0
nop
nop
.Ltmp10:
ldr w5, [x3, x1, lsl #2]
cmp x4, x1
str w5, [x7, x1, lsl #2]
add x1, x1, #0x1
b.ne .Ltmp10  // b.any
b .Ltmp7
nop
nop