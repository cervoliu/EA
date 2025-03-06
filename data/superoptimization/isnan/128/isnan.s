L0:
cmeq v0.16b, v0.16b, 0
cset w10, lt
mov w8, -8
uaddl v0.2d, v0.2s, v0.2s
tst w10, w8
cset w0, hi