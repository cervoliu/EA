wcsspn:
ldr w8, [x0]
mov x9, x0
cbz w8, .Ltmp3
ldr w10, [x1]
mov x9, x0
cbz w10, .Ltmp3
add x11, x1, #0x4
mov x9, x0
.Ltmp0:
mov x12, x11
mov w13, w10
.Ltmp1:
cmp w8, w13
b.eq .Ltmp2  // b.none
ldr w13, [x12], #4
cbnz w13, .Ltmp1
b .Ltmp3
.Ltmp2:
ldr w8, [x9, #4]!
cbnz w8, .Ltmp0
.Ltmp3:
sub x8, x9, x0
asr x0, x8, #2
ret