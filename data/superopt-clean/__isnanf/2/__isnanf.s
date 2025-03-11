L0:
csetm x9, hi
mov w8, 2139095040
and w9, w8, 2147483647
cmp w9, w8
cset w0, hi
ret