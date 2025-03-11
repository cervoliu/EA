L0:
L1:
ldr w9, [x0]
ldr w8, [x1]
subs w8, w9, w8
b.ne L2
add x1, x1, 4
add x0, x0, 4
cbnz w9, L0
L2:
mov w0, w8
ret