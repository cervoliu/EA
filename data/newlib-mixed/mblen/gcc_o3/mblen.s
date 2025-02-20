mblen:
cbz x0, .Ltmp1
ldrb w2, [x0]
mov w0, #0x0 // #0
cbz w2, .Ltmp0
cmp x1, #0x0
mov w0, #0x1 // #1
csinv w0, w0, wzr, ne // ne = any
.Ltmp0:
ret
.Ltmp1:
mov w0, #0x0 // #0
ret