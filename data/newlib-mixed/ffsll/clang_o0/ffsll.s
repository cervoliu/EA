ffsll:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x10, [sp, #8]
rbit x8, x10
clz x9, x8
mov x8, xzr
subs x10, x10, #0x0
cset w10, eq // eq = none
and w10, w10, #0x1
ands w10, w10, #0x1
csinc x8, x8, x9, ne // ne = any
mov w0, w8
add sp, sp, #0x10
ret