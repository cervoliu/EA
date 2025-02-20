argz_next:
sub sp, sp, #0x20
str x0, [sp, #16]
str x1, [sp, #8]
str x2, [sp]
ldr x8, [sp]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp0
.Ltmp0:
b .Ltmp1
.Ltmp1:
ldr x8, [sp]
ldrb w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr x8, [sp]
add x8, x8, #0x1
str x8, [sp]
b .Ltmp1
.Ltmp3:
ldr x8, [sp]
add x8, x8, #0x1
str x8, [sp]
ldr x8, [sp]
ldr x9, [sp, #16]
ldr x10, [sp, #8]
add x9, x9, x10
subs x8, x8, x9
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
str xzr, [sp, #24]
b .Ltmp9
.Ltmp5:
ldr x8, [sp]
str x8, [sp, #24]
b .Ltmp9
.Ltmp6:
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp8
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #16]
str x8, [sp, #24]
b .Ltmp9
.Ltmp8:
str xzr, [sp, #24]
b .Ltmp9
.Ltmp9:
ldr x0, [sp, #24]
add sp, sp, #0x20
ret