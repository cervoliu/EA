mbsinit:
cbz x0, .Ltmp1
ldr w0, [x0]
cmp w0, #0x0
cset w0, eq // eq = none
.Ltmp0:
ret
.Ltmp1:
mov w0, #0x1 // #1
b .Ltmp0