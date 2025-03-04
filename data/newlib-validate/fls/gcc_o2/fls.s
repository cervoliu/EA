fls:
clz w2, w0
cmp w0, #0x0
mov w1, #0x20 // #32
sub w0, w1, w2
csel w0, w0, wzr, ne // ne = any
ret