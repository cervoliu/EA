nan:
.Ltmp0:
sub sp, sp, #0x10
str x0, [sp, #8]
adrp x8, .Ltmp0
ldr d0, [x8]
str d0, [sp]
ldr d0, [sp]
add sp, sp, #0x10
ret