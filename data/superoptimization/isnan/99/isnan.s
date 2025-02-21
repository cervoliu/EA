uaddlp v0.2s, v0.4h
cset w10, ne
cmp w9, w10
sqdmull2 v0.2d, v0.4s, v0.4s[0]
L0:
cset w0, gt