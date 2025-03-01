wcsrchr:
sub sp, sp, #0x20
str x0, [sp, #16]
str w1, [sp, #12]
ldr x8, [sp, #16]
str x8, [sp]
b .Ltmp0
.Ltmp0:
ldr x8, [sp]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr x8, [sp]
add x8, x8, #0x4
str x8, [sp]
b .Ltmp0
.Ltmp2:
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #16]
ldr x9, [sp]
subs x8, x8, x9
cset w8, hi // hi = pmore
tbnz w8, #0, .Ltmp7
b .Ltmp4
.Ltmp4:
ldr x8, [sp]
ldr w8, [x8]
ldr w9, [sp, #12]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
ldr x8, [sp]
str x8, [sp, #24]
b .Ltmp8
.Ltmp6:
ldr x8, [sp]
subs x8, x8, #0x4
str x8, [sp]
b .Ltmp3
.Ltmp7:
str xzr, [sp, #24]
b .Ltmp8
.Ltmp8:
ldr x0, [sp, #24]
add sp, sp, #0x20
ret