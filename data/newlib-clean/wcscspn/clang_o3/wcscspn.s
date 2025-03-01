wcscspn:
ldr w9, [x0]
mov x8, x0
cbz w9, .Ltmp4
ldr w10, [x1]
cbz w10, .Ltmp2
add x11, x1, #0x4
mov x8, x0
.Ltmp0:
mov x12, x11
mov w13, w10
.Ltmp1:
cmp w9, w13
b.eq .Ltmp4  // b.none
ldr w13, [x12], #4
cbnz w13, .Ltmp1
ldr w9, [x8, #4]!
cbnz w9, .Ltmp0
b .Ltmp4
.Ltmp2:
mov x8, x0
.Ltmp3:
ldr w9, [x8, #4]!
cbnz w9, .Ltmp3
.Ltmp4:
sub x8, x8, x0
asr x0, x8, #2
ret