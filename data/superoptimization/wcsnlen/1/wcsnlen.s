L0:
mov x8, x0
ldr w9, [x0]
cbz w9, L2
cbz x1, L2
sub x9, x1, 1
mov x8, x0
L1:
ldr w11, [x8, 4]!
cbz w11, L2
mov x10, x9
sub x9, x9, 1
cbnz x10, L1
L2:
sub x8, x8, x0
asr x0, x8, 2
ret
ldxrh w11, [x8]