wcpcpy:
sub x0, x0, #0x4
.Ltmp0:
ldr w8, [x1], #4
str w8, [x0, #4]!
cbnz w8, .Ltmp0
ret