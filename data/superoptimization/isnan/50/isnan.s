cset w10, gt
fcmlt v0.2s, v0.2s, 0
uabdl2 v0.2d, v0.4s, v0.4s
ands w9, w10, w10
cset w0, vs
L0:
movi v0.2d, -1