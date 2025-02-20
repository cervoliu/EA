mbtowc:
cbz x1, .Ltmp1
cbz x2, .Ltmp2
cbz x0, .Ltmp0
ldrb w8, [x1]
str w8, [x0]
.Ltmp0:
ldrb w8, [x1]
cmp w8, #0x0
cset w0, ne // ne = any
ret
.Ltmp1:
mov w0, wzr
ret
.Ltmp2:
mov w0, #0xffffffff // #-1
ret