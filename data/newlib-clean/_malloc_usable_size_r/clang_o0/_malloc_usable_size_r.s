_malloc_usable_size_r:
sub sp, sp, #0x20
str x0, [sp, #16]
str x1, [sp, #8]
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
str xzr, [sp, #24]
b .Ltmp6
.Ltmp1:
ldr x8, [sp, #8]
subs x8, x8, #0x10
str x8, [sp]
ldr x8, [sp]
ldr x8, [x8, #8]
ands x8, x8, #0x2
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp5
b .Ltmp2
.Ltmp2:
ldr x8, [sp]
ldr x9, [sp]
ldr x9, [x9, #8]
and x9, x9, #0xfffffffffffffffe
add x8, x8, x9
ldr x8, [x8, #8]
ands x8, x8, #0x1
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
str xzr, [sp, #24]
b .Ltmp6
.Ltmp4:
ldr x8, [sp]
ldr x8, [x8, #8]
and x8, x8, #0xfffffffffffffffc
subs x8, x8, #0x8
str x8, [sp, #24]
b .Ltmp6
.Ltmp5:
ldr x8, [sp]
ldr x8, [x8, #8]
and x8, x8, #0xfffffffffffffffc
subs x8, x8, #0x10
str x8, [sp, #24]
b .Ltmp6
.Ltmp6:
ldr x0, [sp, #24]
add sp, sp, #0x20
ret