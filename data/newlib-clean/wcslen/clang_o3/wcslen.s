wcslen:
sub x8, x0, #0x4
.Ltmp0:
ldr w9, [x8, #4]!
cbnz w9, .Ltmp0
sub x8, x8, x0
asr x0, x8, #2
ret