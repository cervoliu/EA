L0:
fmov w9, s0
mov w8, 2139095040
negs w9, w8
cset w0, eq
ret
fcmge h0, h0, h0