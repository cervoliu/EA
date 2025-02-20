__mcmp:
sub sp, sp, #0x40
str x0, [sp, #48]
str x1, [sp, #40]
ldr x8, [sp, #48]
ldr w8, [x8, #20]
str w8, [sp, #4]
ldr x8, [sp, #40]
ldr w8, [x8, #20]
str w8, [sp]
ldr w9, [sp]
ldr w8, [sp, #4]
subs w8, w8, w9
str w8, [sp, #4]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #4]
str w8, [sp, #60]
b .Ltmp8
.Ltmp1:
ldr x8, [sp, #48]
add x8, x8, #0x18
str x8, [sp, #24]
ldr x8, [sp, #24]
ldrsw x9, [sp]
add x8, x8, x9, lsl #2
str x8, [sp, #32]
ldr x8, [sp, #40]
add x8, x8, #0x18
str x8, [sp, #8]
ldr x8, [sp, #8]
ldrsw x9, [sp]
add x8, x8, x9, lsl #2
str x8, [sp, #16]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #32]
subs x9, x8, #0x4
str x9, [sp, #32]
ldur w8, [x8, #-4]
ldr x9, [sp, #16]
subs x10, x9, #0x4
str x10, [sp, #16]
ldur w9, [x9, #-4]
subs w8, w8, w9
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #32]
ldr w8, [x8]
ldr x9, [sp, #16]
ldr w9, [x9]
subs w8, w8, w9
cset w8, cc // cc = lo, ul, last
and w9, w8, #0x1
mov w8, #0x1 // #1
ands w9, w9, #0x1
csinv w8, w8, wzr, eq // eq = none
str w8, [sp, #60]
b .Ltmp8
.Ltmp4:
ldr x8, [sp, #32]
ldr x9, [sp, #24]
subs x8, x8, x9
cset w8, hi // hi = pmore
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
b .Ltmp7
.Ltmp6:
b .Ltmp2
.Ltmp7:
str wzr, [sp, #60]
b .Ltmp8
.Ltmp8:
ldr w0, [sp, #60]
add sp, sp, #0x40
ret