wcslen:
ldr w1, [x0]
cbz w1, .Ltmp2
mov x1, x0
.Ltmp0:
ldr w2, [x1, #4]!
cbnz w2, .Ltmp0
.Ltmp1:
sub x0, x1, x0
asr x0, x0, #2
ret
.Ltmp2:
mov x1, x0
b .Ltmp1