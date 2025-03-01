labs:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
cmp x0, #0x0
b.ge .Ltmp0  // b.tcont
ldr x0, [sp, #8]
neg x0, x0
str x0, [sp, #8]
.Ltmp0:
ldr x0, [sp, #8]
add sp, sp, #0x10
ret