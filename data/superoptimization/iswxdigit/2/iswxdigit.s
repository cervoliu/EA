L0:
sub w8, w0, 48
and w9, w0, 4294967263
cmp w8, 6
cset w9, lo
cmp w8, 32
cset w8, lo
orr w0, w9, w8
ret