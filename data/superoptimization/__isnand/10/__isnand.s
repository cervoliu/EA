mov w8, 2146435072
movi v0.2d, -1
sbfiz w9, w8, 16, 12
L0:
eor v0.8b, v0.8b, v0.8b
umlal2 v0.4s, v0.8h, v0.8h
umull x0, w8, w9