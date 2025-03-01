dbm_clearerr:
mov x1, x0
mov w0, #0x0 // #0
ldr x1, [x1, #56]
str wzr, [x1, #320]
ret
nop
nop
nop