__copybits:
sub w1, w1, #0x1
ldrsw x4, [x2, #20]
add x5, x2, #0x18
asr w1, w1, #5
add w1, w1, #0x1
add x3, x0, w1, sxtw #2
add x1, x5, x4, lsl #2
cmp x5, x1
b.cs .Ltmp2  // b.hs, b.nlast
sub x6, x1, x2
mov x1, #0x0 // #0
sub x6, x6, #0x19
lsr x7, x6, #2
nop
nop
.Ltmp0:
ldr w4, [x5, x1, lsl #2]
cmp x1, x7
str w4, [x0, x1, lsl #2]
add x1, x1, #0x1
b.ne .Ltmp0  // b.any
and x6, x6, #0xfffffffffffffffc
add x0, x0, #0x4
add x0, x6, x0
cmp x3, x0
b.ls .Ltmp3  // b.plast
.Ltmp1:
str wzr, [x0], #4
.Ltmp2:
cmp x3, x0
b.hi .Ltmp1  // b.pmore
.Ltmp3:
ret
nop
nop