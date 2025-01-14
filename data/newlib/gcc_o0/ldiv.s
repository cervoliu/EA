ldiv:
sub sp, sp, #0x20
str x0, [sp, #8]
str x1, [sp]
ldr x1, [sp, #8]
ldr x0, [sp]
sdiv x0, x1, x0
str x0, [sp, #16]
ldr x0, [sp, #8]
ldr x1, [sp]
sdiv x2, x0, x1
ldr x1, [sp]
mul x1, x2, x1
sub x0, x0, x1
str x0, [sp, #24]
ldr x0, [sp, #8]
cmp x0, #0x0
b.lt .Ltmp0  // b.tstop
ldr x0, [sp, #24]
cmp x0, #0x0
b.ge .Ltmp0  // b.tcont
ldr x0, [sp, #16]
add x0, x0, #0x1
str x0, [sp, #16]
ldr x1, [sp, #24]
ldr x0, [sp]
sub x0, x1, x0
str x0, [sp, #24]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #8]
cmp x0, #0x0
b.ge .Ltmp1  // b.tcont
ldr x0, [sp, #24]
cmp x0, #0x0
b.le .Ltmp1
ldr x0, [sp, #16]
sub x0, x0, #0x1
str x0, [sp, #16]
ldr x1, [sp, #24]
ldr x0, [sp]
add x0, x1, x0
str x0, [sp, #24]
.Ltmp1:
ldp x0, x1, [sp, #16]
add sp, sp, #0x20
ret