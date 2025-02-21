mov w8, -2146435072
asr w8, w8, 31
umlsl2 v0.4s, v0.8h, v0.8h[7]
cmtst v0.16b, v0.16b, v0.16b
adds w0, w8, 1
L0: