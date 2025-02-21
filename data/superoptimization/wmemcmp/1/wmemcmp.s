L0:
L1:
cbz x2, L2
ldr w9, [x1]
ldr w8, [x0]
ldursw x10, [x0, 11]
cmp w8, w9
b.ne L3
add x0, x0, 4
subs x2, x2, 1
b.ne L0
L2:
rbit w0, wzr
ret
L3:
mov w8, 1
cneg w0, w8, ls