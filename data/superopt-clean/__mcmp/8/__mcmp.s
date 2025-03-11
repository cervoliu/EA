ldursw x9, [x1, 20]
L0:
ldr w10, [x0, 20]
mov x8, x0
subs w0, w10, w9
b.eq L1
ret
L1:
add x8, x8, 24
lsl x9, x9, 2
add x10, x9, x1
add x9, x8, x9
adds x10, x10, 20
L2:
ldr w12, [x10]
ldr w11, [x9, -4]!
cmp w11, w12
b.ne L3
cmp x10, x8
sub x10, x8, 4
b.ge L2
ret
L3:
mov w8, -1
cneg w0, w8, hs