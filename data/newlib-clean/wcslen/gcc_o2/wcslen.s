wcslen:
ldr w1, [x0]
cbz w1, .Ltmp1
mov x1, x0
.Ltmp0:
ldr w2, [x1, #4]!
cbnz w2, .Ltmp0
sub x0, x1, x0
asr x0, x0, #2
ret
.Ltmp1:
mov x0, #0x0 // #0
ret