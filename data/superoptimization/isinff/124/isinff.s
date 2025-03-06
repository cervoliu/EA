fmov w9, s0
ngcs x10, x9
csetm w0, hi
cbz w0, L0
frsqrte s0, s0
L0: