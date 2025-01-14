ffs:
sub sp, sp, #0x10
str w0, [sp, #12]
ldr w0, [sp, #12]
cmp w0, #0x0
rbit w0, w0
clz w0, w0
csinc w0, wzr, w0, eq // eq = none
add sp, sp, #0x10
ret