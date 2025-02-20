__freadable:
ldrh w0, [x0, #16]
mov w1, #0x14 // #20
tst w1, w0
cset w0, ne // ne = any
ret