dbm_clearerr:
sub sp, sp, #0x20
str x0, [sp, #8]
ldr x0, [sp, #8]
ldr x0, [x0, #56]
str x0, [sp, #24]
ldr x0, [sp, #24]
str wzr, [x0, #320]
mov w0, #0x0 // #0
add sp, sp, #0x20
ret