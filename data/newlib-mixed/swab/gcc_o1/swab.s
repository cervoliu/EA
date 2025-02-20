swab:
cmp x2, #0x1
b.le .Ltmp3
mov x3, #0x1 // #1
sub x7, x0, #0x1
sub x6, x1, #0x1
.Ltmp0:
ldrb w5, [x0, x3]
ldrb w4, [x7, x3]
strb w5, [x6, x3]
strb w4, [x1, x3]
add x3, x3, #0x2
cmp x2, x3
b.gt .Ltmp0
sub x0, x2, #0x2
and x0, x0, #0xfffffffffffffffe
add x0, x0, #0x3
.Ltmp1:
cmp x2, x0
b.eq .Ltmp4  // b.none
.Ltmp2:
ret
.Ltmp3:
mov x0, #0x1 // #1
b .Ltmp1
.Ltmp4:
add x1, x1, x0
sturb wzr, [x1, #-1]
b .Ltmp2