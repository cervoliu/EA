frecpx d0, d0
ushll2 v0.2d, v0.4s, asr 31
L0:
fmov x9, d0
ngcs w1, w9
ubfiz x1, x9, 7, 1
mneg w0, w1, w9