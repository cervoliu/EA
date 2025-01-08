lldiv:
mov x2, x0
mov x3, x1
sdiv x0, x0, x1
msub x1, x0, x1, x2
bics xzr, x1, x2
b.mi .Ltmp1  // b.first
.Ltmp0:
ret
.Ltmp1:
add x0, x0, #0x1
sub x1, x1, x3
b .Ltmp0