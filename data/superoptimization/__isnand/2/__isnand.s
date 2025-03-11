fmov s0, w1
ubfiz x1, x9, 32, 31
saddlv d0, v0.4s
cmn w9, 64
mov w8, 10
L0:
cset w0, hi