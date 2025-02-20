__lo0bits:
sub sp, sp, #0x20
str x0, [sp, #16]
ldr x8, [sp, #16]
ldr w8, [x8]
str w8, [sp, #8]
ldr w8, [sp, #8]
ands w8, w8, #0x7
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp5
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #8]
ands w8, w8, #0x1
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
str wzr, [sp, #28]
b .Ltmp18
.Ltmp2:
ldr w8, [sp, #8]
ands w8, w8, #0x2
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #8]
lsr w8, w8, #1
ldr x9, [sp, #16]
str w8, [x9]
mov w8, #0x1 // #1
str w8, [sp, #28]
b .Ltmp18
.Ltmp4:
ldr w8, [sp, #8]
lsr w8, w8, #2
ldr x9, [sp, #16]
str w8, [x9]
mov w8, #0x2 // #2
str w8, [sp, #28]
b .Ltmp18
.Ltmp5:
str wzr, [sp, #12]
ldrh w8, [sp, #8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
mov w8, #0x10 // #16
str w8, [sp, #12]
ldr w8, [sp, #8]
lsr w8, w8, #16
str w8, [sp, #8]
b .Ltmp7
.Ltmp7:
ldrb w8, [sp, #8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp9
b .Ltmp8
.Ltmp8:
ldr w8, [sp, #12]
add w8, w8, #0x8
str w8, [sp, #12]
ldr w8, [sp, #8]
lsr w8, w8, #8
str w8, [sp, #8]
b .Ltmp9
.Ltmp9:
ldr w8, [sp, #8]
ands w8, w8, #0xf
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp11
b .Ltmp10
.Ltmp10:
ldr w8, [sp, #12]
add w8, w8, #0x4
str w8, [sp, #12]
ldr w8, [sp, #8]
lsr w8, w8, #4
str w8, [sp, #8]
b .Ltmp11
.Ltmp11:
ldr w8, [sp, #8]
ands w8, w8, #0x3
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp13
b .Ltmp12
.Ltmp12:
ldr w8, [sp, #12]
add w8, w8, #0x2
str w8, [sp, #12]
ldr w8, [sp, #8]
lsr w8, w8, #2
str w8, [sp, #8]
b .Ltmp13
.Ltmp13:
ldr w8, [sp, #8]
ands w8, w8, #0x1
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp17
b .Ltmp14
.Ltmp14:
ldr w8, [sp, #12]
add w8, w8, #0x1
str w8, [sp, #12]
ldr w8, [sp, #8]
lsr w8, w8, #1
str w8, [sp, #8]
ldr w8, [sp, #8]
subs w8, w8, #0x0
cset w8, eq // eq = none
and w8, w8, #0x1
ands w8, w8, #0x1
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp16
b .Ltmp15
.Ltmp15:
mov w8, #0x20 // #32
str w8, [sp, #28]
b .Ltmp18
.Ltmp16:
b .Ltmp17
.Ltmp17:
ldr w8, [sp, #8]
ldr x9, [sp, #16]
str w8, [x9]
ldr w8, [sp, #12]
str w8, [sp, #28]
b .Ltmp18
.Ltmp18:
ldr w0, [sp, #28]
add sp, sp, #0x20
ret