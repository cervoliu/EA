_mblen_r:
cbz x1, .Ltmp1
ldrb w1, [x1]
mov w0, #0x0 // #0
cbz w1, .Ltmp0
mov w0, #0x1 // #1
cmp x2, #0x0
cneg w0, w0, eq // eq = none
.Ltmp0:
ret
.Ltmp1:
mov w0, #0x0 // #0
b .Ltmp0