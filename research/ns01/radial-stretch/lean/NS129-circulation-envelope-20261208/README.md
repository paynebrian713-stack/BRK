# NS-129：原场环量包络的轴向 FTC 与对数预算

2026-12-08（Asia/Shanghai）。推导基准为已合入 #336 的 `5f28730d56e1cb976419d2b3e57fe0e090424316`，承接 [RQ：真实径向商和正轴端项](../NS129-radial-quotient-20261208/README.md)。本轮在单个实际验收模块中，从原 Cartesian 场构造原 (F=u^\theta/r)，证明原上确界 (W) 的有限性、可测性、轴向 FTC 积分界及原 \(\varepsilon,K\) 对数预算。本目录的 WE 是局部工件名，不改动论文的任何记录或消费者。

## 冻结目标与范围

设同一个实际三维实场 (u) 有全空间 Cartesian Schwartz 表示，对全部角度轴向旋转等变，Cartesian 散度为零。原带符号子午坐标是 ((r,z)\in\mathbb R^2)。原 (F) 逐点定义为

\[
 F(r,z)=\begin{cases}
 u_2(r,0,z)/r,&r\ne0,\\
 [\partial_xu_2(0,0,z)-\partial_yu_1(0,0,z)]/2,&r=0.
 \end{cases}
\]

沿用原定义

\[
 J=-F_z,\quad\Gamma=r^2F,\quad
 W(r)=\sup_{z\in\mathbb R}|\Gamma(r,z)|,\quad
 d\mu=\mathbf1_{r>0}r\,dr\,dz,
\]
\[
 M=\|\Gamma\|_{L^\infty(\mu)},\qquad
 \lambda=\sqrt{\|F\|_{L^2(\mu)}\|J\|_{L^2(\mu)}}.
\]

测度没有 (2\pi) 因子。目标中的 (W) 是 `sSup (range ...)`，(M) 是原 `eLpNorm Gamma ∞ mu` 的有限实值，未用另一种包络或另取范数替代。对原条件

\[
 0<\varepsilon\le1,\quad K>1,\quad
 M\le\varepsilon,\quad\lambda\le\varepsilon K,
\]

[2102 字节、8 个导入的冻结目标](WE-target.json) 在同一原场上得到联合实 Schwartz 表示 (f=F)、(F,J\in L^2(\mu))、\(\Gamma\in L^\infty(\mu)\)。实际逐轴值域非空且有上界；(W) 下半连续、可测、非负，(W(0)=0)，逐点支配 (|r^2F(r,z)|)，且 (W\le M) 在 ((0,\infty)) 对 (dr) 几乎处处成立。下列函数均先证明实际可积，再证明

\[
 \boxed{\int_0^\infty\frac{W(r)^2}{r^3}\,dr
 \le2\|F\|_{L^2(\mu)}\|J\|_{L^2(\mu)}=2\lambda^2,}
\]
\[
 \boxed{\int_0^1\frac{W(r)^2}{r}\,dr
 \le\varepsilon^2(2+\log K).}
\]

形式区间用 `Ioi 0` 和 `Ioc 0 1`；Lebesgue 端点无原子。本子引理不需要原类的旋流支撑、\(\Omega\) 支撑和 (D_\varepsilon>0) 条件，故在同样满足上述条件的原类上可用。没有把 (F) 的 Schwartz 性、(W) 的可测性、FTC 界、Fourier 估计或输出范数作为原场的附加前件。散度零保留在目标中，这条旋流子引理无需使用它。

## 可独立核对的证明

**轴值与同一实际 (F)。** 对旋转等变恒等式的第一分量在角度零求导，得到

\[
 r\,\partial_yu_1(r,0,z)=-u_2(r,0,z).
\]

所以 (f(r,z)=-\partial_yu_1(r,0,z)) 在非轴处等于原商。该函数是 Cartesian Schwartz 导数沿适当线性嵌入的截面，因而联合 Schwartz。轴上用 \(\pi/2\) 旋转所得的实际函数等式求导，得到 \(\partial_xu_2=-\partial_yu_1\)，所以 (f(0,z)=\omega^z(0,z)/2)，正好等于原轴值。最终源码实际重证这些等式，未由既有 task ID 假定它们。

**实际范数和上确界。** 轴向导数由同一 (f) 的 Fréchet 导数取 ((0,1)) 得到；(J=-F_z) 的符号保留。联合 Schwartz 衰减在原 (r\,dr\,dz) 下支付两条 L² 成员资格；(r^2 f) 仍是联合 Schwartz，支付有限的 L∞ 范数和全部逐轴值域上界。对每个 (z)，(|r^2F(r,z)|) 连续，有界的逐点上确界因而下半连续。

(M) 最初只给二维几乎处处上界。先用 Fubini 得到几乎每个半径上的轴向几乎处处上界，再以该轴向函数的连续性、Lebesgue 满测集的稠密性和闭下水平集，将其提升为该半径全部 (z) 的上界，最后才取实际 `sSup`。在 (r>0) 上权重严格为正，把 (r\,dr) 的几乎处处陈述运输到 (dr)。不能直接把二维本质上确界写成所有轴向截面的逐点上界。

**FTC 符号与无穷远。** 每个实际轴向截面都是实 Schwartz 函数。对固定 (r,z)，无穷远平方值为零，乘积可积，且

\[
 \int_z^\infty F(r,w)F_z(r,w)\,dw=-\tfrac12F(r,z)^2,
 \qquad
 \int_z^\infty F(r,w)J(r,w)\,dw=+\tfrac12F(r,z)^2.
\]

取积分范数并把非负尾积分扩大到全轴，得到

\[
 |F(r,z)|^2\le B(r),\qquad
 B(r)=2\int_{\mathbb R}|F(r,w)|\,|J(r,w)|\,dw.
\]

先用 (\sqrt{B(r)}) 支配实际值域，再取上确界和平方，得 (W(r)^2\le r^4B(r))。(B\ge0) 且对 (r\,dr) 可积，因为同一 (F,J) 的 L² 性通过 (2|FJ|\le|F|^2+|J|^2) 支付乘积可积性。实际 L² 内积 Cauchy–Schwarz 给出

\[
 \int |FJ|\,d\mu\le\|F\|_2\|J\|_2.
\]

于是 (W^2/r^4) 在 (r\,dr) 下可积并受 (B) 支配。原 `withDensity` 积分公式在 (r>0) 把它变成 (W^2/r^3) 对 (dr) 的积分；Fubini 与上式给出全径向界。轴处除法的零值不用于掩盖正半轴的可积性。

**原对数预算。** 置 (a=1/K\in(0,1))。在低半径段用全径向界，在高半径段用原 (W\le M\le\varepsilon)，得到

\[
 \int_0^aW^2/r\,dr
 \le a^2\int_0^\infty W^2/r^3\,dr
 \le2a^2\lambda^2\le2\varepsilon^2,
\]
\[
 \int_a^1W^2/r\,dr
 \le\varepsilon^2\int_a^1dr/r
 =\varepsilon^2\log K.
\]

两个区间分别先证明可积，随后按不交并相加。未用统一物理能量或任何新的 (K) 依赖常数。

## 实际形式验收和修正记录

| 项目 | 记录 |
| --- | --- |
| 研究 head | `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9` |
| workspace | `ws_6bc54a289f554e29bbbae48a2b6a12c0` |
| 已验收修订 | `77bcbfb4a39855bb6ace5fc75938f2433af47ef950e9f4358235532f0958e4e3` |
| Formal task | `lean_728622a196b442be9f157479fe76de53`；`verified-lemma / current=true` |
| 目标 bundle digest | `0d74fcdf72feb1f6347925b3bdc157de7a59a3b0e89d7a925c5979d017fba64b` |
| 实际公理依赖 | `Classical.choice`, `Quot.sound`, `propext` |
| Formal 五阶段 | 全部 exit 0；40.156611 秒 user CPU |
| 本组可测任务 | 1 准备／4 Explore／1 Formal；共 133.123475 秒 user CPU |

精确源码、全部失败诊断、每个修订和实际费用见 [verification.json](verification.json)、[最终源码](WE-v4-proof-body.txt) 与 evidence 子目录。v1 只诊断实际 (F) 的轴正则构造，含显式占位收尾且从未送 Formal；它把 `deriv_neg` 错当作函数取负的导数规则，已改为 `deriv.fun_neg`。v2/v3 是完整目标的探索稿，修正了增长函数、上确界、乘积积分和区间积分的库接口；v4 编译后用同一不可变修订单独提交 Formal。原目标、物理定义、FTC 符号和两项预算没有因编译诊断改变。未发现需要改动本段解析不等式的数学错误，库接口错误及失败原稿均保留。

