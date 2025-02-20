__sccl:
sub sp, sp, #0x30
str x0, [sp, #32]
str x1, [sp, #24]
ldr x8, [sp, #24]
add x9, x8, #0x1
str x9, [sp, #24]
ldrb w8, [x8]
str w8, [sp, #20]
ldr w8, [sp, #20]
subs w8, w8, #0x5e
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
mov w8, #0x1 // #1
str w8, [sp, #12]
ldr x8, [sp, #24]
add x9, x8, #0x1
str x9, [sp, #24]
ldrb w8, [x8]
str w8, [sp, #20]
b .Ltmp2
.Ltmp1:
str wzr, [sp, #12]
b .Ltmp2
.Ltmp2:
str wzr, [sp, #16]
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #16]
subs w8, w8, #0x100
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp6
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #12]
ldr x9, [sp, #32]
ldrsw x10, [sp, #16]
strb w8, [x9, x10]
b .Ltmp5
.Ltmp5:
ldr w8, [sp, #16]
add w8, w8, #0x1
str w8, [sp, #16]
b .Ltmp3
.Ltmp6:
ldr w8, [sp, #20]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp8
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #24]
subs x8, x8, #0x1
str x8, [sp, #40]
b .Ltmp24
.Ltmp8:
ldr w9, [sp, #12]
mov w8, #0x1 // #1
subs w8, w8, w9
str w8, [sp, #12]
b .Ltmp9
.Ltmp9:
ldr w8, [sp, #12]
ldr x9, [sp, #32]
ldrsw x10, [sp, #20]
strb w8, [x9, x10]
b .Ltmp10
.Ltmp10:
ldr x8, [sp, #24]
add x9, x8, #0x1
str x9, [sp, #24]
ldrb w8, [x8]
str w8, [sp, #16]
ldr w8, [sp, #16]
str w8, [sp, #8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp13
b .Ltmp11
.Ltmp11:
ldr w8, [sp, #8]
subs w8, w8, #0x2d
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp14
b .Ltmp12
.Ltmp12:
ldr w8, [sp, #8]
subs w8, w8, #0x5d
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp21
b .Ltmp22
.Ltmp13:
ldr x8, [sp, #24]
subs x8, x8, #0x1
str x8, [sp, #40]
b .Ltmp24
.Ltmp14:
ldr x8, [sp, #24]
ldrb w8, [x8]
str w8, [sp, #16]
ldr w8, [sp, #16]
subs w8, w8, #0x5d
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp16
b .Ltmp15
.Ltmp15:
ldr w8, [sp, #16]
ldr w9, [sp, #20]
subs w8, w8, w9
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp17
b .Ltmp16
.Ltmp16:
mov w8, #0x2d // #45
str w8, [sp, #20]
b .Ltmp23
.Ltmp17:
ldr x8, [sp, #24]
add x8, x8, #0x1
str x8, [sp, #24]
b .Ltmp18
.Ltmp18:
ldr w8, [sp, #12]
ldr x9, [sp, #32]
ldr w10, [sp, #20]
add w10, w10, #0x1
str w10, [sp, #20]
strb w8, [x9, w10, sxtw]
b .Ltmp19
.Ltmp19:
ldr w8, [sp, #20]
ldr w9, [sp, #16]
subs w8, w8, w9
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp18
b .Ltmp20
.Ltmp20:
b .Ltmp10
.Ltmp21:
ldr x8, [sp, #24]
str x8, [sp, #40]
b .Ltmp24
.Ltmp22:
ldr w8, [sp, #16]
str w8, [sp, #20]
b .Ltmp23
.Ltmp23:
b .Ltmp9
.Ltmp24:
ldr x0, [sp, #40]
add sp, sp, #0x30
ret