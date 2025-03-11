sub w8, w0, 48
cmp w8, 10
sub w8, w0, 65
cset w9, lo
cmp w8, 48
cset w8, ls
add w0, w9, w8
L0: