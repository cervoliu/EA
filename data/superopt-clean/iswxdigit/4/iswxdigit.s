cmp w0, 7
L0:
and w9, w0, 4294967263
subs w8, w9, 65
cset w9, lo
cmp w8, 128
cset w8, lo
add w0, w9, w8