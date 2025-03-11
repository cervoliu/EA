wcslcpy:
mov x8, x1
cbz x2, .Ltmp2
sub x9, x2, #0x1
mov x8, x1
.Ltmp0:
cbz x9, .Ltmp1
ldr w10, [x8], #4
sub x9, x9, #0x1
str w10, [x0], #4
cbnz w10, .Ltmp0
b .Ltmp3
.Ltmp1:
str wzr, [x0]
.Ltmp2:
ldr w9, [x8], #4
cbnz w9, .Ltmp2
.Ltmp3:
sub x8, x8, x1
asr x8, x8, #2
sub x0, x8, #0x1
ret