wcslen:
mov x8, xzr
.Ltmp0:
ldr w9, [x0, x8]
add x8, x8, #0x4
cbnz w9, .Ltmp0
sub x8, x8, #0x4
asr x0, x8, #2
ret