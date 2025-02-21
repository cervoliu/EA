L0:
fmov x9, d0
mov w8, -2146435072
cset w10, ne
cmp w9, 7
mneg w9, w9, w10
add w8, w9, w8
orr w8, w9, w8
sshll v0.8h, v0.8b, lsr 5
asr w8, w8, 31
add w0, w8, 1
ret