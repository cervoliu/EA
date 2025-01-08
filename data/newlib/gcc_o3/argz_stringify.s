argz_stringify:
cmp x1, #0x1
b.ls .Ltmp2  // b.plast
sub x3, x0, #0x1
add x3, x3, x1
.Ltmp0:
ldrb w1, [x0]
cbnz w1, .Ltmp1
strb w2, [x0]
.Ltmp1:
add x0, x0, #0x1
cmp x0, x3
b.ne .Ltmp0  // b.any
.Ltmp2:
ret
