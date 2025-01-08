__rshift_D2A:
asr w2, w1, #5
ldr w5, [x0, #20]
cmp w5, w2
b.le .Ltmp6
add x8, x0, #0x18
sxtw x6, w5
add x5, x8, w5, sxtw #2
sxtw x10, w2
sbfiz x2, x2, #2, #32
add x3, x8, x2
ands w1, w1, #0x1f
b.ne .Ltmp3  // b.any
cmp x5, x3
b.ls .Ltmp6  // b.plast
sub x4, x6, x10
lsl x4, x4, #2
sub x4, x4, #0x1
lsr x6, x4, #2
mov x1, #0x0 // #0
add x5, x0, #0x18
.Ltmp0:
ldr w2, [x3, x1, lsl #2]
str w2, [x5, x1, lsl #2]
cmp x1, x6
add x1, x1, #0x1
b.ne .Ltmp0  // b.any
add x1, x8, #0x4
and x4, x4, #0xfffffffffffffffc
add x1, x1, x4
.Ltmp1:
sub x1, x1, x8
asr x1, x1, #2
str w1, [x0, #20]
cbz w1, .Ltmp7
.Ltmp2:
ret
.Ltmp3:
mov w9, #0x20 // #32
sub w9, w9, w1
add x3, x3, #0x4
ldr w4, [x8, x2]
lsr w4, w4, w1
cmp x5, x3
b.ls .Ltmp8  // b.plast
mov x7, x8
.Ltmp4:
ldr w2, [x3]
lsl w2, w2, w9
orr w2, w2, w4
str w2, [x7], #4
ldr w4, [x3], #4
lsr w4, w4, w1
cmp x5, x3
b.hi .Ltmp4  // b.pmore
sub x2, x6, x10
lsl x2, x2, #2
sub x2, x2, #0x8
add x3, x8, #0x4
add x1, x2, x3
str w4, [x3, x2]
cbz w4, .Ltmp1
.Ltmp5:
add x1, x1, #0x4
b .Ltmp1
.Ltmp6:
str wzr, [x0, #20]
.Ltmp7:
str wzr, [x0, #24]
b .Ltmp2
.Ltmp8:
str w4, [x0, #24]
mov x1, x8
cbnz w4, .Ltmp5
str wzr, [x0, #20]
b .Ltmp7