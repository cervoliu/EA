; 和原版相比，这里是反过来存的
; 输入参数： x0: 指向一个整数数组的指针
;           x1: 数组的长度
; 输出：     内存：数组中的每个元素都被加 1

add_one_to_each_element_reverse:
    mov x1, 10
    sub x2, x1, 1    ; 初始化数组的索引为数组长度减一

loop_start:
    cmp x2, 0        ; 检查是否已经处理完所有元素
    blt loop_end     ; 如果已经处理完所有元素，跳转到 loop_end

    ; 加载数组元素到寄存器 x3 中
    ldr w3, [x0, x2, lsl #2]

    ; 将元素加 1
    add w3, w3, 1

    ; 将结果写回内存
    str w3, [x0, x2, lsl #2]

    ; 处理下一个元素
    sub x2, x2, 1
    b loop_start

loop_end:
    ret