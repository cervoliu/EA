_mblen_r:
cbz x1, .Ltmp1
ldrb w1, [x1]
mov w0, #0x0 // #0
cbz w1, .Ltmp0
cmp x2, #0x0
mov w0, #0x1 // #1
csinv w0, w0, wzr, ne // ne = any
.Ltmp0:
ret
.Ltmp1:
mov w0, #0x0 // #0
ret