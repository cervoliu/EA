strxfrm:
cbz x2, .Ltmp1
mov x8, xzr
.Ltmp0:
ldrb w9, [x1, x8]
strb w9, [x0, x8]
cbz w9, .Ltmp4
add x8, x8, #0x1
cmp x2, x8
b.ne .Ltmp0  // b.any
add x1, x1, x8
.Ltmp1:
ldrb w8, [x1]
cbz w8, .Ltmp3
add x8, x1, #0x1
.Ltmp2:
ldrb w9, [x8], #1
add x2, x2, #0x1
cbnz w9, .Ltmp2
.Ltmp3:
mov x0, x2
ret
.Ltmp4:
mov x0, x8
ret