最终 Formal 源码 31831 字节，不含占位证明或调试标记。固定 mathlib 为 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`、Lean 4.36.0。五阶段验收包括候选重建、内核重查、独立环境审计和可信工件重查，信任固定的已安装 mathlib，不称重查完整库。二进制工件保留服务端索引和哈希，文本导出逐页与整体哈希复核。`python verify-export.py` 检查导出字节、冻结命题、源码包装和记录的验收，不重新运行 Lean 或刷新 `current`。

## 单独解析及尺度复算

[复算程序](independent-audit.py) 与 [实际结果](independent-audit.json) 使用实际散度零、轴向旋转等变的场

\[
 u=(-yH,xH,0),\quad
 H=Ae^{-a(x^2+y^2)-b(z-z_0-c(x^2+y^2))^2},\quad a,b>0.
\]

(c\ne0) 时轴向截面中心随半径移动。Cartesian 导数是多项式乘 (H)，沿所有逃逸序列均快速衰减。此例只用于复算，不是一般证明的 Gaussian 前件。包括 (A<0)、(A=0)、非零 (c,z_0) 的三组实例，共 27 个有符号尾积分检查通过。记 (I=\sqrt{\pi/2})，精确式为

\[
 \|F\|_2^2=\frac{A^2}{4a}\sqrt{\frac\pi{2b}},\quad
 \|J\|_2^2=b\|F\|_2^2,\quad
 \lambda^2=\frac{A^2I}{4a},
\]
\[
 W(r)=|A|r^2e^{-ar^2},\quad M=\frac{|A|}{ae},\quad
 \int_0^\infty W^2/r^3=\frac{A^2}{4a},
\]
\[
 \int_0^1W^2/r=\frac{A^2}{8a^2}\bigl[1-(1+2a)e^{-2a}\bigr].
\]

在 (A=a=b=1\)、\(\varepsilon=e^{-1},K=2\) 下，\(\lambda\approx0.559758\le2\varepsilon\)，低段积分约 0.011276，高段约 0.062974，总预算约 0.364478。该纯旋流例可不满足原类未用于本引理的 (D_\varepsilon>0)，不据此声称构造了原 minimax 见证。

原 NS 缩放 (u_s(x)=s u(sx)\)、(s>0) 给出 (F_s=s^2F(sr,sz)\)、(J_s=s^3J(sr,sz)\)、(W_s(r)=W(sr)\)、(M_s=M\)。两条平方范数分别按 (s,s^3) 缩放，\(\lambda^2\) 及全径向积分均按 (s^2) 缩放。截断积分的上限变成 (s)，所以不能宣称固定单位窗口的对数积分在该缩放下不变。这里是回顾性的符号与数值核对，不是外部独立复现或同行评审。

## 原链条、文献边界及下一步

本轮支付原 [v0.2 §6](../../manuscript-v0.2-20261129.md) 的实际 (W) 子预算。论证使用标准的一维 FTC、Cauchy–Schwarz 及对数径向分割，不新增估计原创性主张。可核对的形式接口来源为固定 mathlib 的 [Schwartz 空间](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean)、[开集正测度与满测集稠密性](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/OpenPos.lean)、[无穷区间 FTC](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean) 和 [倒数积分](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Integrals/Basic.lean)。这项接口对照不替代原论文关于锐性、相位恢复障碍的文献审查。

原 \(\varepsilon,K,\eta\) 量词、两个独立平方范数渐近、三个指定 minimax 消费者、同记录反射和固定参数后平移的范围全部保留。未增加 abs+ΠQ 下界，未改为动态流或固定正 \(\varepsilon\) 的统一物理能量范围。NS-127 形式证书、Gaussian 原依赖阻塞与后续修复历史保留。生产根仍是归一化周期瞬时场，消费者绑定未建立，新生产支付 0；原服务历史与终身费用缺口未补齐。并发 Ξ 的同父有符号 (P_c/256+C) 分账、首次奇异历史与同族 Hall 仍未支付。

下一有限任务：把真实径向商预算、截面迹及本轮 (W) 预算按原积分测度和原旋流支撑接入 (T=\int rF(J_zU_r-J_rU_z)\,d\mu)，逐项证明可积性和实际乘积估计，形成原上界 P02 的同一场组合。前轮迹的最终单模块原场组合仍需单独完成；完整 P02、三 minimax 的形式组合、整篇 Lean 及动态 Ξ 均保持开放，不宣称 NS、已确认原创性或外部同行评审。
