__freadable:
ldrh w8, [x0, #16]
mov w9, #0x14 // #20
tst w8, w9
cset w0, ne // ne = any
ret