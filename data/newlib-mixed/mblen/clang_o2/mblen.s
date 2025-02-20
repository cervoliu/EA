mblen:
cbz x0, .Ltmp0
ldrb w8, [x0]
cbz w8, .Ltmp1
cmp x1, #0x0
mov w8, #0xffffffff // #-1
cneg w0, w8, ne // ne = any
.Ltmp0:
ret
.Ltmp1:
mov w0, wzr
ret