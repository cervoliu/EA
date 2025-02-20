wcsspn:
ldr w9, [x0]
mov x8, x0
cbz w9, .Ltmp3
mov x8, x0
.Ltmp0:
mov x10, x1
.Ltmp1:
ldr w11, [x10], #4
cbz w11, .Ltmp2
cmp w9, w11
b.ne .Ltmp1  // b.any
.Ltmp2:
cbz w11, .Ltmp3
ldr w9, [x8, #4]!
cbnz w9, .Ltmp0
.Ltmp3:
sub x8, x8, x0
asr x0, x8, #2
ret