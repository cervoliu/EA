mbtowc:
mov x3, x0
cbz x1, .Ltmp2
mov w0, #0xffffffff // #-1
cbz x2, .Ltmp1
ldrb w0, [x1]
cbz x3, .Ltmp0
str w0, [x3]
.Ltmp0:
cmp w0, #0x0
cset w0, ne // ne = any
.Ltmp1:
ret
.Ltmp2:
mov w0, #0x0 // #0
ret