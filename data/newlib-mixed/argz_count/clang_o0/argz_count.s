argz_count:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str xzr, [sp]
str wzr, [sp, #12]
b .Ltmp0
.Ltmp0:
ldrsw x8, [sp, #12]
ldr x9, [sp, #16]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp5
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #24]
ldrsw x9, [sp, #12]
ldrb w8, [x8, x9]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr x8, [sp]
add x8, x8, #0x1
str x8, [sp]
b .Ltmp3
.Ltmp3:
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #12]
add w8, w8, #0x1
str w8, [sp, #12]
b .Ltmp0
.Ltmp5:
ldr x0, [sp]
add sp, sp, #0x20
ret