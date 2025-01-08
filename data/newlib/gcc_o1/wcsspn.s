wcsspn:
ldr w4, [x0]
cbz w4, .Ltmp4
ldr w6, [x1]
cmp w6, #0x0
cset w7, eq // eq = none
mov x5, x0
b .Ltmp2
.Ltmp0:
mov w2, w6
.Ltmp1:
cbz w2, .Ltmp5
ldr w4, [x5, #4]!
cbz w4, .Ltmp5
.Ltmp2:
cmp w7, #0x0
ccmp w6, w4, #0x4, eq // eq = none
b.eq .Ltmp0  // b.none
mov x3, x1
.Ltmp3:
ldr w2, [x3, #4]!
cmp w2, #0x0
ccmp w2, w4, #0x4, ne // ne = any
b.ne .Ltmp3  // b.any
b .Ltmp1
.Ltmp4:
mov x5, x0
.Ltmp5:
sub x0, x5, x0
asr x0, x0, #2
ret