fls:
mov w8, #0x20 // #32
clz w9, w0
sub w8, w8, w9
cmp w0, #0x0
csel w0, wzr, w8, eq // eq = none
ret