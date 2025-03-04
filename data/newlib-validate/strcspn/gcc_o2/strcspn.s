strcspn:
ldrb w4, [x0]
cbz w4, .Ltmp7
ldrb w6, [x1]
mov x5, x0
cbz w6, .Ltmp6
.Ltmp0:
mov x3, x1
mov w2, w6
b .Ltmp2
.Ltmp1:
ldrb w2, [x3, #1]!
cbz w2, .Ltmp5
.Ltmp2:
cmp w4, w2
b.ne .Ltmp1  // b.any
.Ltmp3:
sub x0, x5, x0
.Ltmp4:
ret
.Ltmp5:
ldrb w4, [x5, #1]!
cbnz w4, .Ltmp0
sub x0, x5, x0
b .Ltmp4
.Ltmp6:
ldrb w4, [x5, #1]!
cbnz w4, .Ltmp6
b .Ltmp3
.Ltmp7:
mov x0, #0x0 // #0
ret