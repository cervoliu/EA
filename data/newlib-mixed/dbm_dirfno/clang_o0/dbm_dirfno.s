dbm_dirfno:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x8, [sp, #8]
ldr x8, [x8, #56]
ldr w0, [x8, #284]
add sp, sp, #0x10
ret