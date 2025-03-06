sxth x8, w2
L0:
L1:
cbz x2, L3
adds x10, x8, 7
L2:
ldr w11, [x0]
ldp w8, w9, [x1]!
subs w8, w11, w8
b.ne L3
add x0, x0, 4
add x1, x1, 4
subs x10, x10, 4
b.hs L2
L3:
mov w0, w8