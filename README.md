# Numerical Recipes in Haskell

按 Press 等人《Numerical Recipes in C》第二版（1992）卷首 Computer Programs by Chapter and Section 编排的中文练习册。覆盖表中 20 章、344 个条目，包括辅助例程与示例。每题标明小节及节首印刷页。mpops 拆为八项，实数逆变换单独设题，另补 37 个正文练习，共 390 个入口。未逐一枚举正文中的所有变式和附录工具。算法留给读者独立实现。

## 第一题

安装 GHC 和 Cabal，进入仓库根目录。库只依赖 base，测试还使用 GHC 随附的 directory 清理临时文件。以下命令可在 PowerShell 使用。

```sh
cabal build
cabal test --test-show-details=direct --test-options="pythag"
cabal repl
```

在 GHCi 试着调用函数。

```haskell
import qualified Numeric.Ch02 as C
C.pythag 3 4
```

打开 [Ch02](src/Numeric/Ch02.hs)，找到 §2.6。保留签名，把下划线替换成参数名，把 `Left Pending` 换成自己的定义。思考为什么直接平方可能溢出。保存后执行 `:reload`，再次调用应得到 `Right 5.0`。用 `:quit` 退出，再跑下面第一条命令。

```sh
cabal test --test-show-details=direct --test-options="pythag --strict"
cabal test --test-show-details=direct --test-options="02 --list"
cabal test --test-show-details=direct
```

可按两位章号、函数名或完整测试名筛选，多个筛选项取并集。默认允许待做题，任何错误都使测试失败。严格模式也要求选中的检查全部完成。初始 430 项检查均为 pending，统计单位是检查，同一题可以有多项。跨函数检查如 02.solve 要等相关函数都写好。单例和性质检查仅提供起点，不能证明正确性或确认用了指定算法。

## 章节路线

| 练习 | 条目 | 测试 | 建议先做的实验 |
|---|---:|---|---|
| [01 历法与月相](src/Numeric/Ch01.hs) | 4 | [验证](test/Ch01Spec.hs) | 日期往返后，再检查历改跳过的日期 |
| [02 线性方程组](src/Numeric/Ch02.hs) | 34 | [验证](test/Ch02Spec.hs) | 比较先分解再解与直接消元的残差 |
| [03 插值与外推](src/Numeric/Ch03.hs) | 13 | [验证](test/Ch03Spec.hs) | 分开准备样条和多次查询，检查节点再现 |
| [04 数值积分](src/Numeric/Ch04.hs) | 20 | [验证](test/Ch04Spec.hs) | 逐级细化，记录误差与函数求值次数 |
| [05 函数求值与逼近](src/Numeric/Ch05.hs) | 21 | [验证](test/Ch05Spec.hs) | 让同一多项式在两组基底间往返 |
| [06 特殊函数](src/Numeric/Ch06.hs) | 48 | [验证](test/Ch06Spec.hs) | 检查互补关系和极限值，再试大参数 |
| [07 随机数与蒙特卡洛](src/Numeric/Ch07.hs) | 19 | [验证](test/Ch07Spec.hs) | 用相同种子重放样本，观察均值随样本量变化 |
| [08 排序与选择](src/Numeric/Ch08.hs) | 14 | [验证](test/Ch08Spec.hs) | 先排序，再检查索引置换和逆置换 |
| [09 非线性方程](src/Numeric/Ch09.hs) | 20 | [验证](test/Ch09Spec.hs) | 比较括区法和开放法在坏初值下的行为 |
| [10 极值与优化](src/Numeric/Ch10.hs) | 25 | [验证](test/Ch10Spec.hs) | 从一维搜索到方向组，记录目标调用次数 |
| [11 特征系统](src/Numeric/Ch11.hs) | 9 | [验证](test/Ch11Spec.hs) | 检查特征残差，允许特征向量变号 |
| [12 快速傅里叶变换](src/Numeric/Ch12.hs) | 13 | [验证](test/Ch12Spec.hs) | 从单位脉冲开始，再检查正逆变换往返 |
| [13 频谱与小波](src/Numeric/Ch13.hs) | 20 | [验证](test/Ch13Spec.hs) | 用单频信号检查谱峰位置和功率 |
| [14 统计检验](src/Numeric/Ch14.hs) | 23 | [验证](test/Ch14Spec.hs) | 对样本叠加大常数，观察方差是否稳定 |
| [15 数据拟合](src/Numeric/Ch15.hs) | 15 | [验证](test/Ch15Spec.hs) | 用已知参数生成数据，再逐步加入噪声 |
| [16 常微分方程](src/Numeric/Ch16.hs) | 15 | [验证](test/Ch16Spec.hs) | 用指数增长检查步长减半后的误差比 |
| [17 两点边值问题](src/Numeric/Ch17.hs) | 12 | [验证](test/Ch17Spec.hs) | 先在匹配点比较两端轨迹，再调整边值 |
| [18 积分方程](src/Numeric/Ch18.hs) | 11 | [验证](test/Ch18Spec.hs) | 先验证核矩，再分离离散误差和线性残差 |
| [19 偏微分方程](src/Numeric/Ch19.hs) | 28 | [验证](test/Ch19Spec.hs) | 先解最粗网格，再观察一次循环的残差变化 |
| [20 位运算、编码与高精度](src/Numeric/Ch20.hs) | 26 | [验证](test/Ch20Spec.hs) | 用 Integer 对照字节运算，检查进位边界 |

