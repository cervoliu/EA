L0:
sub v0.4s, v0.4s, v0.4s
fmov x9, d0
mov w8, -2146435072
cset w10, ne
bfxil x9, x9, 32, 31
asr w8, w8, 31
add w8, w9, w8
sub w9, w10, w9
mov w10, 2146435072
add w0, w8, 1
ret
sshll v1.4s, v1.4h, lsr 6