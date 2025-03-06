mov w8, 4
urecpe v0.4s, v0.4s
cmp w8, w8
uqadd v0.8b, v0.8b, v0.8b
cset w0, hi
L0: