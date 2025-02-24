__rshift_D2A:
ldr w2, [x0, #20]
asr w3, w1, #5
cmp w2, w3
b.le .Ltmp3
add x6, x0, #0x18
sbfiz x5, x3, #2, #32
sxtw x8, w3
ands w1, w1, #0x1f
add x9, x6, w2, sxtw #2
sxtw x4, w2
add x3, x6, x5
b.eq .Ltmp5  // b.none
ldr w5, [x6, x5]
add x3, x3, #0x4
mov w10, #0x20 // #32
sub w10, w10, w1
lsr w5, w5, w1
cmp x9, x3
b.ls .Ltmp2  // b.plast
mov x7, x6
.Ltmp0:
ldr w2, [x3]
lsl w2, w2, w10
orr w2, w2, w5
str w2, [x7], #4
ldr w5, [x3], #4
lsr w5, w5, w1
cmp x9, x3
b.hi .Ltmp0  // b.pmore
sub x2, x4, x8
add x1, x6, #0x4
lsl x2, x2, #2
sub x3, x2, #0x8
mov x2, x1
add x1, x3, x1
str w5, [x2, x3]
cbz w5, .Ltmp7
.Ltmp1:
add x1, x1, #0x4
sub x1, x1, x6
asr x1, x1, #2
str w1, [x0, #20]
cbz w1, .Ltmp4
ret
.Ltmp2:
str w5, [x0, #24]
mov x1, x6
cbnz w5, .Ltmp1
nop
nop
nop
.Ltmp3:
str wzr, [x0, #20]
.Ltmp4:
str wzr, [x0, #24]
ret
.Ltmp5:
cmp x9, x3
b.ls .Ltmp3  // b.plast
sub x1, x4, x8
mov x2, #0x0 // #0
lsl x1, x1, #2
sub x1, x1, #0x1
lsr x7, x1, #2
.Ltmp6:
ldr w5, [x3, x2, lsl #2]
cmp x7, x2
str w5, [x6, x2, lsl #2]
add x2, x2, #0x1
b.ne .Ltmp6  // b.any
and x1, x1, #0xfffffffffffffffc
add x2, x6, #0x4
add x1, x1, x2
.Ltmp7:
sub x1, x1, x6
asr x1, x1, #2
str w1, [x0, #20]
cbz w1, .Ltmp4
ret
nop