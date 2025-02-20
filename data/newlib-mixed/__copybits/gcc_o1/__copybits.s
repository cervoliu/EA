__copybits:
sub w3, w1, #0x1
asr w3, w3, #5
add w3, w3, #0x1
add x3, x0, w3, sxtw #2
add x4, x2, #0x18
ldrsw x1, [x2, #20]
add x1, x4, x1, lsl #2
cmp x4, x1
b.cs .Ltmp1  // b.hs, b.nlast
sub x1, x1, x2
sub x5, x1, #0x19
lsr x6, x5, #2
mov x1, #0x0 // #0
.Ltmp0:
ldr w2, [x4, x1, lsl #2]
str w2, [x0, x1, lsl #2]
cmp x1, x6
add x1, x1, #0x1
b.ne .Ltmp0  // b.any
and x5, x5, #0xfffffffffffffffc
add x0, x0, #0x4
add x0, x5, x0
.Ltmp1:
cmp x3, x0
b.ls .Ltmp3  // b.plast
.Ltmp2:
str wzr, [x0], #4
cmp x3, x0
b.hi .Ltmp2  // b.pmore
.Ltmp3:
ret
