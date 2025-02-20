div:
sub sp, sp, #0x10
str w0, [sp, #4]
str w1, [sp]
ldr w8, [sp, #4]
ldr w9, [sp]
sdiv w8, w8, w9
str w8, [sp, #8]
ldr w8, [sp, #4]
ldr w10, [sp]
sdiv w9, w8, w10
mul w9, w9, w10
subs w8, w8, w9
str w8, [sp, #12]
ldr w8, [sp, #4]
subs w8, w8, #0x0
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp2
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #8]
add w8, w8, #0x1
str w8, [sp, #8]
ldr w9, [sp]
ldr w8, [sp, #12]
subs w8, w8, w9
str w8, [sp, #12]
b .Ltmp6
.Ltmp2:
ldr w8, [sp, #4]
subs w8, w8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp5
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, le
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #8]
subs w8, w8, #0x1
str w8, [sp, #8]
ldr w9, [sp]
ldr w8, [sp, #12]
add w8, w8, w9
str w8, [sp, #12]
b .Ltmp5
.Ltmp5:
b .Ltmp6
.Ltmp6:
ldr x0, [sp, #8]
add sp, sp, #0x10
ret