wcsnlen:
ldr w2, [x0]
cbz w2, .Ltmp2
sub x1, x1, #0x1
mov x2, x0
.Ltmp0:
cmn x1, #0x1
b.eq .Ltmp1  // b.none
sub x1, x1, #0x1
ldr w3, [x2, #4]!
cbnz w3, .Ltmp0
.Ltmp1:
sub x0, x2, x0
asr x0, x0, #2
ret
.Ltmp2:
mov x2, x0
b .Ltmp1