L0:
add w8, w0, 48
and w9, w0, 4294967263
cmp w8, 6
sub w8, w9, 65
cmp w8, 10
cset w9, lo
cset w8, lo
orr w0, w9, w8
ret
ldurb w0, [x2]