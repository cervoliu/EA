__trailz_D2A:
L0:
L1:
stp x29, x30, [sp, -32]!
str x19, [sp, 16]
mov x29, sp
ldrsw x8, [x0, 20]
cmp w8, 1
b.lt L3
add x8, x0, x8, lsl 2
mov w19, wzr
add x8, x8, 24
add x9, x0, 24
L2:
ldr w10, [x9]
cbnz w10, L5
add w19, w19, 32
add x9, x9, 4
cmp x9, x8
b.lo L2
b L4
L3:
mov w19, wzr
L4:
mov w0, w19
ldr x19, [sp, 16]
ldp x29, x30, [sp], 32
ret
L5:
rbit w11, w10
clz w12, w11
add w19, w12, w19
mov w0, w19
ldr x19, [sp, 16]
ldp x29, x30, [sp], 32
ret
