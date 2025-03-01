isascii_l:
sub sp, sp, #0x20
str w0, [sp, #28]
str x1, [sp, #16]
ldr w8, [sp, #28]
subs w8, w8, #0x0
cset w8, lt // lt = tstop
mov w9, #0x0 // #0
str w9, [sp, #12]
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #28]
subs w8, w8, #0x80
cset w8, lt // lt = tstop
str w8, [sp, #12]
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #12]
and w0, w8, #0x1
add sp, sp, #0x20
ret