func18:
ldrh	w8, [x1]
cmp	w8, w0, uxth
b.ne	.LBB0_2
mov	w0, wzr
ret
.LBB0_2:
lsr	w8, w8, #4
mov	w0, #1
strb	w8, [x2]
ret
