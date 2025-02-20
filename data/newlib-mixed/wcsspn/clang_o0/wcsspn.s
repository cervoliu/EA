wcsspn:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
ldr x8, [sp, #24]
str x8, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #8]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp9
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #16]
str x8, [sp]
b .Ltmp2
.Ltmp2:
ldr x8, [sp]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #8]
ldr w8, [x8]
ldr x9, [sp]
ldr w9, [x9]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
b .Ltmp6
.Ltmp5:
ldr x8, [sp]
add x8, x8, #0x4
str x8, [sp]
b .Ltmp2
.Ltmp6:
ldr x8, [sp]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp8
b .Ltmp7
.Ltmp7:
b .Ltmp10
.Ltmp8:
ldr x8, [sp, #8]
add x8, x8, #0x4
str x8, [sp, #8]
b .Ltmp0
.Ltmp9:
b .Ltmp10
.Ltmp10:
ldr x8, [sp, #8]
ldr x9, [sp, #24]
subs x8, x8, x9
mov x9, #0x4 // #4
sdiv x0, x8, x9
add sp, sp, #0x20
ret