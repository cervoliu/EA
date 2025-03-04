wcscspn:
ldr w4, [x0]
cbz w4, .Ltmp6
ldr w6, [x1]
mov x5, x0
cbz w6, .Ltmp5
.Ltmp0:
mov x3, x1
mov w2, w6
b .Ltmp2
.Ltmp1:
ldr w2, [x3, #4]!
cbz w2, .Ltmp4
.Ltmp2:
cmp w2, w4
b.ne .Ltmp1  // b.any
.Ltmp3:
sub x0, x5, x0
asr x0, x0, #2
ret
.Ltmp4:
ldr w4, [x5, #4]!
cbnz w4, .Ltmp0
b .Ltmp3
.Ltmp5:
ldr w4, [x5, #4]!
cbnz w4, .Ltmp5
b .Ltmp3
.Ltmp6:
mov x0, #0x0 // #0
ret