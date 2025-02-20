strcspn:
ldrb w4, [x0]
cbz w4, .Ltmp3
ldrb w5, [x1]
mov x6, x0
.Ltmp0:
mov x3, x1
mov w2, w5
cbz w5, .Ltmp2
.Ltmp1:
cmp w2, w4
b.eq .Ltmp4  // b.none
ldrb w2, [x3, #1]!
cbnz w2, .Ltmp1
.Ltmp2:
ldrb w4, [x6, #1]!
cbnz w4, .Ltmp0
b .Ltmp4
.Ltmp3:
mov x6, x0
.Ltmp4:
sub x0, x6, x0
ret