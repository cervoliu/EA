; 将数组前16个字节赋值，并计算他们的和
; 与原版不同的是，这里是4个4个赋值

main:
    mov x0, 0x1000    ; x0 是存储区的起始地址
    mov x1, 16        ; x1 是要处理的字节数
    mov x2, x0        ; x2 是当前处理的字节的地址
    mov x3, 4         ; 每次修改4位，总共移动4次
    movz x4, 0x6464, lsl 16
    movk x4, 0x6464   ; x4 = 0x64646464
    mov x5, 0         ; x5 是字节之和

set_loop:
    cmp x3, 0         ; 检查是否还有剩余字节
    beq sum_loop      ; 如果没有剩余字节，跳转到 sum_loop
    str w4, [x2], 4  ; 将 x4 的值存储到 x2 指向的地址，并将 x2 加 4
    sub x3, x3, 1     ; 将 x3 减 1
    b set_loop        ; 跳转到 set_loop

sum_loop:
    cmp x1, 0         ; 检查是否还有剩余字节
    beq end           ; 如果没有剩余字节，跳转到 end
    ldrb w6, [x0], 1  ; 加载 x0 指向的字节到 w6，并将 x0 加 1
    add x5, x5, x6    ; 将 w6 加到 x5
    sub x1, x1, 1     ; 将 x1 减 1
    b sum_loop        ; 跳转到 sum_loop

end:
    mov x0, x5        ; 将结果放到 x0
    ret               ; 返回