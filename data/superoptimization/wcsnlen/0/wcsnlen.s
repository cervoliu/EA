wcsnlen:
ldr w9, [x0]
mov x8, x0
cbz w9, .Ltmp1
mov x8, x0
cbz x1, .Ltmp1
sub x9, x1, #0x1
mov x8, x0
.Ltmp0:
ldr w11, [x8, #4]!
cbz w11, .Ltmp1
mov x10, x9
sub x9, x9, #0x1
cbnz x10, .Ltmp0
.Ltmp1:
sub x8, x8, x0
asr x0, x8, #2
ret