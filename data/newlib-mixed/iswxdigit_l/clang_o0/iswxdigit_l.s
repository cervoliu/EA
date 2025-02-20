iswxdigit_l:
sub sp, sp, #0x20
str w0, [sp, #28]
str x1, [sp, #16]
ldr w8, [sp, #28]
subs w8, w8, #0x30
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #28]
subs w8, w8, #0x39
cset w8, le
mov w9, #0x1 // #1
str w9, [sp, #12]
tbnz w8, #0, .Ltmp6
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #28]
subs w8, w8, #0x61
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #28]
subs w8, w8, #0x66
cset w8, le
mov w9, #0x1 // #1
str w9, [sp, #12]
tbnz w8, #0, .Ltmp6
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #28]
subs w8, w8, #0x41
cset w8, lt // lt = tstop
mov w9, #0x0 // #0
str w9, [sp, #8]
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #28]
subs w8, w8, #0x46
cset w8, le
str w8, [sp, #8]
b .Ltmp5
.Ltmp5:
ldr w8, [sp, #8]
str w8, [sp, #12]
b .Ltmp6
.Ltmp6:
ldr w8, [sp, #12]
and w0, w8, #0x1
add sp, sp, #0x20
ret