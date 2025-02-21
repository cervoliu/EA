mov w8, 2139095040
fmov w9, s0
umlsl2 v0.2d, v0.4s, v0.4s[0]
cmn w9, w8
L0:
csetm w0, eq
sqshrun v0.8b, v0.8h, lsr 7