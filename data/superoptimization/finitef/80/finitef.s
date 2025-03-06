mov w8, -6
rev64 w2, w8
bics wzr, w8, w10
L0:
cset w0, le