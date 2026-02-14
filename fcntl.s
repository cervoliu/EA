fcntl:
L3:
stp x29, x30, [sp, -16]!
mov x29, sp
bl L4
mov x8, x0
mov w9, 88
mov w0, -1
str w9, [x8]
ldp x29, x30, [sp], 16
ret
L4:
L5:
adr x8, _impure_data
ldr x0, [x8, 344]
ret
.data
.global _impure_data
_impure_data:
.space 344
.global _impure_ptr
_impure_ptr:
.space 8
.global __sf
__sf:
.space 528
