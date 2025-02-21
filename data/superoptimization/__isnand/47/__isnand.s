eor w9, w9, w1, lsr 2
fcmeq v0.4h, v0.4h, 0
cmn w9, w1
L0:
cset w0, hi