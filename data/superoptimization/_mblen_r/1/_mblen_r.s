L0:
rev32 w0, wzr
cbz x1, L1
ldaxrb w8, [x1]
cbz w8, L1
cmn x2, 0
mov w8, -1
cneg w0, w8, ne
ret
L1:
rev32 w9, w0