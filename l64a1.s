l64a:
L4:
adr x9, _impure_data
mov x8, x0
ands x10, x0, 4294967295
ldr x9, [x9, 344]
add x0, x9, 256
mov x12, x0
b.eq L9
and x12, x8, 63
adrp x11, glob1              ; 替换 adr x11, glob1
add x11, x11, :lo12:glob1
cmp x10, 64
ldrb w12, [x11, x12]
strb w12, [x9, 256]
b.hs L5
add x12, x9, 257
strb wzr, [x12]
ret
L5:
ubfx x12, x8, 6, 6
cmp x10, 4096
ldrb w12, [x11, x12]
strb w12, [x9, 257]
b.hs L6
add x12, x9, 258
strb wzr, [x12]
ret
L6:
ubfx x12, x8, 12, 6
cmp x10, 262144
ldrb w12, [x11, x12]
strb w12, [x9, 258]
b.hs L7
add x12, x9, 259
strb wzr, [x12]
ret
L7:
ubfx x12, x8, 18, 6
lsr x13, x10, 24
ldrb w12, [x11, x12]
strb w12, [x9, 259]
cbnz x13, L8
add x12, x9, 260
strb wzr, [x12]
ret
L8:
ubfx x8, x8, 24, 6
add x12, x9, 261
ldrb w13, [x11, x8]
lsr x8, x10, 30
strb w13, [x9, 260]
cbnz x8, L10
L9:
strb wzr, [x12]
ret
L10:
ldrb w8, [x11, x8]
strb w8, [x12]
ret
.data
.global _impure_data
_impure_data:
.space 344
.global _impure_ptr
_impure_ptr:
.space 8
.global __sf
__sf:
.space 528
.global glob1
glob1:
.space 65
