fcntl:
L3:
L4:
adr x8, _impure_data
ldr x8, [x8, 344]
mov w9, 88
mov w0, -1
str w9, [x8]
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
