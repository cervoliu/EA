wcscspn:
ldr w8, [x0]
mov x9, x0
cbz w8, .Ltmp3
ldr w10, [x1], #4
mov x9, x0
b .Ltmp1
.Ltmp0:
ldr w8, [x9, #4]!
cbz w8, .Ltmp3
.Ltmp1:
mov x11, x1
mov w12, w10
cbz w10, .Ltmp0
.Ltmp2:
cmp w8, w12
b.eq .Ltmp3  // b.none
ldr w12, [x11], #4
cbnz w12, .Ltmp2
b .Ltmp0
.Ltmp3:
sub x8, x9, x0
asr x0, x8, #2
ret