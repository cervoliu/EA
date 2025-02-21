wcsspn:
ldr w9, [x0]
mov x8, x0
cbz w9, .Ltmp4
ldr w10, [x1], #4
mov x8, x0
.Ltmp0:
mov x11, x1
mov w12, w10
cbz w10, .Ltmp3
.Ltmp1:
cmp w9, w12
b.eq .Ltmp2  // b.none
ldr w12, [x11], #4
cbnz w12, .Ltmp1
b .Ltmp4
.Ltmp2:
ldr w9, [x8, #4]!
cbnz w9, .Ltmp0
b .Ltmp4
.Ltmp3:
mov x8, x0
.Ltmp4:
sub x8, x8, x0
asr x0, x8, #2
ret