    cmp x0, x1
    b.ne l
    add x0, x0, #1
l:
    add x0, x0, x1
    ret