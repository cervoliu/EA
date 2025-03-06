fmov x9, d0
smaxv b0, v0.8b
uhadd v0.2s, v0.2s, v0.2s
cmp w9, w0
L0:
csetm w0, vs