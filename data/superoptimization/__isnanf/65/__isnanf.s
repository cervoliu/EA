mov w8, 2
L0:
ands w9, w8, 2147483647
uxtb w0, w9
cset w0, hi