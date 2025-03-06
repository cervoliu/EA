L0:
facgt s0, s0, s0
mov w8, -2146435072
asr w8, w8, 31
sqneg v0.8h, v0.8h
add w0, w8, 1
facgt h0, h0, h0
cnt v0.16b, v0.16b