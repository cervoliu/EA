__sflags:
sub sp, sp, #0x40
str x0, [sp, #48]
str x1, [sp, #40]
str x2, [sp, #32]
ldr x8, [sp, #40]
ldrb w8, [x8]
str w8, [sp, #16]
subs w8, w8, #0x61
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp4
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #16]
subs w8, w8, #0x72
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #16]
subs w8, w8, #0x77
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp3
b .Ltmp5
.Ltmp2:
mov w8, #0x4 // #4
str w8, [sp, #28]
str wzr, [sp, #24]
str wzr, [sp, #20]
b .Ltmp6
.Ltmp3:
mov w8, #0x8 // #8
str w8, [sp, #28]
mov w8, #0x1 // #1
str w8, [sp, #24]
mov w8, #0x600 // #1536
str w8, [sp, #20]
b .Ltmp6
.Ltmp4:
mov w8, #0x108 // #264
str w8, [sp, #28]
mov w8, #0x1 // #1
str w8, [sp, #24]
mov w8, #0x208 // #520
str w8, [sp, #20]
b .Ltmp6
.Ltmp5:
ldr x9, [sp, #48]
mov w8, #0x16 // #22
str w8, [x9]
str wzr, [sp, #60]
b .Ltmp17
.Ltmp6:
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #40]
add x9, x8, #0x1
str x9, [sp, #40]
ldrb w8, [x8, #1]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp16
b .Ltmp8
.Ltmp8:
ldr x8, [sp, #40]
ldrb w8, [x8]
str w8, [sp, #12]
subs w8, w8, #0x2b
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp11
b .Ltmp9
.Ltmp9:
ldr w8, [sp, #12]
subs w8, w8, #0x62
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp12
b .Ltmp10
.Ltmp10:
ldr w8, [sp, #12]
subs w8, w8, #0x78
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp13
b .Ltmp14
.Ltmp11:
ldr w8, [sp, #28]
and w8, w8, #0xfffffff3
orr w8, w8, #0x10
str w8, [sp, #28]
ldr w8, [sp, #24]
and w8, w8, #0xfffffffc
orr w8, w8, #0x2
str w8, [sp, #24]
b .Ltmp15
.Ltmp12:
ldr w8, [sp, #24]
orr w8, w8, #0x10000
str w8, [sp, #24]
b .Ltmp15
.Ltmp13:
ldr w8, [sp, #24]
orr w8, w8, #0x800
str w8, [sp, #24]
b .Ltmp15
.Ltmp14:
b .Ltmp15
.Ltmp15:
b .Ltmp7
.Ltmp16:
ldr w8, [sp, #24]
ldr w9, [sp, #20]
orr w8, w8, w9
ldr x9, [sp, #32]
str w8, [x9]
ldr w8, [sp, #28]
str w8, [sp, #60]
b .Ltmp17
.Ltmp17:
ldr w0, [sp, #60]
add sp, sp, #0x40
ret