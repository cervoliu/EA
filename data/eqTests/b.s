    cmp x0, x1
    cmp x0, x1         ; 冗余指令，用于测试优化效果
    b.ne l
    add x0, x0, #1
l:
    add x0, x0, x1