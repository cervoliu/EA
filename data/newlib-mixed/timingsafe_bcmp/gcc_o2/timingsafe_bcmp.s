timingsafe_bcmp:
cbz x2, .Ltmp1
mov x4, #0x0 // #0
mov w5, #0x0 // #0
.Ltmp0:
ldrb w3, [x0, x4]
ldrb w6, [x1, x4]
add x4, x4, #0x1
eor w3, w3, w6
and w3, w3, #0xff
orr w5, w5, w3
cmp x2, x4
b.ne .Ltmp0  // b.any
cmp w5, #0x0
cset w0, ne // ne = any
ret
.Ltmp1:
mov w0, #0x0 // #0
ret