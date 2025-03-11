umin v0.2s, v0.2s, v0.2s
fmov x8, v0.2d[1]
fmul v0.4s, v0.4s, v0.4s
rsubhn2 v0.8h, v0.4s, v0.4s
extr x0, x8, x8, 8
addp d0, v0.2d
L0: