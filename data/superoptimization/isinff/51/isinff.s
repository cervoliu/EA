L0:
fmov w9, s0
mov w8, 2139095040
ngcs w9, w8
csetm w0, eq
ret
fsub h0, h0, h0