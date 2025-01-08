argz_stringify:
cmp x1, #0x1
b.ls .Ltmp2  // b.plast
mov x3, x0
sub x0, x0, #0x1
add x0, x0, x1
b .Ltmp1
.Ltmp0:
add x3, x3, #0x1
cmp x3, x0
b.eq .Ltmp2  // b.none
.Ltmp1:
ldrb w1, [x3]
cbnz w1, .Ltmp0
strb w2, [x3]
b .Ltmp0
.Ltmp2:
ret
