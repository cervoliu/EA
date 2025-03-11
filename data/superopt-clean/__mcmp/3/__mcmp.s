L0:
ldr w10, [x0, 20]
mov x8, x0
ldrsw x9, [x1, 20]
subs w0, w10, w9
b.eq L1
ret
L1:
lsl x9, x9, 2
add x8, x8, 24
add x10, x9, x1
add x9, x8, x9
add x10, x10, 20
L2:
ldr w11, [x9, -4]!
ldr w12, [x10]
b.ne L3
cmp w11, w12
sub x10, x10, 4
cmp x9, x8
b.hi L2
mov w0, wzr
ret
L3:
mov w8, -1
cneg w0, w8, hs
ret