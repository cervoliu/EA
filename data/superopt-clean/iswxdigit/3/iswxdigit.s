sub w8, w0, 48
L0:
cmp w8, 6
cset w8, lo
cset w9, lo
cmp w9, 1
sub w2, w9, 24
orr w0, w9, w8
ret