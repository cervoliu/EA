strspn:
ldrb w8, [x0]
mov x9, x0
cbz w8, .Ltmp3
ldrb w10, [x1]
mov x9, x0
cbz w10, .Ltmp3
add x11, x1, #0x1
mov x9, x0
.Ltmp0:
mov x12, x11
mov w13, w10
.Ltmp1:
cmp w8, w13
b.eq .Ltmp2  // b.none
ldrb w13, [x12], #1
cbnz w13, .Ltmp1
b .Ltmp3
.Ltmp2:
ldrb w8, [x9, #1]!
cbnz w8, .Ltmp0
.Ltmp3:
sub x0, x9, x0
ret