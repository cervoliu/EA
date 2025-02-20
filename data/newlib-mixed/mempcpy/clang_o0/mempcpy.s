mempcpy:
sub sp, sp, #0x40
str x0, [sp, #56]
str x1, [sp, #48]
str x2, [sp, #40]
ldr x8, [sp, #56]
str x8, [sp, #32]
ldr x8, [sp, #48]
str x8, [sp, #24]
ldr x8, [sp, #40]
subs x8, x8, #0x20
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp8
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
and x8, x8, #0x7
ldr x9, [sp, #32]
and x9, x9, #0x7
orr x8, x8, x9
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp8
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #32]
str x8, [sp, #16]
ldr x8, [sp, #24]
str x8, [sp, #8]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #40]
subs x8, x8, #0x20
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #8]
add x9, x8, #0x8
str x9, [sp, #8]
ldr x8, [x8]
ldr x9, [sp, #16]
add x10, x9, #0x8
str x10, [sp, #16]
str x8, [x9]
ldr x8, [sp, #8]
add x9, x8, #0x8
str x9, [sp, #8]
ldr x8, [x8]
ldr x9, [sp, #16]
add x10, x9, #0x8
str x10, [sp, #16]
str x8, [x9]
ldr x8, [sp, #8]
add x9, x8, #0x8
str x9, [sp, #8]
ldr x8, [x8]
ldr x9, [sp, #16]
add x10, x9, #0x8
str x10, [sp, #16]
str x8, [x9]
ldr x8, [sp, #8]
add x9, x8, #0x8
str x9, [sp, #8]
ldr x8, [x8]
ldr x9, [sp, #16]
add x10, x9, #0x8
str x10, [sp, #16]
str x8, [x9]
ldr x8, [sp, #40]
subs x8, x8, #0x20
str x8, [sp, #40]
b .Ltmp2
.Ltmp4:
b .Ltmp5
.Ltmp5:
ldr x8, [sp, #40]
subs x8, x8, #0x8
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #8]
add x9, x8, #0x8
str x9, [sp, #8]
ldr x8, [x8]
ldr x9, [sp, #16]
add x10, x9, #0x8
str x10, [sp, #16]
str x8, [x9]
ldr x8, [sp, #40]
subs x8, x8, #0x8
str x8, [sp, #40]
b .Ltmp5
.Ltmp7:
ldr x8, [sp, #16]
str x8, [sp, #32]
ldr x8, [sp, #8]
str x8, [sp, #24]
b .Ltmp8
.Ltmp8:
b .Ltmp9
.Ltmp9:
ldr x8, [sp, #40]
subs x9, x8, #0x1
str x9, [sp, #40]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp11
b .Ltmp10
.Ltmp10:
ldr x8, [sp, #24]
add x9, x8, #0x1
str x9, [sp, #24]
ldrb w8, [x8]
ldr x9, [sp, #32]
add x10, x9, #0x1
str x10, [sp, #32]
strb w8, [x9]
b .Ltmp9
.Ltmp11:
ldr x0, [sp, #32]
add sp, sp, #0x40
ret