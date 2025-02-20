argz_stringify:
cmp x1, #0x2
b.cc .Ltmp53  // b.lo, b.ul, b.last
sub x8, x1, #0x1
cmp x8, #0x8
b.cs .Ltmp0  // b.hs, b.nlast
mov x9, xzr
b .Ltmp54
.Ltmp0:
cmp x8, #0x10
b.cs .Ltmp1  // b.hs, b.nlast
mov x9, xzr
b .Ltmp35
.Ltmp1:
and x9, x8, #0xfffffffffffffff0
add x10, x0, #0x7
mov x11, x9
b .Ltmp3
.Ltmp2:
subs x11, x11, #0x10
add x10, x10, #0x10
b.eq .Ltmp34  // b.none
.Ltmp3:
ldur q0, [x10, #-7]
cmeq v0.16b, v0.16b, #0
umov w12, v0.b[0]
tbnz w12, #0, .Ltmp18
umov w12, v0.b[1]
tbnz w12, #0, .Ltmp19
.Ltmp4:
umov w12, v0.b[2]
tbnz w12, #0, .Ltmp20
.Ltmp5:
umov w12, v0.b[3]
tbnz w12, #0, .Ltmp21
.Ltmp6:
umov w12, v0.b[4]
tbnz w12, #0, .Ltmp22
.Ltmp7:
umov w12, v0.b[5]
tbnz w12, #0, .Ltmp23
.Ltmp8:
umov w12, v0.b[6]
tbnz w12, #0, .Ltmp24
.Ltmp9:
umov w12, v0.b[7]
tbnz w12, #0, .Ltmp25
.Ltmp10:
umov w12, v0.b[8]
tbnz w12, #0, .Ltmp26
.Ltmp11:
umov w12, v0.b[9]
tbnz w12, #0, .Ltmp27
.Ltmp12:
umov w12, v0.b[10]
tbnz w12, #0, .Ltmp28
.Ltmp13:
umov w12, v0.b[11]
tbnz w12, #0, .Ltmp29
.Ltmp14:
umov w12, v0.b[12]
tbnz w12, #0, .Ltmp30
.Ltmp15:
umov w12, v0.b[13]
tbnz w12, #0, .Ltmp31
.Ltmp16:
umov w12, v0.b[14]
tbnz w12, #0, .Ltmp32
.Ltmp17:
umov w12, v0.b[15]
tbz w12, #0, .Ltmp2
b .Ltmp33
.Ltmp18:
sturb w2, [x10, #-7]
umov w12, v0.b[1]
tbz w12, #0, .Ltmp4
.Ltmp19:
sturb w2, [x10, #-6]
umov w12, v0.b[2]
tbz w12, #0, .Ltmp5
.Ltmp20:
sturb w2, [x10, #-5]
umov w12, v0.b[3]
tbz w12, #0, .Ltmp6
.Ltmp21:
sturb w2, [x10, #-4]
umov w12, v0.b[4]
tbz w12, #0, .Ltmp7
.Ltmp22:
sturb w2, [x10, #-3]
umov w12, v0.b[5]
tbz w12, #0, .Ltmp8
.Ltmp23:
sturb w2, [x10, #-2]
umov w12, v0.b[6]
tbz w12, #0, .Ltmp9
.Ltmp24:
sturb w2, [x10, #-1]
umov w12, v0.b[7]
tbz w12, #0, .Ltmp10
.Ltmp25:
strb w2, [x10]
umov w12, v0.b[8]
tbz w12, #0, .Ltmp11
.Ltmp26:
strb w2, [x10, #1]
umov w12, v0.b[9]
tbz w12, #0, .Ltmp12
.Ltmp27:
strb w2, [x10, #2]
umov w12, v0.b[10]
tbz w12, #0, .Ltmp13
.Ltmp28:
strb w2, [x10, #3]
umov w12, v0.b[11]
tbz w12, #0, .Ltmp14
.Ltmp29:
strb w2, [x10, #4]
umov w12, v0.b[12]
tbz w12, #0, .Ltmp15
.Ltmp30:
strb w2, [x10, #5]
umov w12, v0.b[13]
tbz w12, #0, .Ltmp16
.Ltmp31:
strb w2, [x10, #6]
umov w12, v0.b[14]
tbz w12, #0, .Ltmp17
.Ltmp32:
strb w2, [x10, #7]
umov w12, v0.b[15]
tbz w12, #0, .Ltmp2
.Ltmp33:
strb w2, [x10, #8]
b .Ltmp2
.Ltmp34:
cmp x8, x9
b.eq .Ltmp53  // b.none
tbz w8, #3, .Ltmp54
.Ltmp35:
mov x10, x9
and x9, x8, #0xfffffffffffffff8
add x11, x10, x0
sub x10, x10, x9
add x11, x11, #0x3
b .Ltmp37
.Ltmp36:
adds x10, x10, #0x8
add x11, x11, #0x8
b.eq .Ltmp52  // b.none
.Ltmp37:
ldur d0, [x11, #-3]
cmeq v0.8b, v0.8b, #0
umov w12, v0.b[0]
tbnz w12, #0, .Ltmp44
umov w12, v0.b[1]
tbnz w12, #0, .Ltmp45
.Ltmp38:
umov w12, v0.b[2]
tbnz w12, #0, .Ltmp46
.Ltmp39:
umov w12, v0.b[3]
tbnz w12, #0, .Ltmp47
.Ltmp40:
umov w12, v0.b[4]
tbnz w12, #0, .Ltmp48
.Ltmp41:
umov w12, v0.b[5]
tbnz w12, #0, .Ltmp49
.Ltmp42:
umov w12, v0.b[6]
tbnz w12, #0, .Ltmp50
.Ltmp43:
umov w12, v0.b[7]
tbz w12, #0, .Ltmp36
b .Ltmp51
.Ltmp44:
sturb w2, [x11, #-3]
umov w12, v0.b[1]
tbz w12, #0, .Ltmp38
.Ltmp45:
sturb w2, [x11, #-2]
umov w12, v0.b[2]
tbz w12, #0, .Ltmp39
.Ltmp46:
sturb w2, [x11, #-1]
umov w12, v0.b[3]
tbz w12, #0, .Ltmp40
.Ltmp47:
strb w2, [x11]
umov w12, v0.b[4]
tbz w12, #0, .Ltmp41
.Ltmp48:
strb w2, [x11, #1]
umov w12, v0.b[5]
tbz w12, #0, .Ltmp42
.Ltmp49:
strb w2, [x11, #2]
umov w12, v0.b[6]
tbz w12, #0, .Ltmp43
.Ltmp50:
strb w2, [x11, #3]
umov w12, v0.b[7]
tbz w12, #0, .Ltmp36
.Ltmp51:
strb w2, [x11, #4]
b .Ltmp36
.Ltmp52:
cmp x8, x9
b.ne .Ltmp54  // b.any
.Ltmp53:
ret
.Ltmp54:
mvn x8, x9
add x9, x0, x9
add x8, x8, x1
b .Ltmp56
.Ltmp55:
subs x8, x8, #0x1
add x9, x9, #0x1
b.eq .Ltmp53  // b.none
.Ltmp56:
ldrb w10, [x9]
cbnz w10, .Ltmp55
strb w2, [x9]
b .Ltmp55