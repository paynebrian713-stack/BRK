# 从真实散度到经典源与原物理范数

2026-12-08（Asia/Shanghai），接手 main `e0e3be52fac0eb1923ab891c975b65db8355fed2`（#322）。承接[真实 U 的 Schwartz 与轴条件](../NS129-physical-axis-20261208/README.md)及[同源截面迹 T](../NS129-source-trace-T-20261208/README.md)。本轮目标是原源识别和物理范数运输，不将它提前写成完整 P02。

## 1. 输入、对象及结论

输入是原实际 Cartesian 场 u：存在与它逐点相等的三维 SchwartzMap、全角轴向旋转等变，以及原三偏导的散度零。新目标没有假设圆柱散度、混合偏导结论、源等式或待证范数。

U 使用原 UP 的经典轴值：离轴为 \(u_1(r,0,z)/r\)，轴上为真实 \(\partial_r u_1(0,0,z)\)。\(R_1=U_r,R_2=U_{rr},Z_2=U_{zz}\)，经典商在轴上取 \(R_2\)，定义

\[
 H_P=U_{rr}+3Q_{\rm ax}+U_{zz}.
\]

OP 则严格保留原约定：r≠0 时为 \((\partial_z u_1-\partial_r u_3)/r\)，r=0 时为0；OPz 是这个实际函数的 z 导数。输出包括

\[
 (b^z)_z=-2U-rU_r\quad(\text{全部实 }r,z),\qquad
 H_P(r,z)=\mathrm{OPz}(r,z)\quad(r>0),
\]

以及经典轴值 \(H_P(0,z)=4U_{rr}(0,z)+U_{zz}(0,z)\)、H_P 的联合C∞及可测性。

测度始终是
\(\mu=(\mathbf1_{r>0}r\,dr)\otimes dz\)，没有额外角向2π。目标还输出 H_P、OPz 的实际 MemLp 2、双方平方可积、\(\mu\)-几乎处处等式，以及

\[
 \int H_P^2\,d\mu=\int\mathrm{OPz}^2\,d\mu,
 \qquad
 \|H_P\|_{L^2(\mu)}=\|\mathrm{OPz}\|_{L^2(\mu)}.
\]

[冻结目标](C-target.json)为2175字节、八导入，完整记录见[verification.json](verification.json)。允许零场，未增加非退化或源预算前件。

## 2. 承重证明

重放 #322 B 的完整目标与实际证明，输入原 u；实值轴商 Q 与通用加权L²提升 W 的实值版本也在新源内实际证明。任务ID只作来源。B 中轴分支在当前位置读径向导数，原 UP 在0处读导数；这里显式按分支证明两函数相等，随后运输实际一、二阶导数。

由旋转得到真实 \(\partial_{x_2}u_2(r,0,z)=U(r,z)\)。代入原 Cartesian div，并实际微分 \(u_1(r,0,z)=rU(r,z)\)，得到圆柱散度。再对 r 微分，并对同一真实轴向分量使用实 Fréchet 二阶导数对称性，得
\[
 (b^z)_{rz}=-3U_r-rU_{rr}.
\]
实际 curl 给 \(\mathrm{OP}=U_z-(b^z)_r/r\)，所以 z 导数正好为 \(H_P\)。分母非零只在 r>0 使用。

从真实 U 的 Schwartz 导数和零轴导数，经典 \(U_r/r\) 具有联合光滑延拓及函数值快速衰减。通用加权L²引理支付这个商及另两项的实际 MemLp，由此先得 H_P 的平方可积，再由原测度的 a.e. 正半径事实运输给 OPz。这里的辅助 W 是加权L²提升；原环量包络 W 的FTC和对数预算仍未由本轮支付。

## 3. 验收与失败记录

C 的 v3 已获 Formal `lean_4d295b71d6064fdcb40afb8a6183ccd4`，**verified-lemma / current=true**，五阶段全部exit0，实际公理依赖恰为 `Classical.choice`、`Quot.sound`、`propext`。修订为 `196efe486c5cd9202c543718bad6fec7311a51594a21ff391c17f265ffdff176`。这是从原实际三维前件到源识别和原物理范数的闭合子定理，不是把圆柱散度或前驱证书当前件的条件重述。

本轮1准备、3 Explore、1 Formal共113.117916秒已测user CPU，Formal为39.958956秒。目标准备或Explore不计作证明；全部失败源码、日志和阶段计量保留。[Formal任务](evidence/C-formal-v3/task.json)、[工件索引](evidence/C-formal-v3/artifact-index.json)和[导出核对脚本](verify-export.py)可供回读。脚本只检查字节与回执对应，不重跑或替代Lean。

初稿暴露了闭合旧证明嵌入后的 let 绑定、局部导数别名展开、非零分母消去、实二阶对称性的库调用和光滑乘法接口等源码问题；按完整日志修订。目标与假设不变，未将失败写成数学反例，不改现有限额/策略/SDK，不用宿主Lean、不清零历史计量。

## 4. 严格自审与解析核对

不强迫轴上 HP=OPz：一般实际场中前者可非零，后者按旧定义为0。正半轴的限制测度及其绝对连续性实际给出 a.e. 正半径；并非任意删除一个带原子质量的点。若要全轴点态等值，还须调用原环状涡量支撑或使用正确的经典延拓。

[独立检查](independent-audit.json)不读取候选或回执，对一个带任意耦合参数η、任意实际旋流的非可分离无散 Schwartz 场核对9项恒等式。原物理测度下两边的平方范数均精确为
\[
 \frac{\sqrt{2\pi}}{64}(309\eta^2+728).
\]
它还核对经典轴值差异和标量 U 的一致伸缩因子：\(U_\lambda=cU(r/\lambda,z/\lambda)\) 的源平方范数乘 \(c^2/\lambda\)。这属于该实际场族的解析诊断，不替代全类形式证明，不是原 XP 环状支撑见证、NS 轨道或动态预算。

库接口对照固定 mathlib 的[真实二阶导数对称性](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/FDeriv/Symmetric.lean)、[线性算子求值的导数](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/FDeriv/CompCLM.lean)和[几乎处处L²运输](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean)。这些标准工具和柱坐标恒等式不据此声称原创。

下一项把同一个真实 U 的复化、源识别和范数接到 T，取得原实际场的截面估计；不能只因两任务各自通过而省掉组合。完整 P02、原 W/全类对数上界、三个 minimax 及动态 Ξ/Pc/Hall 仍开放。原 ε/K/η、两独立平方范数、三消费者/同记录、静态非统一能量、NS-127/Gaussian历史和并发Ξ原门保持，新生产支付0。不宣称整篇Lean、NS、最优性、原创性或外部同行评议。
