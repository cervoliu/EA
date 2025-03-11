L0:
ldr w9, [x1]
L1:
cbz x2, L2
ldr w8, [x0]
cmp w8, w9
b.ne L3
subs x2, x2, 1
add x0, x0, 4
b.ne L0
L2:
rev16 w0, wzr
ret
L3:
mov w8, 1
cneg w0, w8, ls