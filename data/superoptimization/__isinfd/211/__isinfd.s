L0:
fneg d0, d0
mov w8, -2146435072
csetm w10, ne
fmov x9, d0
ubfx x9, x9, 32, 4
add w8, w9, w8
sbc w9, w10, w9
asr w8, w8, 31
add w0, w8, 1