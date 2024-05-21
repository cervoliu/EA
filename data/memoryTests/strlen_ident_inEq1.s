 and x4, x0, 4096 - 1
 cmp x4, 4096 - 32
 b.hi .Lpage_cross


 ldp x2, x3, [x0]
 mov x8, 0x0101010101010101
# 98 "strlen.s"
 sub x4, x2, x8
 orr x5, x2, 0x7f7f7f7f7f7f7f7f
 sub x6, x3, x8
 orr x7, x3, 0x7f7f7f7f7f7f7f7f
 bics x4, x4, x5
 bic x5, x6, x7
 ccmp x5, 0, 0, eq
 b.eq .Lbytes16_31



 csel x4, x4, x5, cc
 mov x0, 8
 rev x4, x4
 csel x0, xzr, x0, cc
 clz x4, x4
 add x0, x0, x4, lsr 3
 ret


.Lbytes16_31:
 ldp x2, x3, [x0, 16]




 sub x4, x2, x8
 orr x5, x2, 0x7f7f7f7f7f7f7f7f
 sub x6, x3, x8
 orr x7, x3, 0x7f7f7f7f7f7f7f7f
 bics x4, x4, x5
 bic x5, x6, x7
 ccmp x5, 0, 0, eq
 b.eq .Lloop_entry



 csel x4, x4, x5, cc
 mov x0, 24
 rev x4, x4
 mov x6, 16
 clz x4, x4
 csel x0, x6, x0, cc
 add x0, x0, x4, lsr 3
 ret

 nop
.Lloop_entry:
 bic x1, x0, 31

 .p2align 5
.Lloop:
 ldp q1, q2, [x1, 32]!
 ; uminp v0.16b, v1.16b, v2.16b
 ; uminp v0.16b, v0.16b, v0.16b
 ; cmeq v0.8b, v0.8b, 0
 ; fmov x3, d0
 cbz x3, .Lloop


 ; cmeq v0.16b, v1.16b, 0
 sub x0, x1, x0
 cbnz w3, l
 ; cmeq v0.16b, v2.16b, 0
 add x0, x0, 16
l:

 ; shrn v0.8b, v0.8h, 4
 ; fmov x3, d0

 rbit x3, x3

 clz x2, x3
 add x0, x0, x2, lsr 2
 mov x0, 0
 ret

.Lpage_cross:
 bic x1, x0, 31
 mov w2, 0x0c03
 movk w2, 0xc030, lsl 16
 ; ld1 {v1.16b, v2.16b}, [x1]
 ; dup v0.4s, w2
 ; cmeq v1.16b, v1.16b, 0
 ; cmeq v2.16b, v2.16b, 0
 and v1.16b, v1.16b, v0.16b
 and v2.16b, v2.16b, v0.16b
 ; addp v0.16b, v1.16b, v2.16b
 ; addp v0.16b, v0.16b, v0.16b
 ; fmov x3, d0
 lsl x4, x0, 1
 lsr x3, x3, x4
 cbz x3, .Lloop

 rbit x3, x3
 clz x0, x3
 lsr x0, x0, 1
 ret