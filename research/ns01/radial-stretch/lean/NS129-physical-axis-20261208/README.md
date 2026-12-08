# 从真实三维场恢复 Schwartz 轴商与零轴导数

2026-12-08（Asia/Shanghai），接手 main `6c6fe184c08529bc8c395c132c0749130d6cf6ee`（#319）。承接已实际验收的[同源截面迹 T](../NS129-source-trace-T-20261208/README.md)，本轮支付其中真实 U 的正则性与轴条件输入，尚不支付整个 P02。

## 1. 实际对象与精确结论

Field 是原 `((ℝ×ℝ)×ℝ)→((ℝ×ℝ)×ℝ)` 的 Cartesian 速度函数。输入仅为：存在真实三维 SchwartzMap 与 u 逐点相等；u 满足原 Phys 的全角度轴向旋转等变。散度零、支撑和预算不是这个子命题所需的前件，因此结论覆盖原 XP 的几何输入，并非只验证固定 Gaussian 见证。

从同一场定义

\[
 g(r,z)=u_1(r,0,z),\qquad
 U(r,z)=\begin{cases}g(r,z)/r,&r\ne0,\\\partial_r g(0,z),&r=0.\end{cases}
\]

本轮目标输出实际联合 SchwartzMap f=g、v=U，以及对**全部实 r,z** 的

\[
 g(-r,z)=-g(r,z),\quad g(0,z)=0,\qquad
 U(r,z)=\partial_{x_2}u_2(r,0,z),\quad U(-r,z)=U(r,z).
\]

还输出 U 的联合 C∞、真实 Hadamard 公式
\(U(r,z)=\int_0^1\partial_r g(tr,z)\,dt\)、实际 \(U_r(0,z)=0\)，并对每个 k,n 给出有限的全域 \(\|x\|^k\|D^nU(x)\|\) 界。常数可依赖 u,k,n；未声称全类统一常数或统一物理能量。

[B冻结目标](B-target.json)为1245字节、四导入，外层没有把 U 的 Schwartz 性、轴条件或所需导数恒等式当前件。U 的轴值严格是原 UP 定义中的真实导数，不是除零默认值。

## 2. 为什么可以直接得到全 Schwartz 性

用真实线性等距嵌入 \((r,z)\mapsto(r,0,z)\) 和分量投影取 Schwartz 截面。π 旋转先给 g 奇性，实值版本的经典 Hadamard 推导支付 U 的光滑延拓。

进一步对第二 Cartesian 分量的实际旋转恒等式在 θ=0 求导：

\[
 r\,\partial_{x_2}u_2(r,0,z)=u_1(r,0,z).
\]

离轴时这就识别 U 为三维 Schwartz 场导数的截面。该截面本身为联合 Schwartz；它与同一经典 U 均连续，沿正半轴趋近0补齐轴上的等式。因此不必从零阶衰减推断全部导数衰减。原较窄 A 目标只输出零阶快速衰减，未通过 Formal；在发现这个几何连接后，改为单独冻结的更强 B 目标。A 原目标与两次真实失败仍保留。

源码中的 Hadamard、线性限制、真实角向链式法则、轴偶性及导数范数均在新证明内实际支付，不将旧任务ID当作引理或假设。

## 3. 实际执行与验收

B 的 v4 已获 Formal `lean_ac391e304dc048ca99d363fca8eaf7be`，**verified-lemma / current=true**，五阶段全部exit0，实际公理依赖为 `Classical.choice`、`Quot.sound`、`propext`。回读修订 `8b1d5a10c9173640cb293b190d4060cc6e5babb019acc7baad2e3aa47543f582`。它正式支付实际 U 的联合 Schwartz 与零轴导数；不包含源等式或与 T 的完整组合。

本轮共2准备、6 Explore（A两次、B四次）、1 Formal，已测user CPU为145.963549秒。Formal本身31.939385秒。准备与Explore均不计作证明，A没有执行Formal，全部失败源/日志照存。

两次 A Explore 与 B 的修订均保留真实目标、源码和错误日志。修订处理了局部定义展开、实际 ContDiff 前件、标量/向量链式法则及隐式实向量空间实例的匹配；最终使用固定 mathlib 广告的 `convert!` 处理实例展开，未改数学目标、假设、源码/CPU/心跳限额或 SDK。失败不是数学反例。

完整记录见[verification.json](verification.json)、[Formal任务](evidence/B-formal-v4/task.json)和[工件索引](evidence/B-formal-v4/artifact-index.json)；导出工件按每页与整文件 SHA-256 核对，二进制只保留索引。[verify-export.py](verify-export.py)只检查导出字节和回执对应，不重新执行或替代Lean。本轮沿用隔离恢复分支，不使用宿主 Lean，不补齐旧历史或清零旧费用。完整生命周期成本仍未知。

## 4. 自审与原源项的剩余连接

[独立符号检查](independent-audit.json)核对9项 Cartesian 恒等式，包括任意旋流项下的横向导数、实际非可分离 Schwartz 无散场的轴奇偶与零导数，以及离轴椭圆源的符号。它不读取候选/回执，也不是全类证明或新的 NS 历史。

下一项从原真实散度零与本轮的横向导数等式得到

\[
 (b^z)_z=-2U-rU_r,\qquad
 \Omega=U_z-(b^z)_r/r,
\]

继而在 r>0 用实际混合导数交换证明
\[
 \Omega_z=U_{rr}+3U_r/r+U_{zz}=H_P.
\]

这些式子的通用解析推导是当前接续路线，尚未包含在 B 的形式输出中。未来还须按原 \(r\,dr\,dz\) 运输范数，并将同一个 U 的复化接到 T，不能仅凭两个任务都通过就宣布组合已支付。

轴值边界必须保留：一般 Phys 的经典 H_P(0,z) 可以非零，旧 OP 却人为取零。独立实际场的检查给出此差异，因此一般源识别应先限于正半轴/a.e.；全轴 OPz 等值须使用原环状涡量支撑或改用正确的经典延拓。本例不满足原 XP 的环状支撑，不是原类或 NS 反例。

实际库接口核对：[Schwartz 的线性限制和导数](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean)、[链式法则](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Comp.lean)、[convert! 的透明性](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Tactic/Convert.lean)。几何恒等式、Hadamard 与这些标准分析工具不据此声称原创。

完整 P02、W/全类上界/三个 minimax 及动态 Ξ/Pc 仍开放。原 ε/K/η、两独立平方范数、三消费者/同记录、静态与固定ε非统一能量、NS-127/Gaussian历史及并发Ξ原门保持；新生产支付0。不宣称整篇Lean、NS正则性、最优性、原创性确认或外部同行评议。
