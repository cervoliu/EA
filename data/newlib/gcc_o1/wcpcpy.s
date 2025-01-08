wcpcpy:
mov x2, x0
.Ltmp0:
mov x0, x2
ldr w3, [x1], #4
str w3, [x2], #4
cbnz w3, .Ltmp0
ret