mov w9, 64
bics w2, w8, w9
urecpe v8.4s, v0.4s
L0:
cset w0, ls