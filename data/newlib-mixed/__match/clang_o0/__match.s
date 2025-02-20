__match:
sub sp, sp, #0x30
str x0, [sp, #32]
str x1, [sp, #24]
ldr x8, [sp, #32]
ldr x8, [x8]
str x8, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
add x9, x8, #0x1
str x9, [sp, #24]
ldrb w8, [x8]
str w8, [sp, #16]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp7
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #8]
add x9, x8, #0x1
str x9, [sp, #8]
ldrb w8, [x8, #1]
str w8, [sp, #20]
subs w8, w8, #0x41
cset w8, lt // lt = tstop
tbnz w8, #0, .Ltmp4
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #20]
subs w8, w8, #0x5a
cset w8, gt
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #20]
add w8, w8, #0x20
str w8, [sp, #20]
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #20]
ldr w9, [sp, #16]
subs w8, w8, w9
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
str wzr, [sp, #44]
b .Ltmp8
.Ltmp6:
b .Ltmp0
.Ltmp7:
ldr x8, [sp, #8]
add x8, x8, #0x1
ldr x9, [sp, #32]
str x8, [x9]
mov w8, #0x1 // #1
str w8, [sp, #44]
b .Ltmp8
.Ltmp8:
ldr w0, [sp, #44]
add sp, sp, #0x30
ret