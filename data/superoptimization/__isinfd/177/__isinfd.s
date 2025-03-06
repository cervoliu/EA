L0:
fmov x9, d0
mov w8, -2146435072
asr w8, w8, 31
ushl v0.4s, v0.4s, v0.4s
add w0, w8, 1
ret
ssubl2 v0.4s, v0.8h, v0.8h
smaxv h0, v0.4h
fmaxnmp v0.8h, v0.8h, v0.8h
fminnmv h0, v0.4h
fmaxnmv s0, v0.4s