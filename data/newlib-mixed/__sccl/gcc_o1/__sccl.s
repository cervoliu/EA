__sccl:
mov x5, x0
ldrb w4, [x1]
cmp w4, #0x5e
b.eq .Ltmp5  // b.none
add x0, x1, #0x1
mov w2, #0x0 // #0
.Ltmp0:
mov x1, x5
add x3, x5, #0x100
.Ltmp1:
strb w2, [x1], #1
cmp x1, x3
b.ne .Ltmp1  // b.any
eor w1, w2, #0x1
and w1, w1, #0xff
cbz w4, .Ltmp6
.Ltmp2:
strb w1, [x5, w4, sxtw]
.Ltmp3:
mov x2, x0
ldrb w3, [x2], #1
cmp w3, #0x2d
b.eq .Ltmp9  // b.none
cmp w3, #0x5d
b.eq .Ltmp11  // b.none
cbz w3, .Ltmp7
mov w4, w3
.Ltmp4:
mov x0, x2
b .Ltmp2
.Ltmp5:
add x0, x1, #0x2
ldrb w4, [x1, #1]
mov w2, #0x1 // #1
b .Ltmp0
.Ltmp6:
sub x0, x0, #0x1
.Ltmp7:
ret
.Ltmp8:
mov w4, #0x2d // #45
b .Ltmp4
.Ltmp9:
ldrb w3, [x0, #1]
cmp w3, #0x5d
ccmp w4, w3, #0x0, ne // ne = any
b.gt .Ltmp8
add x0, x0, #0x2
sxtw x2, w4
add x6, x5, #0x1
.Ltmp10:
strb w1, [x6, x2]
add x2, x2, #0x1
cmp w3, w2
b.gt .Ltmp10
sub w2, w3, w4
sub w2, w2, #0x1
cmp w4, w3
csel w2, w2, wzr, lt // lt = tstop
add w4, w4, #0x1
add w4, w2, w4
b .Ltmp3
.Ltmp11:
mov x0, x2
b .Ltmp7