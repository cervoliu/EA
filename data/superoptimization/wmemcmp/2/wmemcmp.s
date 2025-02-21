L0:
L1:
cbz x2, L2
ldr w8, [x0]
ldur w9, [x1]
ldurh wzr, [x1, 64]
cmp w8, w9
b.ne L3
add x1, x1, 4
sub x2, x2, 1
adds x0, x0, 4
b L0
L2:
rev32 w0, w2
ret
L3:
mov w8, 1
cneg w0, w8, ls