strlcpy:
mov x3, x1
cbnz x2, .Ltmp1
b .Ltmp2
.Ltmp0:
ldrb w4, [x3], #1
strb w4, [x0], #1
cbz w4, .Ltmp3
.Ltmp1:
subs x2, x2, #0x1
b.ne .Ltmp0  // b.any
strb wzr, [x0]
.Ltmp2:
ldrb w0, [x3], #1
cbnz w0, .Ltmp2
.Ltmp3:
sub x0, x3, x1
sub x0, x0, #0x1
ret