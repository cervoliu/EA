L0:
mov w8, -2146435072
asr w8, w8, 31
fmov x9, d0
add w0, w8, 1
mvn v0.8b, v0.8b
frsqrte h0, h0