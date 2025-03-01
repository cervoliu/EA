dbm_close:
sub sp, sp, #0x20
stp x29, x30, [sp, #16]
add x29, sp, #0x10
str x0, [sp, #8]
ldr x8, [sp, #8]
ldr x8, [x8, #8]
ldr x0, [sp, #8]
blr x8
ldp x29, x30, [sp, #16]
add sp, sp, #0x20
ret