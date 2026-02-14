wcswidth:
L1:
stp x29, x30, [sp, -48]!
str x7, [sp, 16]
mov x29, sp
stp x20, x19, [sp, 32]
mov w19, wzr
cbz x0, L3
cbz x1, L3
mov x20, x0
mov w19, wzr
sub x8, x1, 1
L2:
ldr w0, [x20]
mov x7, x8
bl L15
tbnz w0, 31, L4
ldr w8, [x20], 4
add w19, w0, w19
cbz w8, L3
sub x8, x7, 1
cbnz x7, L2
L3:
mov w0, w19
ldr x7, [sp, 16]
ldp x20, x19, [sp, 32]
ldp x29, x30, [sp], 48
ret
L4:
mov w19, -1
mov w0, w19
ldr x7, [sp, 16]
ldp x20, x19, [sp, 32]
ldp x29, x30, [sp], 48
ret
L5:
L6:
cmp w0, 255
b.gt L7
adr x8, _ctype_
add x8, x8, w0, sxtw 
ldrb w8, [x8, 1]
and w0, w8, 32
ret
L7:
mov w0, wzr
ret
L8:
L9:
mov x1, xzr
b L5
L10:
L11:
cmp w0, 255
b.gt L12
adr x8, _ctype_
mov w9, 151
add x8, x8, w0, sxtw 
ldrb w8, [x8, 1]
and w0, w8, w9
ret
L12:
mov w0, wzr
ret
L13:
L14:
mov x1, xzr
b L10
L15:
L16:
stp x29, x30, [sp, -32]!
str x19, [sp, 16]
mov x29, sp
mov w19, w0
bl L13
cbz w0, L17
mov w0, 1
ldr x19, [sp, 16]
ldp x29, x30, [sp], 32
ret
L17:
mov w0, w19
bl L8
cmp w0, 0
cset w8, eq
cmp w19, 0
cset w9, ne
and w8, w9, w8
sbfx w0, w8, 0, 1
ldr x19, [sp, 16]
ldp x29, x30, [sp], 32
ret
.data
.global _ctype_
_ctype_:
.space 257
