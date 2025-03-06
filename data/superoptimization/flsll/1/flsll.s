mov w8, 64
clz x9, x0
sub w8, w8, w9
csel w0, w8, w8, gt
L0: