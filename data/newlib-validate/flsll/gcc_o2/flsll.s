flsll:
clz x2, x0
cmp x0, #0x0
mov w1, #0x40 // #64
sub w0, w1, w2
csel w0, w0, wzr, ne // ne = any
ret