mov w8, 2
L0:
csinv xzr, xzr, xzr, ne
bics wzr, wzr, w8
cset w0, lo