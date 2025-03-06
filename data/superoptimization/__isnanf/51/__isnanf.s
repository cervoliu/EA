mov w8, 5
cmn w8, w8
faddp v0.8h, v0.8h, v0.8h
cset w0, hi
L0: