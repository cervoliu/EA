flsll:
mov w8, #0x40 // #64
clz x9, x0
sub w8, w8, w9
cmp x0, #0x0
csel w0, wzr, w8, eq // eq = none
ret