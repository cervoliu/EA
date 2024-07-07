import matplotlib.pyplot as plt

def plot_scatter(x, y, x_name="x", y_name="y",bound=4):
    """
    绘制散点图的函数。
    
    参数:
    x: X轴数据列表
    y: Y轴数据列表
    """
    # 确保x和y的数据长度相同
    if len(x) != len(y):
        print("数据长度不匹配，请检查输入数据。")
        return
    
    # 创建散点图
    plt.figure(figsize=(8, 6))
    plt.scatter(x, y)
    plt.title(f"{x_name} vs {y_name} (bound={bound})")
    plt.xlabel(x_name)
    plt.ylabel(y_name)
    plt.grid(True)
    plt.savefig(f"{x_name}_vs_{y_name}_bound{bound}.png")
    
    # 展示图表
    plt.show()