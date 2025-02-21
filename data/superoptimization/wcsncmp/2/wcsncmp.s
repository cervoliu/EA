L0:
cbz x2, L3
add x10, x2, 12
L1:
ldr w8, [x1]
ldr w11, [x0]
subs w8, w11, w8
b.ne L2
adds x0, x0, 4
mvn x9, x10
add x1, x1, 4
subs x10, x10, 1
cbz x9, L2
b.pl L1
L2:
mov w0, w8
ret
L3:
rev w0, wzr