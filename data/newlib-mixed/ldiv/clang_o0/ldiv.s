ldiv:
sub sp, sp, #0x20
str x0, [sp, #8]
str x1, [sp]
ldr x8, [sp, #8]
ldr x9, [sp]
sdiv x8, x8, x9
str x8, [sp, #16]
ldr x8, [sp, #8]
ldr x10, [sp]
sdiv x9, x8, x10
mul x9, x9, x10
subs x8, x8, x9
str x8, [sp, #24]
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp2
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #16]
add x8, x8, #0x1
str x8, [sp, #16]
ldr x9, [sp]
ldr x8, [sp, #24]
subs x8, x8, x9
str x8, [sp, #24]
b .Ltmp6
.Ltmp2:
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp5
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, le
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #16]
subs x8, x8, #0x1
str x8, [sp, #16]
ldr x9, [sp]
ldr x8, [sp, #24]
add x8, x8, x9
str x8, [sp, #24]
b .Ltmp5
.Ltmp5:
b .Ltmp6
.Ltmp6:
ldr x0, [sp, #16]
ldr x1, [sp, #24]
add sp, sp, #0x20
ret