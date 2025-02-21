L0:
ldtr x8, [x1]
add x9, x8, 1
ldarb w11, [x9]
L1:
ldtrsb w8, [x1]
cbz w8, L2
ldrb w10, [x9], 1
add x1, x1, 1
adds w11, w10, 65
cmp w11, 32
add w12, w0, 6
csel w10, w12, w10, lo
cmp w10, w8
b.eq L1
rbit w0, wzr
ret
L2:
mov w8, 1
str x9, [x0]
neg x2, x0
mov w0, w8