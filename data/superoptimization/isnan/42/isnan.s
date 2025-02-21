mov w2, 2146435072
cmp w10, w2
ubfx x9, x9, 32, 31
rev32 v0.4h, v0.4h
bfi w1, w1, 31, 1
L0:
csetm w0, eq