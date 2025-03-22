## TODO

- [x] class smtCache
- [x] Path Projection
- [x] Trivial Cache
- [x] Redundant Constraint Solving
- [x] Constraint Generalization
- [ ] Constraint Model Recycling
- [ ] Consistent/Global Cache


### Mar 22 TODO:
- [x] simpLevel 1 跑完，统计 
- [x] simpLevel 0 跑完，统计
- [x] simpLevel -1 跑完，统计
  - if simpLevel -1 is better than or equal to 0: 说明多余优化无用
  - if simpLevel -1 is worse than 0:
    - [x] 需要定位关键优化选项: flat


-----------------------------------------------------------------
### Mar 10 TODO:
- v0: 无 -rc cache，但有 redundant check
- v1: -rc
- v2: -rc -tc
- v3: -rc -tc -pc
- v4: -rc -tc -pc -ruc
- simplify 调用只能调用跟语法有关的化简，不能开 solver
- 做完 simp 之后重新实验

-----------------------------------------------------------------
###  Mar 4 TODO:
- [] 新特性：path projection cache（-pc？）都假设第一个参数是不变的src program 然后check reg和check mem的时候cache二元组：(p, regast)和(p, memast)，如果在比较的时候发现这个二元组是和src program等价的那么循环可以直接continue（虽然算法里面写的是直接减掉 但是实现的话continue感觉实现方便一些）不过是不是要把二元组转化为公式p->regast然后再simp可能要打个问号
- [] 分析uc超时的原因 
- [] 分析所有实验的负优化案例 记录原因
- [] 看一下去除运行时间小后的统计结果怎么样


###  Feb 27 TODO:
- [x] 新增一个全局是否开 simpilify 的 useSimplify 参数，在 log 中打印是否开启

- 跑实验(*小心空转*)
  - 数据集 clean: 去除 full 中所有无优化中含有 timeout 或 error 的函数
  - 参数顺序
    1. 无优化
    2. -tc
    3. -uc
    4. -rc

- 处理数据以及统计(并行):
  - 支持 增量式 更新统计
  - 统计指标
    - 总的不 error 的 check 的个数
    - timeout 个数
    - 非 timeout 的 check 的 平均时间
    - 非 timeout 的 check 的 solver 平均时间
    - ...
  - 绘制一个神奇的对比图，横坐标是函数，纵坐标是比值

-----------------------------------------------------------------

### Feb 28 TODO:

- 重写 cache，重测 -uc

- 统计指标
  - 基于 runtime 统计的 加速的 case 的个数(better case cnt)以及比例(better case rate), 未加速的 case 个数(worse case count)以及比例(worse case rate)
  - runtime 和 solvertime 都需要统计:
    - 加速比
      - 在加速的 case 当中, 加速比 的 stats (speedup, speedup_solver)
      - 所有 case 的 加速比 的 stats (speedratio, speedratio_solver)

dataset:

- [x] 参数构造
  - [x] 编译器（clang）参数
    + [x] 二进制 level 文献[1-5] [3]的部分数据集基于超级优化STOKE中搜索的结果作为等价性验证的benchmark 
      常基于不同编译器选项获得不同二进制对进行验证 如O0/O3
    + [x] 整理一下，formal 
  - [x] 超级优化搜索中的 cases
- [] 看一下 timeout 的 case 是否能解
- [] memcpy 的 2 个 case
- [] trivial cache 实验

### 实验数据记录

- 运行时间
- 每个选项 **能够体现选项有效的指标** e.g. cache 的 hittime, misstime
- 调用 solve 的次数，实际调用 SMT check 的次数
- dump 参数
- ...



### class smtCache

- 方便进行AstNode的cache

- cache需要重写hash和equal（`__hash__`和`__eq__`）

  - `EA_trition`项目`src/libtriton/ast/ast.cpp`第151行：

    ```c++
    bool AbstractNode::equalTo(const SharedAbstractNode& other) const {
        return (this->evaluate() == other->evaluate()) &&
            (this->getBitvectorSize() == other->getBitvectorSize()) &&
            (this->getHash() == other->getHash()) &&
            (this->getLevel() == other->getLevel());
    }
    
    triton::uint512 AbstractNode::getHash(void) const {
        return this->hash;
    }
    ```

  - 在`src/libtriton/bindings/python/objects/pyAstNode.cpp`中可以看到都提供了相应的python绑定 可以在前端直接调用

  - 调用python前端AstNode的getHash和equalTo即可

- 以及加一个属性hitTime来统计命中次数，missTime统计miss次数

- 后续可以考虑用`@lrucache`等加速 但目前先不实现

### path projection

- 首先 在WIP里面加一个选项 usePathProjection
  - 接着 在seed_emulate函数里，将最后返回的memory和reg AstNode调用self.ctx.simplify标准化
    - 例：`memoryAst = self.ctx.simplify(memoryAst, solver=True)`
    - 注：simplify必须要solver为Z3，所以调用simplify需要solver是z3，所以**需要对simplify封装**
      - 对WIP加一个simplifyAstNode的函数
      - 一个参数 类型是AstNode
      - 两行 第一行检查WIP的`self.solver`是否是Z3，如果不是则`self.logger.warning`打印`f"Can not simplify astnode. Current solver is {self.SOLVER}.`；第二行调用simplify和return
    - 此时 regAst就是对于reg的projection，memoryAst就是对于memory的projection
  - 最后 在WIP的`checkResultEquivalence`中的reg check和mem check前
    - 如果两个Path的effect调用equalTo相等 那么不需要调用check 直接可以continue

### Trivial cache

- 首先 在WIP里面加一个选项 useTrivialCache

  - 然后 在WIP的属性中加一个smtCache类trivialCache作为cache，key为AstNode，value为solver返回的model/None（代表不可满足）
  - 然后 在`checkResultEquivalence`的solve函数里面 头尾加上：
    - 如果选项打开 则
      - 在整个solve前，调用self.ctx.simplify标准化
      - 查询cache是否有结果 有直接返回
      - 如果没有命中 则在最后给cache增加元素

  > 注意当使用 trivialCache 的时候，`solve()` 内有关 SMT 求解状态的 counter（timeoutCnt, oomCnt, etc.） 只会在同一个式子第一次出现的时候加一.

  加一个 log info, trivial cache hit time

### redundant cache

- 首先 在WIP里面加一个选项 useRedundantCache

  - 然后  在WIP的属性中加一个smtCache类redundantCache作为cache，key为AstNode，value为solver返回的model/None（代表不可满足）

  - 然后 在`checkResultEquivalence`中的reg check和mem check中的循环内部调用solve前 首先检查`pre && p1 && p2`调用solve的结果注意 要把`pre && p1 && p2`调用self.ctx.simplify标准化

    - 注意 调用solve前 需要检查redundantCache里是否有结果 有的话直接用
    - 如果不可满足（value为None） 则直接continue

    > 因为 redundantCache 会调用 `solve()`，当 trivialCache 选项打开的时候，实际上 `pre && p1 && p2` 也会被 trivialCache 计算，导致两次 Cache 计算冗余.
    > 由于我们并不关心 `pre && p1 && p2` 的 model，只关心其是否可满足，因此 Cache 的 value 只用存一个 bool. (即缓存 `self.ctx.isSat()` 的返回值， 而非 `solve() 的返回值`，以避免冗余)

### constraint Generalization

- 首先 在WIP里面加一个选项 useConstraintGeneralization

- 然后 稍微  有些麻烦 需要做到
  - 可以利用`Z3_solver_get_unsat_core()` 得到unsat core，但是需要一个个地给z3塞入assumption
    - 因此 需要在前端增加api：
      - 目前solve是调用ctx的getModel，输入为单个constraint
      - 需要增加api，getModelWithUnsatCore，输入为一个约束List（合取的子句），以及和getModel一样的status等参数
        - 注：应该是在`src/libtriton/bindings/python/objects/pyTritonContext.cpp`添加
    - 同理 后端需要增加
      - getModelWithUnsatCore的具体实现（供前端用）将list里面的子句一个个地传给solver
        - 注：应该层层传递 从上层的context调用到solver底层的getModelWithUnsatCore
          - 因此，`src/libtriton/engines/solver/z3/z3Solver.cpp`需要增加相应实现函数
      - 如果结果unsat，调用Z3_solver_get_unsat_core获得unsat core
      - 将unsat core和check的结果一齐返回给调用者 其他check方案和getModel一致
        - 注：由于多个返回值 参考原本getModel返回多个值的方式

### Constraint Model Recycling

- 首先 在WIP里面加一个选项 useModelRecyc
- 然后 需要加一个modelCache属性，set类型
  - 或者可以考虑复用Trivial cache里的smtCache
- 接着 需要在`checkResultEquivalence`的solve函数中
  - 在可满足的处理中，将model收集起来
  - 在求解之前 将modelCache里面的model 代入尝试求解
- 没有原生的“model 是否是某个公式的解”的api 需要自行编写
- 需要看`z3_api.h`，是否有相关的api？
- 如果没有，则走这条路线
  - python model -> python ast constraint + 需要求的约束 -> solve
    - 用assume把每个model的值确定 然后求解
- 如果有 则走这条路线
  - python (triton) model -> c triton model -> z3 model -> 调用api得到解
- 新增辅助函数`check_model`，输入为ast和一个model，输出和get_model的返回一致

### Consistent/Global Cache

- 所有的smtCache应该都可以使用pickle/protobuf（pickle大很多 3g的pickle可能protobuf 30m就可以存了）持久化存储
- 因此 这个cache理论上可以非常持久地复用
- 可能需要加一个类似lru的机制 但是对于上面每个feature而言 依据的是省掉smt调用的次数
- 其实不持久化存储也可以 核心是可以试一下这个测试 看一下全局的大cache有没有效果：
  - **每个函数分开check vs 进行后续函数的check时，也使用前面函数check的cache**
