dbm_clearerr:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x8, [sp, #8]
ldr x8, [x8, #56]
str x8, [sp]
ldr x8, [sp]
mov w0, wzr
str wzr, [x8, #320]
add sp, sp, #0x10
ret