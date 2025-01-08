__sccl:
ldrb w3, [x1]
mov x5, x0
cmp w3, #0x5e
b.eq .Ltmp7  // b.none
movi v31.2d, #0x0
add x0, x1, #0x1
mov w4, #0x0 // #0
.Ltmp0:
dup v31.16b, v31.b[0]
mov x1, x5
add x2, x5, #0x100
.Ltmp1:
str q31, [x1], #16
cmp x1, x2
b.ne .Ltmp1  // b.any
eor w2, w4, #0x1
cbz w3, .Ltmp5
.Ltmp2:
strb w2, [x5, w3, sxtw]
.Ltmp3:
mov x1, x0
ldrb w4, [x1], #1
cmp w4, #0x2d
b.eq .Ltmp9  // b.none
cmp w4, #0x5d
b.eq .Ltmp8  // b.none
cbz w4, .Ltmp6
.Ltmp4:
mov w3, w4
mov x0, x1
b .Ltmp2
.Ltmp5:
sub x0, x0, #0x1
.Ltmp6:
ret
.Ltmp7:
movi v31.2s, #0x1
ldrb w3, [x1, #1]
add x0, x1, #0x2
fmov w4, s31
b .Ltmp0
.Ltmp8:
mov x0, x1
ret
.Ltmp9:
ldrb w6, [x0, #1]
cmp w6, #0x5d
ccmp w3, w6, #0x0, ne // ne = any
b.gt .Ltmp4
add x0, x0, #0x2
sxtw x1, w3
add x4, x5, #0x1
.Ltmp10:
strb w2, [x4, x1]
add x1, x1, #0x1
cmp w6, w1
b.gt .Ltmp10
sub w1, w6, w3
cmp w3, w6
sub w1, w1, #0x1
add w3, w3, #0x1
csel w1, w1, wzr, lt // lt = tstop
add w3, w1, w3
b .Ltmp3