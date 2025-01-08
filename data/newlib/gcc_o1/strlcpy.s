strlcpy:
mov x3, x1
cbz x2, .Ltmp2
.Ltmp0:
subs x2, x2, #0x1
b.eq .Ltmp1  // b.none
ldrb w4, [x3], #1
strb w4, [x0], #1
cbnz w4, .Ltmp0
b .Ltmp3
.Ltmp1:
strb wzr, [x0]
.Ltmp2:
ldrb w0, [x3], #1
cbnz w0, .Ltmp2
.Ltmp3:
sub x0, x3, x1
sub x0, x0, #0x1
ret