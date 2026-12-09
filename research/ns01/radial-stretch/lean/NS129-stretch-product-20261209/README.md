# NS-129：原伸展积分两项的条件乘积估计

2026-12-09（Asia/Shanghai），基准 main `085fc26b196c0de3429de570729a8d8d786608c5`（#342）。承接 [M23 定向复盘](../../../m23-research-review-20261209.md)、[WE 原环量包络](../NS129-circulation-envelope-20261208/README.md)、[RQ 原场径向商](../NS129-radial-quotient-20261208/README.md) 与 [PT 实复范数桥](../NS129-physical-trace-20261208/README.md)。本轮正式验收的是实际函数的条件乘积引理 SP，尚不是无条件原 Cartesian 场的完整 P02。没有把待接的预算条件增添为原场目标的前件。

## 精确对象与条件

[2657 字节冻结目标](SP-target.json) 输入同一对联合实 Schwartz 函数 F,U，使用原归一化测度 dμ=1_{r>0}r dr dz，无角向 2π。所有导数都是这些实际函数的导数：

\[
J=-F_z,\quad J_r=\partial_rJ,\quad J_z=\partial_zJ,
\quad U_r=\partial_rU,\quad V=U_z,\quad q=U_r/r,
\]
\[
\Gamma=r^2F,\quad W(r)=\operatorname{sSup}\{|r^2F(r,z)|:z\in\mathbb R\},
\quad M=\|\Gamma\|_\infty,
\quad\lambda=\sqrt{\|F\|_2\|J\|_2}.
\]

普通实除法令 q 在轴上为零；不把这个代表强认作经典轴延拓。测度只读取正半轴。输入保留原正半径旋流支撑 F(r,z)=0（r>1/2），0<ε≤1、K>1、M≤ε、λ≤εK。另外，本辅助引理明确以如下条件工作：

\[
q\in L^2(\mu),\quad\|q\|_2\le O/\sqrt8,
\qquad
\forall r>0:\ V(r,\cdot)\in L^2(dz),\quad
\|V(r,\cdot)\|_2\le cO,
\]

其中 O,c 是有限非负实控制量。O 在本目标中尚不等于已识别的原 ||Ω_z||₂；c 允许一般非负值，旧稿特化为 1/√2。成员资格先于 `toReal`，不会利用无穷范数取实值后的零来获得假小界。这些输入是条件引理的范围，不是新取得的原场 q 或迹预算。

原 W 可测性、W 对数预算、J_r/J_z 有限性和两项乘子的积分存在性均为本轮输出，并非新增输入。F 与 U 从原 Cartesian 场得到的同一性、原源范数识别及上述 q/迹条件仍需在最终原场组合中支付。

## 实际验收结论

令
\[
p_1=rF U_r,\quad p_2=rF V,\quad
T_1=\int p_1J_z\,d\mu,\quad
T_2=\int p_2J_r\,d\mu,
\]
\[
T=\int rF(J_zU_r-J_rV)\,d\mu.
\]

目标证明 F,J,J_r,J_z,p₁,p₂ 的实际 L² 性，Γ 的 L∞ 有限性，原 W 可测和原积分存在及对数界。两项带符号乘积与 T 均实际可积，且

\[
\|p_1\|_2\le\varepsilon O/\sqrt8,
\qquad
\|p_2\|_2\le\varepsilon cO\sqrt{2+\log K},
\]
\[
T=T_1-T_2,\quad
|T_1|\le\varepsilon O\|J_z\|_2/\sqrt8,
\quad
|T_2|\le\varepsilon cO\sqrt{2+\log K}\|J_r\|_2,
\]
\[
\boxed{|T|\le\varepsilon O\left[
\frac{\|J_z\|_2}{\sqrt8}+c\sqrt{2+\log K}\|J_r\|_2\right].}
\]

冻结目标还实际证明 c=1/√2 时的旧稿形式：
\[
|T|\le\varepsilon\left[
\sqrt{(2+\log K)/2}\,\|J_r\|_2+\|J_z\|_2/\sqrt8
\right]O.
\]

这只在所列辅助条件下成立；将 O 替换为原 ||Ω_z||₂ 还要支付同一物理源及原 q/迹的接线。旧稿 √2 常数保留，未主张最佳常数。

## 证明与权重核对

本轮在同一模块重放已验收 WE 的 `weightedL2` 与 `envelopeCore` 源码，实际使用同一个 F 和 J，得到原 W 的有限性、可测性、FTC 和 ε²(2+log K) 预算。任务 ID 只作来源；没有从 ID 取得未编译的定理。WE 的 Cartesian `physicalF` 辅助证明没有导入本条件目标，因为本目标的入口是已给的联合 Schwartz F,U。

通过实际 Fréchet 方向导数构造 J,J_r,J_z,U_r,V 的联合 Schwartz 表示，再以 r 的多项式乘子和 Schwartz 乘积构造 p₁、p₂。因而先支付真实平方可积性，再合法使用 Fubini 和预算。W 的重证不替代 J_r/J_z 的实际二阶导数成员资格证明。

第一项逐点恒等式 p₁=Γq 对轴处的普通除法也相容。Γ 的实际 L∞ 范数有限，由原 M≤ε 得 μ 几乎处处 |Γ|≤ε，于是 ∫p₁²≤ε²∫q²。用已证明的实际 L² 范数平方等于平方积分，得到第一条乘子界。

第二项先令 S(r)=∫p₂(r,z)² dz，G(r)=rS(r)。Fubini 及 `withDensity` 公式给出 ∫p₂² dμ=∫₀∞G(r)dr；原支撑使 r>1 时 G=0，故精确限制到 (0,1]。逐个正半径，

\[
r\,p_2(r,z)^2
=\frac{\Gamma(r,z)^2}{r}V(r,z)^2
\le\frac{W(r)^2}{r}V(r,z)^2,
\]
\[
G(r)\le\frac{W(r)^2}{r}\int V(r,z)^2dz
\le(cO)^2\frac{W(r)^2}{r}.
\]

据此 ∫p₂² dμ≤(cO)²ε²(2+log K)。这里是 W²/r，不能误用全径向 FTC 的 W²/r³。最后对真实乘积分别使用 L² Cauchy–Schwarz，并在可积性已证后使用积分线性和三角不等式。这条静态绝对值上界不向 Ξ 输出新的有符号抵消或耗散支付。

## 形式验收与修正记录

| 项目 | 实际记录 |
| --- | --- |
| 研究 head | `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9` |
| workspace | `ws_3cb43968d8434313ae17bf72867d5606` |
| 修订 | `42330f6a9492a4c9bec9d3c79cbb6bac4a3644aa58480a08489a8ee945929add` |
| Formal task | `lean_f0a5cf63ff604a5e92839b2533bdafed`；verified-lemma/current=true |
| 目标 bundle digest | `11d38aff454bbca773f6acad6a2efeb142e7b310fea5cab18bffd918a83d9ff7` |
| 实际公理依赖 | Classical.choice、Quot.sound、propext |
| 五阶段 | 全部 exit 0；45.412149 秒 user CPU |
| 本组可测任务 | 1 准备／2 Explore／1 Formal；121.140341 秒 user CPU |

最终源码 39986 字节、8 个固定导入，无占位证明或调试标记。目标没有随修订改变。v1 的四个编译错误分别为多余收尾 tactic、支撑函数的局部别名改写、三参数 `abs_sub_le` 的调用和旧式特化的代数改写；v2 修正接口后探索编译，再以同一不可变修订提交独立 Formal。失败原稿、完整诊断和实际费用均保留，不将编译失败称为数学反例。该过程未发现需要改动本段解析不等式的错误。

固定 mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`、Lean 4.36.0。五阶段检查针对冻结目标、候选重建和实际内核工件，信任固定已安装 mathlib，不声称重查完整库。全部证据、修订与条件范围见 [verification.json](verification.json)、[最终源码](SP-v2-proof-body.txt)。二进制工件保留服务端索引与哈希；导出文本逐页及整体哈希校验。`python verify-export.py` 核对导出字节和记录中的验收，不重跑 Lean 或刷新 current。旧服务历史及完整终身费用未知部分不清零。

## 独立方法复算

[程序](agent-independent-audit.py) 与 [结果](agent-independent-audit.json) 完成 248 项符号/有限检查、7 组实际场实例。这里“独立方法”指直接符号恒等式和数值积分，仍是同一研究过程中的 AI 辅助复核，不是外部同行评审或独立第三方复现。

取实际 Cartesian 轴对称无散度 Schwartz 场
\[
u=B e^{-r^2-z^2}(2xz,2yz,2(1-r^2))+(-yF,xF,0),
\]
\[
F=A f(r)e^{-(z-d)^2},\quad
f(r)=e^{-1/(1-4r^2)}\ (|r|<1/2),\quad f=0\text{ 在外部}.
\]

f 是 r² 的光滑紧支撑函数，原轴值 curl_z/2 也相符。记 I=√(π/2)，实际平方范数为 ||Ω_z||²=B²91I/4、||q||²=B²I、||V(r,·)||²=B²3I e^{-2r²}。主例 A=B=d=1，K=8、c=1/√2、ε=M≈0.0189348337067，λ≈0.0766829682633，O=实际 ||Ω_z||≈5.33974686890；得到

\[
T_1\approx-0.000466858700,\quad
T_2\approx+0.003311893191,\quad
T\approx-0.003778751891,
\]

目标上界约 0.064218541682。该例验证了非零伸展、两项符号和权重，而非只检查纯旋流的零值。另包括负旋流幅度、反射翻号、子午方向反转及零例。原 NS 缩放下 T 按 s⁵，J_r/J_z/q/p₁/p₂ 的平方范数也按 s⁵，V 行平方范数按 s⁵；原 λ/K 和固定支撑条件需同时重查。Gaussian 只用于复算，不是冻结目标前件。

该实例的 Ω 不满足原 X_(ε,K) 的环形支撑，不能升级为原 minimax 见证。有限检查也不代替一般命题的形式证明。

## 原链条中的位置和下一项

这是原 [v0.2 §6](../../manuscript-v0.2-20261129.md) 两次乘积估计的实际函数条件化验收。新的阶段性进展是：原带符号两项及 T 的可积性、实际 W 支撑权重和旧式上界已在同模块接通。原场的最终输入身份仍未由本目标接通。

下一有限任务是把 PT+T 的实际原场迹特化完成，或给出等价且在限额内可验收的原场迹证明；随后以同一 Cartesian 场的 F、U、Ω_z 和原支撑实例化本引理，实际支付 q/迹/源范数等式以及全部条件，最后在原 D_ε>0 下归一化。未完成这些之前，完整 P02 和三 minimax 形式组合继续开放。

原 ε/K/η 量词、三个指定 minimax 消费者、两条独立平方范数渐近、同记录反射与固定参数后平移、静态非统一物理能量范围、NS-127 局部证书及 Gaussian 原阻塞/后续修复历史保持。未增加 abs+ΠQ 下界。生产消费者绑定未建立，新生产支付 0。并发 Ξ 的同父净额归属、原 P_c/256+C 与同族 Hall 及首次奇异历史排除各自保持未结，不由本静态绝对值估计支付。不宣称整篇 Lean、NS、原创性确认或外部同行评审。
