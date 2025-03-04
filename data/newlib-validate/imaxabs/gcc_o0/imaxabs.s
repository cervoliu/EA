imaxabs:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
cmp x0, #0x0
cneg x0, x0, lt // lt = tstop
add sp, sp, #0x10
ret