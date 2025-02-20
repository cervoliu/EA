_fwalk_sglue:
sub sp, sp, #0x40
stp x29, x30, [sp, #48]
add x29, sp, #0x30
stur x0, [x29, #-8]
stur x1, [x29, #-16]
str x2, [sp, #24]
str wzr, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
ldr x8, [x8, #16]
str x8, [sp, #16]
ldr x8, [sp, #24]
ldr w8, [x8, #8]
str w8, [sp, #12]
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #12]
subs w8, w8, #0x1
str w8, [sp, #12]
subs w8, w8, #0x0
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp8
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #16]
ldrsh w8, [x8, #16]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #16]
ldrsh w8, [x8, #16]
subs w8, w8, #0x1
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #16]
ldrsh w8, [x8, #18]
adds w8, w8, #0x1
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
ldur x8, [x29, #-16]
ldur x0, [x29, #-8]
ldr x1, [sp, #16]
blr x8
ldr w8, [sp, #8]
orr w8, w8, w0
str w8, [sp, #8]
b .Ltmp6
.Ltmp6:
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #16]
add x8, x8, #0xb0
str x8, [sp, #16]
b .Ltmp1
.Ltmp8:
ldr x8, [sp, #24]
ldr x8, [x8]
str x8, [sp, #24]
b .Ltmp9
.Ltmp9:
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp0
b .Ltmp10
.Ltmp10:
ldr w0, [sp, #8]
ldp x29, x30, [sp, #48]
add sp, sp, #0x40
ret