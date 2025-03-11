mbsinit:
cbz x0, .Ltmp0
ldr w8, [x0]
cmp w8, #0x0
cset w0, eq // eq = none
ret
.Ltmp0:
mov w0, #0x1 // #1
ret