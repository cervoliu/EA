import sys
PROJECT_DIR = '/home/q1w2e3r4/EA/EA' # change it
sys.path.append(f'{PROJECT_DIR}/src/symbolic_engine')

import os
from drawutils import plot_scatter
from checkAArch64_SE_WIP import symbolic_engine

if __name__ == '__main__':
    bound = 4

    # 存储所有找到的文件路径
    s_files = []
    directory = f'{PROJECT_DIR}/data'

    cnt = 0
    # 使用os.walk来遍历目录
    for root, dirs, files in os.walk(directory):
        for file in files:
            if file.endswith('.s'):
                # 添加完整的文件路径
                s_files.append(os.path.join(root, file))
    print(s_files)

    engine = symbolic_engine(bound=bound, solveMethod=symbolic_engine.SOLVEMETHOD.MERGE_REG)
    time_data = []

    engine.setSolveMethod(engine.SOLVEMETHOD.EMPTY)
    engine.checkMode = engine.CHECKMODE.WHOLEMEM

    for f1 in s_files:
        for f2 in s_files:
            cnt += 1
            if cnt % 500 == 0:
                print(cnt)
            # print(f"Comparing {f1} and {f2}")
            equality, _, debug_info = engine.check2AsmEquivalence(f1, f2)
            if debug_info['timeout']:
                engine.checkMode = engine.CHECKMODE.PERBYTE
                equality, _, debug_info = engine.check2AsmEquivalence(f1, f2)
                debug_info['timeout'] = True
                engine.checkMode = engine.CHECKMODE.WHOLEMEM

            if debug_info['elapsed_time'] > 5.0:
                print(f"Too long Comparing {f1} and {f2} ———— {debug_info['elapsed_time']}s")
            time_data.append(debug_info)

    print("test ends, here is the debug info:")
    print(time_data)

    path_cnt = [item.get("path_cnt") for item in time_data]   
    lines = [item.get("lines") for item in time_data]
    execution_cnt = [item.get("execution_cnt") for item in time_data]
    elapsed_time = [item.get("elapsed_time") for item in time_data]
    timeout = [item.get("timeout") for item in time_data]
    
    plot_scatter(elapsed_time, path_cnt, timeout, "elapsed_time(s)", "path_cnt",bound=bound)
    plot_scatter(elapsed_time, lines, timeout, "elapsed_time(s)", "lines",bound=bound)
    plot_scatter(elapsed_time, execution_cnt, timeout, "elapsed_time(s)", "execution_cnt",bound=bound)