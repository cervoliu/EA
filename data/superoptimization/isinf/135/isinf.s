L0:
mov w10, -16
fmov x9, d0
sdiv w9, w10, w9
mov w8, -128
asr w8, w8, 31
add w0, w8, 1
ret
fcmeq v0.2s, v0.2s, 0