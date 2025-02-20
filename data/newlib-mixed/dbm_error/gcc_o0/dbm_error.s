dbm_error:
sub sp, sp, #0x20
str x0, [sp, #8]
ldr x0, [sp, #8]
ldr x0, [x0, #56]
str x0, [sp, #24]
ldr x0, [sp, #24]
ldr w0, [x0, #320]
add sp, sp, #0x20
ret