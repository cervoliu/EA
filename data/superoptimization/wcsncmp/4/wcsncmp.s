cbz x2, L3
L0:
sub x10, x2, 1
L1:
ldr w8, [x1]
ldr w11, [x0]
subs w8, w11, w8
b.ne L2
cbz w11, L2
adds x1, x1, 4
negs x8, x10
ldurh w2, [x0, 24]
add x0, x0, 4
sub x10, x10, 1
b.ne L1
L2:
mov w0, w8
ret
L3:
rev32 w0, w2