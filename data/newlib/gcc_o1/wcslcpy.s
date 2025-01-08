wcslcpy:
mov x3, x1
cbz x2, .Ltmp2
.Ltmp0:
subs x2, x2, #0x1
b.eq .Ltmp1  // b.none
ldr w4, [x3], #4
str w4, [x0], #4
cbnz w4, .Ltmp0
b .Ltmp3
.Ltmp1:
str wzr, [x0]
.Ltmp2:
ldr w0, [x3], #4
cbnz w0, .Ltmp2
.Ltmp3:
sub x0, x3, x1
asr x0, x0, #2
sub x0, x0, #0x1
ret