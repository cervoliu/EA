timingsafe_bcmp:
cbz x2, .Ltmp2
mov x4, #0x0 // #0
mov w5, #0x0 // #0
.Ltmp0:
ldrb w3, [x0, x4]
ldrb w6, [x1, x4]
eor w3, w3, w6
and w3, w3, #0xff
orr w5, w5, w3
add x4, x4, #0x1
cmp x4, x2
b.ne .Ltmp0  // b.any
.Ltmp1:
cmp w5, #0x0
cset w0, ne // ne = any
ret
.Ltmp2:
mov w5, #0x0 // #0
b .Ltmp1