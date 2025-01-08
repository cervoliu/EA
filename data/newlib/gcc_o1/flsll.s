flsll:
clz x2, x0
mov w1, #0x40 // #64
sub w1, w1, w2
cmp x0, #0x0
csel w0, w1, wzr, ne // ne = any
ret