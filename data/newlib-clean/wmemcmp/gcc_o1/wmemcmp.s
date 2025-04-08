wmemcmp:
cbz x2, .Ltmp3
mov x3, #0x0 // #0
.Ltmp0:
ldr w5, [x0, x3, lsl #2]
ldr w4, [x1, x3, lsl #2]
cmp w5, w4
b.ne .Ltmp1  // b.any
add x3, x3, #0x1
cmp x2, x3
b.ne .Ltmp0  // b.any
mov w0, #0x0 // #0
b .Ltmp2
.Ltmp1:
mov w0, #0x1 // #1
cneg w0, w0, ls // ls = plast
.Ltmp2:
ret
.Ltmp3:
mov w0, #0x0 // #0
b .Ltmp2