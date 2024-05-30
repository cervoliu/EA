;相比于原版，进行了指令重排，这个应该是正确的

strcmp:
    ; 输入参数： x0: 指向第一个字符串的指针
    ;           x1: 指向第二个字符串的指针
    ; 输出：     x0: 比较结果

    ; 将字符串的指针分别存储到寄存器 x4 和 x5 中
    mov x4, x0    ; x4 存储第一个字符串的指针
    mov x5, x1    ; x5 存储第二个字符串的指针

loop_start:
    ; 加载字符串元素到寄存器 w2 和 w3 中
    ldrb w2, [x4], 1   ; 加载 x4 指向的内存地址处的字符到 w2，同时 x4 增加 1 字节，指向下一个字符
    ldrb w3, [x5], 1   ; 加载 x5 指向的内存地址处的字符到 w3，同时 x5 增加 1 字节，指向下一个字符

    ; 检查是否到达字符串的末尾
    cmp w2, 0
    bne not_end_first ; 如果第一个字符串没有到达末尾，跳转到 not_end_first

    cmp w3, 0
    bne less ; 如果第二个字符串没有到达末尾，返回 -1

    ; 如果两个字符串都到达末尾，且所有字符都相等，返回 0
    mov x0, 0
    ret

not_end_first:
    cmp w3, 0
    bne not_end_second ; 如果第二个字符串没有到达末尾，跳转到 not_end_second

    ; 如果第一个字符串没有到达末尾，返回 1
    mov x0, 1
    ret

not_end_second:
    ; 比较两个字符
    cmp w2, w3
    bgt greater   ; 如果第一个字符大于第二个字符，跳转到 greater
    blt less      ; 如果第一个字符小于第二个字符，跳转到 less

    ; 如果两个字符相等，回到循环开始处
    b loop_start

greater:
    ; 如果第一个字符串大于第二个字符串，返回 1
    mov x0, 1
    ret

less:
    ; 如果第一个字符串小于第二个字符串，返回 -1
    mov x0, -1
    ret