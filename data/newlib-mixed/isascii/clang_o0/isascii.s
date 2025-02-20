isascii:
sub sp, sp, #0x10
str w0, [sp, #12]
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, lt // lt = tstop
mov w9, #0x0 // #0
str w9, [sp, #8]
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #12]
subs w8, w8, #0x80
cset w8, lt // lt = tstop
str w8, [sp, #8]
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #8]
and w0, w8, #0x1
add sp, sp, #0x10
ret