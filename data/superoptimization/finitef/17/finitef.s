fmaxnmp v0.2d, v8.2d, v9.2d
mov w8, -16
adcs wzr, w8, w1
L0:
cset w0, lt