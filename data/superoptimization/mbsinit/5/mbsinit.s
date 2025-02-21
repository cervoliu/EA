L0:
cbz x0, L1
ldtrh w8, [x0]
cmp w0, 0
cset w0, eq
ret
L1:
mov w0, 1
ret