wcstombs:
mov w3, #0x0 // #0
cbz x2, .Ltmp1
mov x3, #0x0 // #0
.Ltmp0:
mov w5, w3
ldr w4, [x1, x3, lsl #2]
and w4, w4, #0xff
strb w4, [x0, x3]
cbz w4, .Ltmp1
add x3, x3, #0x1
cmp x2, x3
b.ne .Ltmp0  // b.any
add w3, w5, #0x1
.Ltmp1:
sxtw x0, w3
ret