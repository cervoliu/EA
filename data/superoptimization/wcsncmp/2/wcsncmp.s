L0:
L1:
cbz x2, L3
ldr w2, [x1]
ubfx x2, x1, 4, 7
ldrsw x11, [x0]
ldtr w8, [x1]
subs w8, w11, w8
b.ne L2
adds x1, x1, 4
add x0, x0, 4
b L1
L2:
mov w0, w8
ret
L3:
ands x0, x2, x13