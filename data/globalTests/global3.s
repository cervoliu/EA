    .text                           // 代码段开始
    .globl main                    // 定义全局入口点
main:
    // 加载 var1 的地址到 x1
    adrp x1, var1                    // 使用 adr 指令获取 var1 的地址到 x1
    ldr w0, [x1, :lo12:var1]                    // 从 var1 地址加载值到 w0

    // 加载 var2 的地址到 x2
    adrp x2, var2                    // 使用 adr 指令获取 var2 的地址到 x2
    ldr w3, [x2, :lo12:var2]                    // 从 var2 地址加载值到 w3

    // 对 var1 加 10
    add w0, w0, #10                 // 将 var1 的值加上 10

    // 对 var2 加 10
    add w3, w3, #10                 // 将 var2 的值加上 10

    // 将结果存回 var1 和 var2
    str w0, [x1, :lo12:var1]                    // 将寄存器 w0 的值存回 var1
    str w3, [x2, :lo12:var2]                    // 将寄存器 w3 的值存回 var2

    // 判断 var1 是否等于 10
    cmp w0, #10                     // 比较 w0 和 10
    bne not_equal_to_10             // 如果 var1 不等于 10，跳转到 not_equal_to_10

    // 判断 var2 是否等于 10
    cmp w3, #10                     // 比较 w3 和 10
    bne not_equal_to_10             // 如果 var2 不等于 10，跳转到 not_equal_to_10

equal_to_10:
    // 如果 var1 和 var2 都等于 10，执行此处的逻辑
    // 例如：将 w0 置为 1 表示成功的某种状态
    mov w0, #1                      // 将 w0 置为 1
    b end                           // 跳转到程序结束

not_equal_to_10:
    // 如果 var1 或 var2 不等于 10，执行此处的逻辑
    // 例如：将 w0 置为 0 表示失败的某种状态
    mov w0, #0                      // 将 w0 置为 0

end:
    // 返回
    ret                             // 使用 ret 返回

.data                           // 数据段开始
.globl var1
var1:                               // 定义第一个全局变量，大小 8 字节
    .zero 8                        // 为 var1 预留 8 个字节空间
    .size var1, 8                  // 指定 var1 的大小为 8 字节
.globl var2
var2:                               // 定义第二个全局变量，大小 8 字节
    .zero 8                        // 为 var2 预留 8 个字节空间
    .size var2, 8                  // 指定 var2 的大小为 8 字节
