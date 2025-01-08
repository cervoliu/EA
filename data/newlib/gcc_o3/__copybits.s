__copybits:
sub w1, w1, #0x1
ldrsw x6, [x2, #20]
add x3, x2, #0x18
asr w1, w1, #5
add w1, w1, #0x1
add x6, x3, x6, lsl #2
add x4, x0, w1, sxtw #2
cmp x3, x6
b.cs .Ltmp2  // b.hs, b.nlast
sub x5, x6, x2
sub x5, x5, #0x19
cmp x5, #0x17
b.ls .Ltmp6  // b.plast
add x2, x2, #0x1c
sub x2, x0, x2
cmp x2, #0x8
b.ls .Ltmp6  // b.plast
lsr x5, x5, #2
mov x1, #0x0 // #0
add x7, x5, #0x1
lsr x2, x7, #2
lsl x2, x2, #4
nop
nop
.Ltmp0:
ldr q31, [x3, x1]
str q31, [x0, x1]
add x1, x1, #0x10
cmp x2, x1
b.ne .Ltmp0  // b.any
and x1, x7, #0xfffffffffffffffc
lsl x8, x1, #2
add x2, x3, x1, lsl #2
add x1, x0, x1, lsl #2
tst x7, #0x3
b.eq .Ltmp1  // b.none
ldr w7, [x3, x8]
add x3, x2, #0x4
str w7, [x0, x8]
cmp x6, x3
b.ls .Ltmp1  // b.plast
ldr w7, [x2, #4]
add x3, x2, #0x8
str w7, [x1, #4]
cmp x6, x3
b.ls .Ltmp1  // b.plast
ldr w2, [x2, #8]
str w2, [x1, #8]
.Ltmp1:
add x0, x0, #0x4
add x0, x0, x5, lsl #2
.Ltmp2:
cmp x4, x0
b.ls .Ltmp5  // b.plast
sub x2, x4, #0x1
mov x1, x0
sub x2, x2, x0
lsr x3, x2, #2
add x3, x3, #0x1
cmp x2, #0xb
b.ls .Ltmp4  // b.plast
movi v31.4s, #0x0
lsr x2, x3, #2
add x2, x0, x2, lsl #4
nop
nop
nop
.Ltmp3:
str q31, [x1], #16
cmp x2, x1
b.ne .Ltmp3  // b.any
tst x3, #0x3
b.eq .Ltmp5  // b.none
and x3, x3, #0xfffffffffffffffc
add x0, x0, x3, lsl #2
.Ltmp4:
mov x1, x0
str wzr, [x1], #4
cmp x4, x1
b.ls .Ltmp5  // b.plast
add x1, x0, #0x8
str wzr, [x0, #4]
cmp x4, x1
b.ls .Ltmp5  // b.plast
str wzr, [x0, #8]
.Ltmp5:
ret
.Ltmp6:
lsr x5, x5, #2
mov x1, #0x0 // #0
.Ltmp7:
ldr w6, [x3, x1, lsl #2]
cmp x5, x1
str w6, [x0, x1, lsl #2]
add x1, x1, #0x1
b.ne .Ltmp7  // b.any
b .Ltmp1