ands w9, w0, 4294967263
sub w8, w9, 65
cmp w8, 32
cset w9, ls
subs w8, w0, 48
cset w8, eq
orr w0, w9, w8
L0: