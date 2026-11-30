# NS-128 P03：原角平均全阶求导、含轴圆盘公式与统一 Gaussian 界

日期：2026-11-30（Asia/Shanghai）。来源任务为 NS-01 的静态 NS-128/129 分支；整合基准 `f366f6d617a1886e3bfbc50e671f735fbf4276b4`。前序为[全阶核界与 Schwartz 解析闭合](NS-128-P03-schwartz-decay-20261130.md)、[含轴 Cartesian 光滑提升](NS-128-P03-cartesian-axis-smooth-accepted-20261130.md)和[全空间 div/curl](NS-128-P03-global-divcurl-axis-accepted-20261130.md)。论文正文仍为[原 v0.2](manuscript-v0.2-20261129.md)，不覆盖任何旧稿或历史收据。

本轮新增形式验收原 Y 的全部实际混合导数及两次序一致、含轴 YC 的全部 Cartesian 偏导、与原核同常数的 strip 一致半 Gaussian 界（圆盘系数 2/(p+v+2)），并构造每阶实际径向导数的固定 r 轴向 SchwartzMap。任意原 cutoff 下完整三维 SchwartzMap 组合仍是下一有限形式项。

## 1. 精确对象与全量词

保留原函数

\[
q(s,z)=\Re e^{(s+iz)^2},\qquad
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta.
\]

记 `D_(i,j)=∂_s^i∂_z^j q`，`S_(i,j)=∂_r^i∂_z^jY`，全部导数均由实际 `iteratedDeriv` 定义。结论对所有自然数 `i,j` 和全部实 `r,z` 给出

\[
S_{i,j}(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\cos^i\theta\,
D_{i,j}(r\cos\theta,z)\,d\theta,
\]

相反求导次序给出同一右端，并证明原 `Y` 联合 `C∞`。对每个 `i,j,k∈ℕ` 和每个 `L≥0`，存在同一个 `C>0`，同时有

\[
\begin{aligned}
&(1+|z|)^k|D_{i,j}(s,z)|\le C e^{-z^2/2} &&(|s|\le L,\ z\in\mathbb R),\\
&(1+|z|)^k|S_{i,j}(r,z)|\le C e^{-z^2/2} &&(|r|\le L,\ z\in\mathbb R).
\end{aligned}
\]

常数可依赖 `i,j,k,L`；不声称全实径向统一。每个固定实 `r` 和每阶实际径向导数的轴向切片 `z↦∂_r^iY(r,z)` 实际构造为 `SchwartzMap ℝ ℝ`。

## 2. 含轴 Cartesian 求导与同常数预算

令 `R(a,b)=sqrt(a²+b²)`，`YC(a,b,z)=Y(R(a,b),z)`。本轮在同一证明链重新编译原核、通用径向恒等式及偶性旋转恒等式，证明 `YC` 联合 `C∞`，并在所有实 `a,b,z`（包括轴）得到

\[
\begin{aligned}
\partial_a^p\partial_b^v\partial_z^jYC(a,b,z)
=\frac2\pi\int_0^1t^{p+v+1}\int_0^\pi
\cos^p\theta\sin^v\theta\,
D_{p+v,j}\!\left(t(a\cos\theta+b\sin\theta),z\right)\,d\theta\,dt.
\end{aligned}
\]

对每个 `p,v,j,k∈ℕ` 和每个 `L≥0`，存在同一个 `C>0`，一方面控制全部 `|s|≤L` 的原 `D_(p+v,j)`，另一方面在 `R(a,b)≤L` 给出

\[
(1+|z|)^k|\partial_a^p\partial_b^v\partial_z^jYC|
\le\frac{2}{p+v+2}\,C e^{-z^2/2}.
\]

冻结目标显式把两界配在同一个 `∃C` 下；没有通过重选核常数让系数变得空泛。`2/(p+v+2)` 来自原 Jacobian 和求导后的外矩，未宣称每个角权的最优范数。用正交恒等式保证 `|t(a cosθ+b sinθ)|≤R`，故 `L=0` 也被覆盖。

## 3. 证明依赖及严格自审

核导数来自正号递推 `P_(n+1)=P_n'+2wP_n` 和原复指数；多项式增长由 Gaussian 余量吸收。紧角区间上的光滑参数积分提供真实求导交换。原角权质量为一；圆盘外矩为 `1/(p+v+2)`。轴点直接使用线性输入的圆盘公式，不对原点的 `sqrt` 或 `arg` 求导，不使用除以半径的伪延拓。

[内部自审](lean/NS128-angular-allorders-20261130/self-audit.md)核对原式、符号、轴点、求导次序、量词及预算。[精确复算脚本](lean/NS128-angular-allorders-20261130/independent-angular-audit.py)及[结果](lean/NS128-angular-allorders-20261130/independent-angular-audit.json)使用整数和有理数的另一路线：81 组混合导数、66 组轴系数、101 个归一化矩均精确一致，另核对二阶轴符号与条带几何。有限复算不代替任意阶形式结论，也不是独立同行评审。

[定向文献对照](lean/NS128-angular-allorders-20261130/literature-check.md)核对 NIST 物理规范 Hermite 与本正号递推的关系、固定 mathlib 的参数积分和 Schwartz 定义。方法属标准来源；不据此确认论文原创性。原 q/Y/YC 与前序真实源码的身份另见[定义核对](lean/NS128-angular-allorders-20261130/definition-identity.json)。

## 4. 实际当前形式证据

当前工作区 `ws_5d4626be652c46eca27cede57c03d2a9`，revision `688c3edebd91d582a7346f6f92d356d8958f015a6460476ea104c3ae177a073f`；
target digest `9fd1889c13be2b5ae66d1f32a8ab3eda0b385ac7381aa0f3f51849bbd97c17d7`。
Formal 任务 `lean_4fecda9c4ed54adeb4e6036eaa7c6970`，attempt `attempt_362c0de3b33e4be9ad0f7ecac33aab6f`：**verified-lemma / current=true**，
五阶段均 exit 0，acceptance_committed=true；实际公理为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx。
本正式任务 wall 80.862 秒、user CPU 46.610313 秒。

[实际 Candidate](lean/NS128-angular-allorders-20261130/Candidate.lean) SHA-256 `c8892ffaceae93f0243579f8788762103df511201ade2ba6eca3f91af0cac692`；
[实际 FrozenBase](lean/NS128-angular-allorders-20261130/FrozenBase.lean) SHA-256 `36627be7c2da6da3fb1078c2cae7768c9d41a6dbfbf6b84d890ea7372051f67c`。
[正式回读](lean/NS128-angular-allorders-20261130/formal-readback.json)、[分阶段回读](lean/NS128-angular-allorders-20261130/attempts-readback.json)、
[全部字节核对](lean/NS128-angular-allorders-20261130/artifact-hash-checks.json)、[源码身份检查](lean/NS128-angular-allorders-20261130/source-identity-checks.json)、
[独立环境核查](lean/NS128-angular-allorders-20261130/independent-environment-audit.log)、[可信内核重放](lean/NS128-angular-allorders-20261130/trusted-artifact-kernel-recheck.log)
保存验收范围。Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
沿用可信冻结 imports，不宣称重新核查全部 mathlib 或最小依赖图。

以上只计正式任务；全部探索成本另见历史，parent CPU 与模型 token 成本未知。
证据摘录不冒充原始 receipt 字节；宿主只做字节、哈希与辅助精确算术核对，没有执行候选 Lean。


全部 14 次探索保留在[历史与成本](lean/NS128-angular-allorders-20261130/history-readback.json)：4 次资源上限失败、8 次带有意分段诊断的探索（部分同时有编译错误）、1 次完整编译修正失败和最后一次完整编译通过。全部测得探索 user CPU 440.011056 秒，收费 wall 497.589 秒；无未知成本记零。原冻结目标未改变；采用实数域显式链式法则、局部化的一维 Schwartz 构造及定点等式重写减少不必要展开，未修改执行政策或限额。没有新增数学前件或宿主候选执行。分段诊断从未提交 Formal；最后同一修订的新 Formal 独立验收。原不可变完整日志的标识和 SHA 保留，摘录不冒充原日志全量。

## 5. 已支付范围、剩余义务和下一动作

本轮支付原 `Y/YC` 的全阶实际偏导、统一于所声明条带和实 `z` 的半 Gaussian 界，以及实际 `Y` 径向导数的轴向 Schwartz 切片。原核和角平均的包络均为结论，不是新前件。前序含轴光滑与本次预算在同一完整原对象上相容。

下一有限形式项是把任意原偶 `C∞` 水平 cutoff 的各阶紧支撑导数、真实速度分量及 `Ωc` 的有限 Leibniz 展开接入实际三维 `SchwartzMap`；前轮已给其解析组合，本轮不把它标成新的整体形式验收。随后仍需五项实际残差、两个独立平方范数渐近及完整伸展量 `T` 的组合。整体 NS-128/129、生产消费者绑定及五项根债务仍开放。

原三类 minimax、全部 η/ε 量词、同记录反射/平移、静态范畴及固定 ε 下非统一能量边界保持。旧 NS-127 形式证书及各旧 Gaussian 依赖回执保持原政策历史性，新证书不自动升级它们。当前生产契约为周期即时消费者，本全空间静态结果未接入其结算；不替换消费者、预算或历史，不声明完整 Lean 认证。整合保留并发 Ξ 主轨和 CloudLab。
