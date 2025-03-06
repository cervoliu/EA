cmhi v0.2d, v0.2d, v0.2d
fmov x9, d0
uxth w0, w9
fcmge v0.8h, v0.8h, 0
cbz w9, L0
fcmeq v0.8h, v0.8h, 0
fabd d0, d0, d0
L0: