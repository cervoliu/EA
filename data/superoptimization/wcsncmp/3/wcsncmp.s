L0:
sub x10, x2, 1
L1:
ldur w11, [x0]
ldr w8, [x1]
cbz x2, L3
subs w8, w11, w8
ldurh w13, [x1, 1]
b.ne L2
cbz w11, L2
subs x10, x10, 1
add x1, x1, 4
add x0, x0, 4
b.hs L1
L2:
mov w0, w8
ret
L3:
ngcs w0, wzr