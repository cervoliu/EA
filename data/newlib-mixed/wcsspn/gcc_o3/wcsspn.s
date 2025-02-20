wcsspn:
ldr w4, [x0]
mov x7, x0
cbz w4, .Ltmp5
ldr w6, [x1]
mov x0, #0x0 // #0
cbnz w6, .Ltmp0
ret
.Ltmp0:
mov x5, x7
.Ltmp1:
mov x3, x1
mov w2, w6
b .Ltmp3
.Ltmp2:
ldr w2, [x3, #4]!
cbz w2, .Ltmp4
.Ltmp3:
cmp w4, w2
b.ne .Ltmp2  // b.any
ldr w4, [x5, #4]!
cbnz w4, .Ltmp1
.Ltmp4:
sub x5, x5, x7
asr x0, x5, #2
ret
.Ltmp5:
mov x0, #0x0 // #0
ret