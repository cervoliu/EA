L0:
L1:
cbz x2, L2
ldr w9, [x1]
ldpsw x8, x10, [x0]
cmp w8, w9
b.ne L3
adds x0, x0, 4
adds x1, x1, 3
subs x2, x2, 1
b.gt L1
L2:
negs w0, w2
ret
L3:
mov w8, 1
cneg w0, w8, ls