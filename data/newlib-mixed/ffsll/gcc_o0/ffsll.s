ffsll:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
cmp x0, #0x0
rbit x0, x0
clz x0, x0
csinc x0, xzr, x0, eq // eq = none
add sp, sp, #0x10
ret