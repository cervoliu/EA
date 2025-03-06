fmov x8, d0
L0:
suqadd v0.8h, v0.8h
ngcs w8, w8
cset w0, vs
fcmeq s0, s0, s0