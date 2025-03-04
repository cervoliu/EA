__fbufsize:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
ldr w0, [x0, #32]
sxtw x0, w0
add sp, sp, #0x10
ret