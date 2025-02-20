strxfrm_l:
mov x4, x0
cbz x2, .Ltmp2
mov x0, #0x0 // #0
b .Ltmp1
.Ltmp0:
mov x0, x3
.Ltmp1:
ldrb w3, [x1, x0]
strb w3, [x4, x0]
cbz w3, .Ltmp4
add x3, x0, #0x1
cmp x2, x3
b.ne .Ltmp0  // b.any
add x1, x1, #0x1
add x1, x1, x0
.Ltmp2:
ldrb w0, [x1]
cbz w0, .Ltmp5
mov x0, x2
sub x1, x1, x2
.Ltmp3:
add x0, x0, #0x1
ldrb w2, [x1, x0]
cbnz w2, .Ltmp3
.Ltmp4:
ret
.Ltmp5:
mov x0, x2
b .Ltmp4