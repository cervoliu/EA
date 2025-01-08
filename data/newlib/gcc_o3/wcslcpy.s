wcslcpy:
mov x3, x1
cbnz x2, .Ltmp1
b .Ltmp2
.Ltmp0:
ldr w4, [x3], #4
str w4, [x0], #4
cbz w4, .Ltmp3
.Ltmp1:
subs x2, x2, #0x1
b.ne .Ltmp0  // b.any
str wzr, [x0]
.Ltmp2:
ldr w0, [x3], #4
cbnz w0, .Ltmp2
.Ltmp3:
sub x0, x3, x1
asr x0, x0, #2
sub x0, x0, #0x1
ret