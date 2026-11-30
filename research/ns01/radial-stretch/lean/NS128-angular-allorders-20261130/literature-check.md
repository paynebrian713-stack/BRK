# 定向来源对照

读取日期：2026-11-30（Asia/Shanghai）。本次只核对全阶角平均形式目标所需的标准方法，不重新作论文原创性或完整先行文献判定。

1. [NIST DLMF 18.5.13](https://dlmf.nist.gov/18.5.E13) 给物理规范 Hermite 多项式的有限级数。本核的正号递推多项式满足 `P_n(w)=i^(-n) H_n(iw)`；代入其有限式，得到 `n! Σ_k (2w)^(n-2k)/(k!(n-2k)!)`。这是由该标准公式作的代数推论；本目标没有导入一个符号相似但规范不同的 Hermite 定理来替代核求导。独立代数脚本按此有限式与实三角形式逐次求导比较。
2. 固定 mathlib [ParametricIntervalIntegral.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ParametricIntervalIntegral.lean) 的 `parametric_intervalIntegral` 与 `hasFDerivAt_integral_of_contDiffOn` 提供有限区间的光滑性及积分内求导工具。本目标先证明原复核及所有实际混合导数光滑，再对真实 `sin²` 权和圆盘两个积分区间实例化。没有另假设无限阶支配以循环支付积分交换。
3. 固定 mathlib [SchwartzSpace/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean) 用各阶 `iteratedFDeriv` 的带权范数界定义 `SchwartzMap`。本次实际构造的是一维轴向切片；有一维导数范数桥，不把存在坐标偏导或仅函数值衰减当作完整三维实例。

圆盘面积矩、紧区间积分求导和多项式乘 Gaussian 的快速衰减都是标准材料。本轮新增的是这些材料与仓库原 `q/Y/YC`、全量词及同常数预算的可检查绑定，不是确认新方法或论文首创性。旧稿更广的 NS 与 minimax 文献对照仍以原稿及前轮说明为准；这些来源不支付整体 NS-128/129 或生产根债务。
