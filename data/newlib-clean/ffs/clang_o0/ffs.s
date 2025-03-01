ffs:
sub sp, sp, #0x10
str w0, [sp, #12]
ldr w10, [sp, #12]
rbit w8, w10
clz w9, w8
mov w8, wzr
subs w10, w10, #0x0
cset w10, eq // eq = none
and w10, w10, #0x1
ands w10, w10, #0x1
csinc w0, w8, w9, ne // ne = any
add sp, sp, #0x10
ret