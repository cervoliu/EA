wcscspn:
ldr w4, [x0]
cbz w4, .Ltmp3
ldr w6, [x1]
mov x5, x0
.Ltmp0:
mov x3, x1
mov w2, w6
cbz w6, .Ltmp2
.Ltmp1:
cmp w2, w4
b.eq .Ltmp4  // b.none
ldr w2, [x3, #4]!
cbnz w2, .Ltmp1
.Ltmp2:
ldr w4, [x5, #4]!
cbnz w4, .Ltmp0
b .Ltmp4
.Ltmp3:
mov x5, x0
.Ltmp4:
sub x0, x5, x0
asr x0, x0, #2
ret