wcschr:
sub sp, sp, #0x20
str x0, [sp, #16]
str w1, [sp, #12]
ldr x8, [sp, #16]
str x8, [sp]
b .Ltmp0
.Ltmp0:
ldr x8, [sp]
ldr w8, [x8]
ldr w9, [sp, #12]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr x8, [sp]
str x8, [sp, #24]
b .Ltmp5
.Ltmp2:
b .Ltmp3
.Ltmp3:
ldr x8, [sp]
add x9, x8, #0x4
str x9, [sp]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp0
b .Ltmp4
.Ltmp4:
str xzr, [sp, #24]
b .Ltmp5
.Ltmp5:
ldr x0, [sp, #24]
add sp, sp, #0x20
ret