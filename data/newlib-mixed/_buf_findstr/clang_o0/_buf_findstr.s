_buf_findstr:
sub sp, sp, #0x30
str x0, [sp, #32]
str x1, [sp, #24]
str x2, [sp, #16]
str wzr, [sp, #12]
str wzr, [sp, #8]
str wzr, [sp, #12]
b .Ltmp0
.Ltmp0:
ldrsw x8, [sp, #12]
ldr x9, [sp, #16]
ldr x9, [x9]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp12
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #32]
ldrb w8, [x8]
ldr x9, [sp, #24]
ldr x9, [x9]
ldrsw x10, [sp, #12]
ldrb w9, [x9, x10]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp10
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #12]
str w8, [sp, #8]
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #32]
ldr w9, [sp, #8]
ldr w10, [sp, #12]
subs w9, w9, w10
ldrb w8, [x8, w9, sxtw]
subs w8, w8, #0x0
cset w8, eq // eq = none
mov w9, #0x0 // #0
str w9, [sp, #4]
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #32]
ldr w9, [sp, #8]
ldr w10, [sp, #12]
subs w9, w9, w10
ldrb w8, [x8, w9, sxtw]
ldr x9, [sp, #24]
ldr x9, [x9]
ldrsw x10, [sp, #8]
ldrb w9, [x9, x10]
subs w8, w8, w9
cset w8, eq // eq = none
str w8, [sp, #4]
b .Ltmp5
.Ltmp5:
ldr w8, [sp, #4]
tbz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
ldr w8, [sp, #8]
add w8, w8, #0x1
str w8, [sp, #8]
b .Ltmp3
.Ltmp7:
ldr x8, [sp, #32]
ldr w9, [sp, #8]
ldr w10, [sp, #12]
subs w9, w9, w10
ldrb w8, [x8, w9, sxtw]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp9
b .Ltmp8
.Ltmp8:
ldrsw x10, [sp, #8]
ldr x9, [sp, #24]
ldr x8, [x9]
add x8, x8, x10
str x8, [x9]
ldrsw x10, [sp, #8]
ldr x9, [sp, #16]
ldr x8, [x9]
subs x8, x8, x10
str x8, [x9]
mov w8, #0x1 // #1
str w8, [sp, #44]
b .Ltmp15
.Ltmp9:
b .Ltmp10
.Ltmp10:
b .Ltmp11
.Ltmp11:
ldr w8, [sp, #12]
add w8, w8, #0x1
str w8, [sp, #12]
b .Ltmp0
.Ltmp12:
ldrsw x8, [sp, #12]
ldr x9, [sp, #16]
ldr x9, [x9]
subs x8, x8, x9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp14
b .Ltmp13
.Ltmp13:
ldr x8, [sp, #16]
ldr x10, [x8]
ldr x9, [sp, #24]
ldr x8, [x9]
add x8, x8, x10
str x8, [x9]
ldr x8, [sp, #16]
str xzr, [x8]
b .Ltmp14
.Ltmp14:
str wzr, [sp, #44]
b .Ltmp15
.Ltmp15:
ldr w0, [sp, #44]
add sp, sp, #0x30
ret