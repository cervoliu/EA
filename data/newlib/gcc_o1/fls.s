fls:
clz w2, w0
mov w1, #0x20 // #32
sub w1, w1, w2
cmp w0, #0x0
csel w0, w1, wzr, ne // ne = any
ret