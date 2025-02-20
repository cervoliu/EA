wmemcmp:
sub sp, sp, #0x30
str x0, [sp, #32]
str x1, [sp, #24]
str x2, [sp, #16]
str xzr, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #8]
ldr x9, [sp, #16]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp5
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #32]
ldr w8, [x8]
ldr x9, [sp, #24]
ldr w9, [x9]
subs w8, w8, w9
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #32]
ldr w8, [x8]
ldr x9, [sp, #24]
ldr w9, [x9]
subs w8, w8, w9
cset w8, hi // hi = pmore
and w9, w8, #0x1
mov w8, #0xffffffff // #-1
ands w9, w9, #0x1
csinc w8, w8, wzr, eq // eq = none
str w8, [sp, #44]
b .Ltmp6
.Ltmp3:
ldr x8, [sp, #32]
add x8, x8, #0x4
str x8, [sp, #32]
ldr x8, [sp, #24]
add x8, x8, #0x4
str x8, [sp, #24]
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #8]
add x8, x8, #0x1
str x8, [sp, #8]
b .Ltmp0
.Ltmp5:
str wzr, [sp, #44]
b .Ltmp6
.Ltmp6:
ldr w0, [sp, #44]
add sp, sp, #0x30
ret