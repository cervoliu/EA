L0:
fmov w9, s0
mov w8, -48
cmp w9, w8
csetm w0, vs
ret
shll2 v0.8h, v0.16b, lsl 8
fneg h0, h0