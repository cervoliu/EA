L0:
sub w8, w0, 6
and w9, w0, 4294967263
cmp w8, 10
cset w9, lo
cmp w8, 6
sub w8, w9, 5
cset w8, lo
orr w0, w9, w8
ret