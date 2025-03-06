subs w0, w0, w1, lsr 24
usubw v0.2d, v0.2d, v0.2s
adcs w1, w8, w1
movk x9, 12
fneg h0, h0
L0:
cset w0, eq