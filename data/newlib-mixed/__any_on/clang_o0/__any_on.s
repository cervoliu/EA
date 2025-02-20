__any_on:
sub sp, sp, #0x40
str x0, [sp, #48]
str w1, [sp, #44]
ldr x8, [sp, #48]
add x8, x8, #0x18
str x8, [sp, #24]
ldr x8, [sp, #48]
ldr w8, [x8, #20]
str w8, [sp, #36]
ldr w8, [sp, #44]
asr w8, w8, #5
str w8, [sp, #40]
ldr w8, [sp, #40]
ldr w9, [sp, #36]
subs w8, w8, w9
cset w8, le
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #36]
str w8, [sp, #40]
b .Ltmp7
.Ltmp1:
ldr w8, [sp, #40]
ldr w9, [sp, #36]
subs w8, w8, w9
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp6
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #44]
and w9, w8, #0x1f
str w9, [sp, #44]
ands w8, w8, #0x1f
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #24]
ldrsw x9, [sp, #40]
ldr w8, [x8, x9, lsl #2]
str w8, [sp, #8]
str w8, [sp, #12]
ldr w9, [sp, #44]
ldr w8, [sp, #12]
lsr w8, w8, w9
str w8, [sp, #12]
ldr w9, [sp, #44]
ldr w8, [sp, #12]
lsl w8, w8, w9
str w8, [sp, #12]
ldr w8, [sp, #12]
ldr w9, [sp, #8]
subs w8, w8, w9
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
mov w8, #0x1 // #1
str w8, [sp, #60]
b .Ltmp13
.Ltmp5:
b .Ltmp6
.Ltmp6:
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #24]
str x8, [sp, #16]
ldrsw x9, [sp, #40]
ldr x8, [sp, #24]
add x8, x8, x9, lsl #2
str x8, [sp, #24]
b .Ltmp8
.Ltmp8:
ldr x8, [sp, #24]
ldr x9, [sp, #16]
subs x8, x8, x9
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp12
b .Ltmp9
.Ltmp9:
ldr x8, [sp, #24]
subs x9, x8, #0x4
str x9, [sp, #24]
ldur w8, [x8, #-4]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp11
b .Ltmp10
.Ltmp10:
mov w8, #0x1 // #1
str w8, [sp, #60]
b .Ltmp13
.Ltmp11:
b .Ltmp8
.Ltmp12:
str wzr, [sp, #60]
b .Ltmp13
.Ltmp13:
ldr w0, [sp, #60]
add sp, sp, #0x40
ret