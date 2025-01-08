_l64a_r:
.Ltmp0:
mov x3, x0
mov w1, w1
add x0, x0, #0x100
add x3, x3, #0x106
mov x2, x0
adrp x5, .Ltmp0
add x5, x5, #0x0
.Ltmp1:
cbz x1, .Ltmp3
and w4, w1, #0x3f
ldrb w4, [x5, w4, sxtw]
strb w4, [x2], #1
lsr x1, x1, #6
cmp x2, x3
b.ne .Ltmp1  // b.any
.Ltmp2:
ret
.Ltmp3:
strb wzr, [x2]
b .Ltmp2