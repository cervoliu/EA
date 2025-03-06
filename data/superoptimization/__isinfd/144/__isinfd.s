L0:
fminnmv s0, v0.4s
mov w8, -2146435072
fmov x9, d0
asr w8, w8, 31
eor x10, x8, x9, lsl 8
ushl v0.8h, v0.8h, v0.8h
adds w0, w8, 1