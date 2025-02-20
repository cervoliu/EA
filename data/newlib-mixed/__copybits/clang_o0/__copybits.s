__copybits:
sub sp, sp, #0x30
str x0, [sp, #40]
str w1, [sp, #36]
str x2, [sp, #24]
ldr x8, [sp, #40]
ldr w9, [sp, #36]
subs w9, w9, #0x1
asr w9, w9, #5
add x8, x8, w9, sxtw #2
add x8, x8, #0x4
str x8, [sp, #16]
ldr x8, [sp, #24]
add x8, x8, #0x18
str x8, [sp, #8]
ldr x8, [sp, #8]
ldr x9, [sp, #24]
ldrsw x9, [x9, #20]
add x8, x8, x9, lsl #2
str x8, [sp]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #8]
ldr x9, [sp]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #8]
add x9, x8, #0x4
str x9, [sp, #8]
ldr w8, [x8]
ldr x9, [sp, #40]
add x10, x9, #0x4
str x10, [sp, #40]
str w8, [x9]
b .Ltmp0
.Ltmp2:
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #40]
ldr x9, [sp, #16]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #40]
add x9, x8, #0x4
str x9, [sp, #40]
str wzr, [x8]
b .Ltmp3
.Ltmp5:
add sp, sp, #0x30
ret