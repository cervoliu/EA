sub w8, w0, 48
and w9, w0, 32
cmp w8, 65
cset w9, ls
cmp w8, 24
cset w8, lo
orr w0, w9, w8
L0: