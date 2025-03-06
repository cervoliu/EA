L0:
ldp w9, w10, [x0, 12]
sub w9, w9, 1
asr w9, w9, w10
adds x10, x0, 600
str x10, [x0, 600]
str x10, [x0, 608]
mov w8, 6
cmp w9, 3
csel w8, w9, w8, hs
str w8, [x0, 596]