timingsafe_bcmp:
cbz x2, .Ltmp1
mov w8, wzr
.Ltmp0:
ldrb w9, [x0], #1
ldrb w10, [x1], #1
subs x2, x2, #0x1
eor w9, w10, w9
orr w8, w8, w9
b.ne .Ltmp0  // b.any
cmp w8, #0x0
cset w0, ne // ne = any
ret
.Ltmp1:
mov w0, wzr
ret