cbz x0, L1
ldursh w1, [x0]
L0:
ldaxr w2, [x0]
adds w1, w2, w2, 8
cset w0, eq
ret
L1:
mov w0, 1