## 接口约定

- [Numeric.Types](src/Numeric/Types.hs) 集中定义数学对象。下标从零起，矩阵为等长行列表，向量默认列向量，多项式按升幂存储。列表便于小规模推导，密集随机访问可在函数内部换用其他结构。
- 成功返回 `Right`。输入非法、奇异、迭代失败、越界分别用 `InvalidInput`、`Singular`、`NoConvergence`、`OutOfRange`。组合计算用 `do` 或 `>>=` 传播失败。不要把错误折叠成 Pending。
- Control 依次给出绝对容差、相对容差和迭代上限。按问题选取尺度，记录停止依据。可把单步写成纯状态变换，将停止判据与步进分开。长循环留意惰性累积，可用严格折叠。
- 复 DFT 正向指数取负号，逆向除以总长度。实变换和小波按题注约定。随机例程从 Seed 启动，逐次传递 RandomState。第 19 章默认单位方形、等距网格、零 Dirichlet 边界，网格尺寸包含边界。
- [测试工具](test/Check.hs) 里 expect 逐元素比较，浮点容差为 1e−7 + 1e−6 × |期望值|。satisfies 接受自定义谓词，reject 要求非 Pending 的失败。补测时优先选解析解、残差或独立恒等式。极小量应单独设误差标准。

## 组合练习与验收

| 小节 | 先实现 | 再验证 |
|---|---|---|
| 2.3、2.5 | ludcmp → lubksb → mprove | 行置换后 PA=LU。用独立矩阵乘法检查相对残差，再看修正是否降低残差。 |
| 2.7 | atimes、asolve → linbcg | 算子布尔参数表示转置。比较四种停止准则，初猜已经是解时应零步退出。 |
| 3.1、3.2 | polint、ratint | 末次修正带符号，不能当作严格误差上界。节点重合和分母消失应分别处理。 |
| 4.5 | orthog → gaucof | 首一递推的第二列去掉首项再开平方即副对角。用次数不高于 2n−1 的单项式验证精度。 |
| 7.1–7.8 | ran1 → gasdev → vegas | 初次给 Seed，以后传回上次状态。连续抽取与分批续算应相同。Cold 全新开始，ReuseGrid 只复用网格，ResetStatistics 保留网格与分区，Continue 延续累计量。 |
| 10.8 | simp1、simp2、simp3 → simplx | 非负变量，约束按输入顺序。分别构造等式、不可行、无界问题，后两者返回 Infeasible 和 Unbounded。 |
| 12.6 | fourew → fourfs | 前两个文件各存半段信号，后两个作工作区。实虚交错的本机 Double，块长按复数计。返回时结果对在前，位置均归零。勿整段读入。 |
| 13.8 | period → spread → fasper | Automatic 的参数依次为过采样倍数、相对平均 Nyquist 频率的上限。比较峰频、功率和虚警概率。 |
| 15.5 | mrqcof → mrqmin | True 表示可调参数。Initialize 建立状态，Advance 比较候选与当前卡方并调阻尼，Finalize 按原顺序恢复协方差。 |
| 16.2–16.6 | rkck → rkqs → odeint | Stepper 返回新状态、实际和建议步长。刚性方法先绑定 Jacobian。缩步和未缩步都计接受步，拒绝的试探不写轨迹。 |
| 17.3 | pinvs、red、bksub → solvde | 残差按左端、内部、右端排列，按变量尺度计算修正，检查置换还原后的边界残差。 |
| 19.6 | resid、rstrct、interp、relax → mglin | 与 mgfas 区分误差校正和全近似。先验证最粗层，再记录每轮残差。 |
| 20.5 | arcmak → arcsum → arcode | 编码逐符号推进后 Finish。解码从同表初态装载字节流直到结束符。检查截断和进位。 |
| 20.6 | 八个字节操作 → mpmul → mpinv、mpdiv、mpsqrt | 以字节为基数位，独立实现进借位。仅在测试中用 Integer 作对照。 |
