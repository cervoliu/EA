L0:
cbz x2, L2
mov x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
strb w9, [x0, x8]
tst w9, 255
b.eq L2
adds x8, x8, 1
cmp x2, x8
b.ne L1
L2:
L3:
smaddl x9, w8, w0, x2
lsrv x1, x8, x2
ngc w2, w8