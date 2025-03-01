fls:
sub sp, sp, #0x10
str w0, [sp, #8]
ldr w8, [sp, #8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
str wzr, [sp, #12]
b .Ltmp2
.Ltmp1:
ldr w8, [sp, #8]
clz w9, w8
mov x8, #0x20 // #32
subs x8, x8, w9, sxtw
str w8, [sp, #12]
b .Ltmp2
.Ltmp2:
ldr w0, [sp, #12]
add sp, sp, #0x10
ret