dbm_delete:
sub sp, sp, #0x20
stp x29, x30, [sp, #16]
add x29, sp, #0x10
sxtw x8, w2
ldr x9, [x0, #16]
mov w2, wzr
stp x1, x8, [sp]
mov x1, sp
blr x9
ldp x29, x30, [sp, #16]
cmp w0, #0x0
csetm w0, ne // ne = any
add sp, sp, #0x20
ret