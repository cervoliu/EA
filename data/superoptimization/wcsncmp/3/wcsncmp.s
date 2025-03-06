cbnz x2, L1
b L3
L0:
L1:
ldr w8, [x1]
ldr w11, [x0]
subs w8, w11, w8
b.ne L2
ldursh w13, [x1]
tbz w13, 4, L2
adds x0, x0, 4
adds x1, x1, 4
b.lo L0
L2:
mov w0, w8
ret
L3:
negs w0, w2