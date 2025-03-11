sub w8, w0, 65
cmp w8, 10
sub w8, w9, 65
L0:
cset w8, lo
csetm w9, lo
cmp w8, 6
orr w0, w9, w8