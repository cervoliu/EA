wcsnlen:
ldr w3, [x0]
sub x1, x1, #0x1
mov x2, x0
cbnz w3, .Ltmp1
b .Ltmp3
.Ltmp0:
ldr w3, [x2, #4]!
sub x1, x1, #0x1
cbz w3, .Ltmp2
.Ltmp1:
cmn x1, #0x1
b.ne .Ltmp0  // b.any
.Ltmp2:
sub x2, x2, x0
asr x0, x2, #2
ret
.Ltmp3:
mov x0, #0x0 // #0
ret