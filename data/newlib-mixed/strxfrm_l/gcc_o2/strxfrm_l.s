strxfrm_l:
mov x5, x0
cbz x2, .Ltmp3
mov x0, #0x0 // #0
b .Ltmp1
.Ltmp0:
cmp x2, x4
b.eq .Ltmp2  // b.none
mov x0, x4
.Ltmp1:
ldrb w3, [x1, x0]
add x4, x0, #0x1
strb w3, [x5, x0]
cbnz w3, .Ltmp0
ret
.Ltmp2:
add x1, x1, #0x1
add x1, x1, x0
.Ltmp3:
ldrb w0, [x1]
cbz w0, .Ltmp5
mov x0, x2
sub x1, x1, x2
.Ltmp4:
add x0, x0, #0x1
ldrb w2, [x1, x0]
cbnz w2, .Ltmp4
ret
.Ltmp5:
mov x0, x2
ret