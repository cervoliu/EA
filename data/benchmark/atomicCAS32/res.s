mov w1, w2
cas w2, w3, [x0]        ;w2最终一定是原先x0内存中的值
cmp w1, w2
cset w1, eq