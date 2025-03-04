abs:
sub sp, sp, #0x10
str w0, [sp, #12]
ldr w0, [sp, #12]
cmp w0, #0x0
cneg w0, w0, lt // lt = tstop
add sp, sp, #0x10
ret