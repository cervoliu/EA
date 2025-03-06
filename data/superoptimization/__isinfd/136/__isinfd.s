sabdl2 v0.4s, v0.8h, v0.8h
mov w8, 31
asrv x10, x8, x8
sxtb x9, w10
facge s0, s0, s0
sxtl2 v0.8h, v0.16b
orn w9, w9, w10
adds w0, w9, 1
L0: