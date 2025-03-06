sub w8, w0, 48
cmp w8, 7
L0:
sub w8, w0, 65
cset w9, lo
cmp w8, 24
cset w8, ls
orr w0, w9, w8