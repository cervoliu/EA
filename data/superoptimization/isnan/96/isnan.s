L0:
fcmeq h0, h0, h0
fcmeq v0.2d, v0.2d, 0
mov w8, 2146435072
cset w10, mi
cmp w10, w8
csetm w0, hi