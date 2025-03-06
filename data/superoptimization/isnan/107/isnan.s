L0:
sshr v0.16b, v0.16b, asr 2
fmov x9, d0
mov w8, -16
cmp w9, w8
bfi x9, x9, 32, 31
csetm w0, hi