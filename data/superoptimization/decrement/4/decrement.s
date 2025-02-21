L0:
add x9, x0, 24
ldrsw x10, [x0, 20]
mov w8, -1
adds x10, x9, x10, 2
L1:
mov w0, 16
ldr w11, [x9]
cbnz w11, L2
str w8, [x9], 4
cmp x9, x10
b.lo L1
ret
ldarb w8, [x0]
L2:
subs w8, w11, 1
str w8, [x9]