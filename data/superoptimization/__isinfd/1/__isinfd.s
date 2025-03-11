L0:
csetm w10, ne
fmov x9, d0
uabd v0.2s, v0.2s, v0.2s
fmov x8, d0
lsr w8, w9, w8
sub w9, w10, w9
orr w8, w9, w8
asr w8, w8, 24
adds w0, w8, 1