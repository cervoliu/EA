mov w8, 48
csetm w10, ge
fcmeq d0, d0, d0
L0:
ngcs w10, w8
cset w0, pl
cmeq v0.16b, v0.16b, v0.16b