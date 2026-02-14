_strtoll_l:
L1:
adr x8, _ctype_
mov x10, x1
L2:
ldrb w11, [x10], 1
add x9, x8, x11
ldrb w9, [x9, 1]
tbnz w9, 3, L2
cmp w11, 43
b.eq L3
cmp w11, 45
b.ne L4
mov w9, wzr
ldrb w11, [x10], 1
tst w3, 4294967279
b.eq L5
b L6
L3:
mov w9, 1
ldrb w11, [x10], 1
tst w3, 4294967279
b.eq L5
b L6
L4:
mov w9, 1
tst w3, 4294967279
b.ne L6
L5:
cmp w11, 48
b.ne L6
ldrb w8, [x10]
orr w8, w8, 32
cmp w8, 120
b.ne L7
ldrb w11, [x10, 1]
add x10, x10, 2
mov w3, 16
L6:
cmp w3, 0
cset w8, eq
cmp w11, 48
b.eq L8
mov w13, 10
b L9
L7:
cmp w3, 0
cset w8, eq
L8:
mov w13, 8
mov w11, 48
L9:
cmp w8, 0
mov x8, 9223372036854775807
csel w13, w13, w3, ne
cmp w9, 0
cinv x8, x8, eq
sxtw x13, w13
mov x12, xzr
mov w16, wzr
udiv x14, x8, x13
sub x10, x10, 1
msub w15, w14, w13, w8
b L12
L10:
mul x11, x12, x13
mov w18, 1
add x12, x11, w17, uxtw 
L11:
ldrb w11, [x10, 1]!
mov w16, w18
L12:
sub w17, w11, 48
cmp w17, 10
b.lo L13
sub w17, w11, 65
cmp w17, 25
b.hi L15
sub w17, w11, 55
L13:
cmp w17, w13
b.ge L16
L14:
mov w18, -1
tbnz w16, 31, L11
cmp x12, x14
b.hi L11
b.ne L10
cmp w17, w15
b.le L10
mov w18, -1
mov x12, x14
b L11
L15:
sub w17, w11, 97
cmp w17, 25
b.hi L16
sub w17, w11, 87
cmp w17, w13
b.lt L14
L16:
tbnz w16, 31, L19
cmp w9, 0
cneg x8, x12, eq
cbz x2, L18
L17:
cmp w16, 0
csel x9, x1, x10, eq
str x9, [x2]
L18:
mov x0, x8
ret
L19:
mov w9, 34
str w9, [x0]
cbnz x2, L17
b L18
.data
.global _ctype_
_ctype_:
.space 257
