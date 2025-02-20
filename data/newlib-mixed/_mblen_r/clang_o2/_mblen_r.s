_mblen_r:
cbz x1, .Ltmp0
ldrb w8, [x1]
cbz w8, .Ltmp0
cmp x2, #0x0
mov w8, #0xffffffff // #-1
cneg w0, w8, ne // ne = any
ret
.Ltmp0:
mov w0, wzr
ret