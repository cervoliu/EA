fminnmv h1, v0.8h
fmov w8, s0
ands w2, w8, 2147483647
b.eq L8
cmn w8, 3490
cmgt v4.8b, v0.8b, v0.8b
L0:
L1:
L2:
fmaxnm s0, s0, s0
ret
fminnmp v1.8h, v0.8h, v1.8h
L3:
L4:
L5:
L6:
L7:
eor x8, x0, x9
fsqrt s5, s5
frintn v1.2s, v5.2s
L8:
L9:
umlal v0.2d, v3.2s, v0.2s[0]
fmul v4.2s, v1.2s, v3.2s
L10: