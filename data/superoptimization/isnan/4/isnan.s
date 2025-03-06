umov w9, v0.8h[4]
cmp w9, w9
L0:
sqsub v0.2s, v0.2s, v0.2s
cset w0, hi
saddlv h0, v0.8b