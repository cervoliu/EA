strspn:
ldrb w9, [x0]
mov x8, x0
cbz w9, .Ltmp3
ldrb w10, [x1], #1
mov x8, x0
.Ltmp0:
mov x11, x1
mov w12, w10
cbz w10, .Ltmp4
.Ltmp1:
cmp w9, w12
b.eq .Ltmp2  // b.none
ldrb w12, [x11], #1
cbnz w12, .Ltmp1
b .Ltmp3
.Ltmp2:
ldrb w9, [x8, #1]!
cbnz w9, .Ltmp0
.Ltmp3:
sub x0, x8, x0
ret
.Ltmp4:
sub x0, x0, x0
ret