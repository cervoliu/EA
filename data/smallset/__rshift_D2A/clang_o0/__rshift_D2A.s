__rshift_D2A:
sub sp, sp, #0x30
str x0, [sp, #40]
str w1, [sp, #36]
ldr x8, [sp, #40]
add x8, x8, #0x18
mov x9, x8
str x9, [sp, #16]
str x8, [sp, #24]
ldr w8, [sp, #36]
asr w8, w8, #5
str w8, [sp]
ldr w8, [sp]
ldr x9, [sp, #40]
ldr w9, [x9, #20]
subs w8, w8, w9
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp12
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
ldr x9, [sp, #40]
ldrsw x9, [x9, #20]
add x8, x8, x9, lsl #2
str x8, [sp, #8]
ldrsw x9, [sp]
ldr x8, [sp, #24]
add x8, x8, x9, lsl #2
str x8, [sp, #24]
ldr w8, [sp, #36]
and w9, w8, #0x1f
str w9, [sp, #36]
ands w8, w8, #0x1f
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp7
b .Ltmp1
.Ltmp1:
ldr w9, [sp, #36]
mov w8, #0x20 // #32
subs w8, w8, w9
str w8, [sp]
ldr x8, [sp, #24]
add x9, x8, #0x4
str x9, [sp, #24]
ldr w8, [x8]
ldr w9, [sp, #36]
lsr w8, w8, w9
str w8, [sp, #4]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #24]
ldr x9, [sp, #8]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #4]
ldr x9, [sp, #24]
ldr w9, [x9]
ldr w10, [sp]
lsl w9, w9, w10
orr w8, w8, w9
mov w9, #0xffffffff // #-1
and w8, w8, w9
ldr x9, [sp, #16]
add x10, x9, #0x4
str x10, [sp, #16]
str w8, [x9]
ldr x8, [sp, #24]
add x9, x8, #0x4
str x9, [sp, #24]
ldr w8, [x8]
ldr w9, [sp, #36]
lsr w8, w8, w9
str w8, [sp, #4]
b .Ltmp2
.Ltmp4:
ldr w8, [sp, #4]
ldr x9, [sp, #16]
str w8, [x9]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
ldr x8, [sp, #16]
add x8, x8, #0x4
str x8, [sp, #16]
b .Ltmp6
.Ltmp6:
b .Ltmp11
.Ltmp7:
b .Ltmp8
.Ltmp8:
ldr x8, [sp, #24]
ldr x9, [sp, #8]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp10
b .Ltmp9
.Ltmp9:
ldr x8, [sp, #24]
add x9, x8, #0x4
str x9, [sp, #24]
ldr w8, [x8]
ldr x9, [sp, #16]
add x10, x9, #0x4
str x10, [sp, #16]
str w8, [x9]
b .Ltmp8
.Ltmp10:
b .Ltmp11
.Ltmp11:
b .Ltmp12
.Ltmp12:
ldr x8, [sp, #16]
ldr x9, [sp, #40]
add x9, x9, #0x18
subs x8, x8, x9
mov x9, #0x4 // #4
sdiv x9, x8, x9
mov w8, w9
ldr x10, [sp, #40]
str w9, [x10, #20]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp14
b .Ltmp13
.Ltmp13:
ldr x8, [sp, #40]
str wzr, [x8, #24]
b .Ltmp14
.Ltmp14:
add sp, sp, #0x30
ret