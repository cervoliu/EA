L0:
L1:
fmov x10, d0
ubfx x9, x10, 52, 11
cmp w9, 2047
b.eq L2
lsr x8, x10, 32
cbnz w9, L4
and w8, w8, 2147483647
orr w8, w8, w10
cbz w8, L10
mov x8, 4850376798678024192
fmov d1, x8
mov w8, -50001
cmp w0, w8
fmul d0, d0, d1
b.gt L3
adrp x8, L0
ldr d1, [x8]
fmul d0, d0, d1
ret
L2:
fadd d0, d0, d0
ret
L3:
fmov x8, d0
lsr x10, x8, 32
ubfx x8, x8, 52, 11
sub w9, w8, 54
mov w8, w10
L4:
mov w10, 50001
cmp w0, w10
add w9, w9, w0
cmp w9, 2047
b.lt L7
L5:
movi v1.2d, 0
adrp x8, L0
ldr d2, [x8]
L6:
fneg v1.2d, v1.2d
mov v3.16b, v2.16b
bit v3.16b, v0.16b, v1.16b
fmul d0, d3, d2
ret
L7:
cmn w9, 1
b.lt L8
and w8, w8, 2148532223
orr w8, w8, w9, lsl 20
fmov x9, d0
bfi x9, x8, 32, 32
fmov d0, x9
ret
L8:
cmn w9, 54
b.gt L9
adrp x8, L0
movi v0.2d, 0
ldr d2, [x8]
b L6
L9:
mov w10, 56623104
and w8, w8, 2148532223
add w9, w10, w9, lsl 20
orr w8, w9, w8
fmov x9, d0
bfi x9, x8, 32, 32
mov x8, 4363988038922010624
fmov d0, x9
fmov d1, x8
fmul d0, d0, d1
L10:
ret