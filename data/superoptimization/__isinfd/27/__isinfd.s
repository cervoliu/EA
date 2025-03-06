mov w8, -64
fcmgt h0, h0, h0
asr w8, w8, 31
facge s0, s0, s0
sqxtun2 v0.4s, v0.2d
add w0, w8, 1
L0: