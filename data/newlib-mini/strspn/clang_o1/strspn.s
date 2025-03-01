strspn:
ldrb w9, [x0]
mov x8, x0
cbz w9, .Ltmp3
mov x8, x0
.Ltmp0:
mov x10, x1
.Ltmp1:
ldrb w11, [x10], #1
cbz w11, .Ltmp2
cmp w9, w11
b.ne .Ltmp1  // b.any
.Ltmp2:
cbz w11, .Ltmp3
ldrb w9, [x8, #1]!
cbnz w9, .Ltmp0
.Ltmp3:
sub x0, x8, x0
ret