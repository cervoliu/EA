wcstombs:
mov x5, x0
mov x0, x2
cbz x2, .Ltmp2
mov x3, #0x0 // #0
b .Ltmp1
.Ltmp0:
add x3, x3, #0x1
cmp x0, x3
b.eq .Ltmp3  // b.none
.Ltmp1:
ldr w4, [x1, x3, lsl #2]
mov w2, w3
and w4, w4, #0xff
strb w4, [x5, x3]
cbnz w4, .Ltmp0
sxtw x0, w3
.Ltmp2:
ret
.Ltmp3:
add w2, w2, #0x1
sxtw x0, w2
ret