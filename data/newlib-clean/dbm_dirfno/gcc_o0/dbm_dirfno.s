dbm_dirfno:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
ldr x0, [x0, #56]
ldr w0, [x0, #284]
add sp, sp, #0x10
ret