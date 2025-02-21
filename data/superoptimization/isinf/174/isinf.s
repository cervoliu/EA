smin v1.4s, v0.4s, v0.4s
frintz v1.2s, v0.2s
mov w8, -2146435072
sub v0.8h, v0.8h, v0.8h
pmul v1.8b, v1.8b, v0.8b
fmaxnmp v1.8h, v0.8h, v0.8h
asr w8, w8, 31
add w0, w8, 1
L0: