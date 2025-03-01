finitef:
sub sp, sp, #0x10
str s0, [sp, #12]
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #12]
str w8, [sp, #4]
ldr w8, [sp, #4]
str w8, [sp, #8]
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #8]
and w8, w8, #0x7fffffff
str w8, [sp, #8]
ldrsw x8, [sp, #8]
mov x9, #0x7f800000 // #2139095040
subs x8, x8, x9
cset w8, lt // lt = tstop
and w0, w8, #0x1
add sp, sp, #0x10
ret