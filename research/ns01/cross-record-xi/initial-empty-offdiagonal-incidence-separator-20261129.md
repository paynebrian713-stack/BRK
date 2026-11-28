# Ξ v0.16：initial-empty 同阈值非对角分离与 first-singular 余终义务

日期：2026-11-29（Asia/Shanghai）。  
仓库基准：main `53971a77cc93a5ab7e1ab7b2a45b5953ed204a73`。  
直接来源：

- [Ξ v0.15 局部 matched balance 与 carrier matrix](radial-local-matched-balance-offdiagonal-separator-20261129.md)，blob `18b2a9558e6979cd5ca87bf8261950872f6959df`；
- [NS-148 分离源正功](../radial-stretch/NS-148-separated-source-positive-work-20261129.md)，blob `8d8b54b6c55e9427d0c7301d035fedf15ff46df6`；
- [NS-153 阈值 signed compression](../radial-stretch/NS-153-threshold-signed-compression-20261129.md)，blob `247e22f58e6ff9deb60ddd20fbd71dd32121a385`；
- [NS-154 matched threshold memory](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)，blob `90405af8e071566bfc9b5a1077b7c1795fb36a34`；
- [NS-155 two-clock memory](../radial-stretch/NS-155-two-clock-memory-20261129.md)，blob `02a988c09bf80a4d7532e609024b84b9f33b3b72`。

证据状态：手工解析构造；未 Lean、未独立同行复核、未做本命题的穷尽新颖性检索。本文只给真实有限正规 NS 历史，不构造奇异解，不把瞬时／有限父解升级为同父 cofinal first-singular family。

## 1. 本轮精确问题

v0.15 已证明：actual source row 的 terminal arrival 与 global positive matched work 不自动命中同一 receiver column；但其中真实 NS separator 在起点已有

\[
H_\ell(\mathcal F(0))\neq0.
\]

剩余问题首先是一个严格的删除测试：

> 若只再加入
> \[
> H_\ell(\mathcal F(0))=0,
> \]
> 而不使用同父趋奇异、余终选择、阈值分离和统一事件 demand，能否强迫 arrival row 在同一抛物邻域内取得统一正 matched work？

答案是否定的。initial-empty 只清除了起点旧标签；它没有禁止同一阈值的远区 receiver 在源区稍早或稍晚越阈，也没有把 Hodge 反馈局部化。

## 2. 定理：initial-empty 本身不强迫近对角 incidence

固定黏性 \(\nu>0\)、任意有限 aperture \(C_0<\infty\) 与任意 \(\varepsilon>0\)。存在一条真实三维全空间无外力光滑轴对称 NS 的有限正规历史、一个阈值

\[
k=\ell=1,
\]

两个互不相交、离轴的轴对称小区 \(A,B\)、时间 \(0<t_A<T\)，以及 source／receiver partitions，使下列各项同时成立。

1. **起点阈值全局为空：**
   \[
   H_1(\mathcal F(0))=(\mathcal F(0)^2-1)_+=0.
   \tag{2.1}
   \]
2. **actual source row：**令 \(p_A\) 支撑于 \(A\)，并定义
   \[
   (\partial_t+b\cdot\nabla-\nu\mathcal L_5)\Omega_A
   =
   \partial_z\!\left(p_AH_1(\mathcal F)\right),
   \qquad
   \Omega_A(0)=0,
   \tag{2.2}
   \]
   \(U_A=-\partial_zA_5^{-1}\Omega_A\)。这是 v0.15 的合法 source-density partition；\(\partial_zp_A\) 产生的 cutoff commutator 保留在 (2.2) 内。
3. **terminal arrival 留在源区：**
   \[
   \int_A|\Omega_A(T)|\,dA>0.
   \tag{2.3}
   \]
4. **同一行的远区 matched work 严格为正：**存在 receiver cutoff \(q_B\) 支撑于 \(B\)，使
   \[
   \mathcal W_{AB}
   =
   -\int_{0}^{T}\int q_BU_AH_1(\mathcal F)r^2\,dA\,dt
   >0.
   \tag{2.4}
   \]
5. **源区附近不能取得统一正比例：**令 \(q_{\rm near}\) 覆盖 \(A\) 的任意固定小邻域并与 \(B\) 分离，则可安排
   \[
   \left|
   \mathcal W_{A,{\rm near}}
   \right|
   \le
   \varepsilon\,\mathcal W_{AB}.
   \tag{2.5}
   \]
   其余高阈值 receiver support 可限制在 \(A\cup B\)。因此同一 source row 的总 matched work 为正，且正量由远区 column 主导；(2.5) 不依赖近区 work 的符号。
6. **任意有限抛物 aperture 均可被跨过：**
   \[
   \operatorname{dist}(A,B)
   >
   4C_0\sqrt{\nu T}.
   \tag{2.6}
   \]

经标准 NS 自然缩放，(2.1)、(2.4)–(2.6) 和 work 比值保持，而 (2.3) 的截面 \(L^1(dA)\) arrival 按缩放参数线性放大。因此 arrival 还可超过任意预先给定的正水平。

定理只取 \(k=\ell\)。它严格排除“initial-empty 单独足够”的版本；它不排除 NS-154 §7 使用 \(\ell_j/k_j\to\infty\)、同父 cofinal first-singular 选择和统一 \(P_{c,j}\) demand 的更强 incidence theorem。

## 3. 两区初始 jet 的真实 NS 实现

### 3.1 光滑有限能量子午应变

在 \((r,z)\) 半平面的固定环带 \(r\in[r_*,2r_*]\)、\(r_*>0\) 内选两个沿轴向相距固定正距离的小球 \(A,B\)；绕轴旋转后它们是两个轴对称环形小区。离轴选择使 \(r^2dA\)、\(r^3dA\) 与平面 Lebesgue 测度在相关紧集上一致可比。取光滑、紧支撑、关于 \(r\) 轴正则的 cutoffs \(\chi_A,\chi_B\)，在各自较大内核上等于 \(1\)，支撑互不相交。令

\[
\psi_0(r,z)
=
a_A(z-z_A)\chi_A(r,z)
+
a_B(z-z_B)\chi_B(r,z),
\qquad
a_B=2a_A>0,
\tag{3.1}
\]

并定义

\[
b_0^r=-r\partial_z\psi_0,
\qquad
b_0^z=2\psi_0+r\partial_r\psi_0.
\tag{3.2}
\]

直接计算

\[
\partial_rb_0^r+\frac{b_0^r}{r}+\partial_zb_0^z=0.
\]

在两个内核上，

\[
U_0:=\frac{b_0^r}{r}=-a_A\quad\hbox{或}\quad -a_B.
\tag{3.3}
\]

故 \(b_0\) 是光滑、紧支撑、有限能量的真实无旋流子午初值，而不是外加漂移。

### 3.2 起点全空、远区先越阈

取 \(\phi_A,\phi_B\) 为支撑于对应小区的光滑轴正则 cutoffs，并在上述内核上等于 \(1\)。对 \(0<\delta\ll1\)，令

\[
\mathcal F_0^\delta
=
(1-2\delta)\phi_A+(1-\delta)\phi_B,
\qquad
u_0^\delta=b_0+r\mathcal F_0^\delta e_\theta.
\tag{3.4}
\]

支撑分离给

\[
\|\mathcal F_0^\delta\|_\infty=1-\delta<1,
\]

所以 (2.1) 成立。\(u_0^\delta\) 是光滑、紧支撑、散度自由的真实 NS 初值。

光滑 NS 局部适定性及轴对称唯一性给共同短时区间 \([0,T_0]\)；因为 \(u_0^\delta\) 在任意固定高阶 Sobolev 范数中随 \(\delta\downarrow0\) 保持有界，\(T_0\) 与所需 Taylor 常数可对小 \(\delta\) 统一。真实 \(\mathcal F\) 方程为

\[
(\partial_t+b\cdot\nabla-\nu\mathcal L_5)\mathcal F=-2U\mathcal F.
\tag{3.5}
\]

在两个平坦内核的 \(t=0\) 时刻，\(\nabla\mathcal F_0=\mathcal L_5\mathcal F_0=0\)，故

\[
\partial_t\mathcal F^\delta(0)
=
2a_A(1-2\delta)
=:g_A^\delta
\quad\hbox{于 }A,
\tag{3.6}
\]

\[
\partial_t\mathcal F^\delta(0)
=
2a_B(1-\delta)
=:g_B^\delta
\quad\hbox{于 }B.
\tag{3.7}
\]

令

\[
t_\delta=\frac{2\delta}{g_A^\delta}.
\tag{3.8}
\]

统一 \(C^2\) 时间 Taylor 展开给

\[
\mathcal F^\delta(t_\delta,\cdot)=1+O(\delta^2)
\quad\hbox{于 }A\hbox{ 内核},
\tag{3.9}
\]

而 \(a_B=2a_A\) 给

\[
\mathcal F^\delta(t_\delta,\cdot)
=
1+3\delta+O(\delta^2)
\quad\hbox{于 }B\hbox{ 内核}.
\tag{3.10}
\]

在 \(A\cup B\) 外预留固定振幅余量，并缩小 \(T_0\)，可保证本历史的 \(H_1\) support 只位于这两个小区。式 (3.9) 的 \(O(\delta^2)\) 只使 \(A\) 内各点的实际越阈时刻相差 \(O(\delta^2)\)；下面选择更长但仍远小于 \(\delta\) 的观察尺度吸收该误差。

## 4. 新生 row 的短时展开

取

\[
h_\delta=\delta^{3/2},
\qquad
T=t_\delta+h_\delta.
\tag{4.1}
\]

于是

\[
\delta^2\ll h_\delta\ll\delta.
\tag{4.2}
\]

选 \(0\le p_A\le1\) 光滑支撑于 \(A\) 的平坦内核，且 \(\partial_zp_A\not\equiv0\)。由 (3.9)、(3.5) 和 (4.2)，对 \(0\le s\le h_\delta\)，

\[
p_AH_1(\mathcal F^\delta(t_\delta+s))
=
c_A\,s\,p_A+R_\delta(s),
\qquad
c_A=2g_A^0=4a_A,
\tag{4.3}
\]

其中阈值正部在一个 \(O(\delta^2)\) 的初始薄层内可能改变具体形状，但满足

\[
\int_0^{h_\delta}
\|R_\delta(s)\|_{W^{1,\infty}}\,ds
=o(h_\delta^2).
\tag{4.4}
\]

\(t_\delta\) 以前在 \(p_A\) 内可能出现的 \(O(\delta^2)\) 越阈薄层，其累计 source 也是 \(o(h_\delta^2)\)。这一步没有重置真实旧流；它只是利用实际 first crossing 的两尺度展开。

令 \(S_b(t,s)\) 为 (2.2) 的真实光滑传播子。Duhamel 公式、传播子在平滑紧支撑数据上的短时强连续性、Lipschitz 阈值链式法则和 (4.3)–(4.4) 给

\[
\Omega_A(T)
=
\frac{c_A}{2}h_\delta^2\,\partial_zp_A
+
o_{L^1(A)}(h_\delta^2).
\tag{4.5}
\]

故小 \(\delta\) 下 (2.3) 成立。

再令

\[
K=-\partial_{zz}A_5^{-1}.
\tag{4.6}
\]

在与 source 分离的 \(B\) 上，Hodge 核光滑，故同一展开在 \(C(B)\) 中给

\[
U_A(t_\delta+s)
=
\frac{c_A}{2}s^2Kp_A
+
o_{C(B)}(h_\delta^2),
\qquad
0\le s\le h_\delta.
\tag{4.7}
\]

在含 source 的 \(A\) 上不错误宣称 Calderón–Zygmund 映射保持 \(C^0\)；离轴五维 \(L^2\) 有界性及短时能量估计给

\[
\|U_A(t_\delta+s)\|_{L^2(A,r^2dA)}
\le
Cs^2+o(h_\delta^2).
\tag{4.8}
\]

两式的误差还包含真实漂移、黏性传播及 \(t_\delta\) 前薄层；由 (4.2) 它们均低于主阶。这里没有冻结实际 NS 场：\(S_b\) 使用同一真实 \(b^\delta\)，(4.7)–(4.8) 只是其短时 Duhamel 主项。

## 5. Hodge 远区正号与近区阶数差

在五维 lift \(X=(y,z)\in\mathbb R^4\times\mathbb R\) 中，(4.6) 的离对角核为

\[
K_0(X,Y)
=
3c_5
\frac{|y-y'|^2-4(z-z')^2}{|X-Y|^7}.
\tag{5.1}
\]

把 \(A,B\) 沿轴向分得足够远且截面半径取得足够小，使任意四维角向 lifts 的轴向差都支配横向差，便可令

\[
K_0(X,Y)\le-\kappa<0
\quad
(X\in B,\ Y\in A).
\tag{5.2}
\]

由于 \(p_A\ge0\) 且非零，

\[
Kp_A\le-\kappa_A<0
\quad\hbox{于 }B\hbox{ 的一个固定子区}.
\tag{5.3}
\]

由 (3.10)，该子区在整个 \([t_\delta,T]\) 上满足

\[
H_1(\mathcal F^\delta)\ge c_B\delta.
\tag{5.4}
\]

取 \(q_B=1\) 于该子区。将 (4.7) 代入 matched work；\(t_\delta\) 以前 source row 只在长度与振幅均为 \(O(\delta^2)\) 的薄层出现，其对完整 \([0,T]\) work 的贡献为 \(o(\delta h_\delta^3)\)。于是

\[
\mathcal W_{AB}
\ge
c\,\delta\int_0^{h_\delta}s^2\,ds
+o(\delta h_\delta^3)
\ge
c_1\delta h_\delta^3>0.
\tag{5.5}
\]

另一方面，\(A\) 的固定邻域内

\[
0\le H_1(\mathcal F^\delta)
\le C(h_\delta+\delta^2)
\le C'h_\delta.
\tag{5.6}
\]

由 (4.8)、固定邻域的有限测度以及 \(\|H_1\|_{L^2(A,r^2dA)}\le Ch_\delta\)，Cauchy–Schwarz 给；同一 prehistory 薄层为 \(o(h_\delta^4)\)

\[
|\mathcal W_{A,{\rm near}}|
\le
C\int_0^{h_\delta}s^2h_\delta\,ds
+o(h_\delta^4)
\le
C_2h_\delta^4.
\tag{5.7}
\]

结合 (5.5)，

\[
\frac{|\mathcal W_{A,{\rm near}}|}
{\mathcal W_{AB}}
\le
C\frac{h_\delta}{\delta}+o(1)
=
C\delta^{1/2}+o(1)
\longrightarrow0.
\tag{5.8}
\]

因此给定 \(\varepsilon\)，取 \(\delta\) 足够小即得 (2.5)。由于高阈值 receiver support 只在 \(A\cup B\)，同一 source row 的总 work 为

\[
\mathcal W_A
=
\mathcal W_{AB}
+
\mathcal W_{A,{\rm near}},
\tag{5.9}
\]

并在小 \(\delta\) 下严格为正。注意本证明不需要断言 diagonal entry 为负；阶数差已经排除任何由 initial-empty 单独产生的统一近对角正比例。

## 6. 抛物分离与缩放

两个小区的物理距离 \(d_0>0\) 固定，而

\[
T=t_\delta+h_\delta=O(\delta).
\]

故对每个预先给定的 \(C_0<\infty\)，再缩小 \(\delta\) 可使

\[
d_0>4C_0\sqrt{\nu T},
\]

即 (2.6)。

标准 NS 缩放

\[
u_\lambda(t,x)=\lambda u(\lambda^2t,\lambda x)
\]

使 \(\mathcal F,k,\ell\) 同乘 \(\lambda^2\)，临界 matched work 与无量纲抛物分离比不变，而

\[
\|\Omega_{A,\lambda}(T_\lambda)\|_{L^1(dA)}
=
\lambda\|\Omega_A(T)\|_{L^1(dA)}.
\]

所以任意正 arrival level 都可在不改变 (2.5)–(2.6) 的前提下实现。每个缩放成员仍是有限正规历史。

## 7. 这一步排除什么、保留什么

本轮严格排除：

\[
\boxed{
H_\ell(\mathcal F(0))=0
\quad\text{本身不推出}\quad
\text{arrival row 的近对角正 work 比例}.
}
\tag{7.1}
\]

构造揭示了 initial-empty 真正保存的信息：row 在起点没有旧标签。它没有保存：

1. 哪个空间 cell 最先越阈；
2. 远区 receiver 是否已在同一窗口稍早越阈；
3. source row 的 Hodge 反馈是否留在出生区；
4. global positive work 在 receiver columns 间怎样分配；
5. 同父趋奇异 family 中哪些 columns 可以重复承担需求。

但本轮没有排除更强命题。它有四个明确缺口：

1. 只用 \(k=\ell\)，没有实现 NS-154 §7 的 \(\ell_j/k_j\to\infty\)；
2. 每个 \(\delta\) 是一条有限正规父解，不是同一父解上的 cofinal 无限事件；
3. 没有首次奇异假设及 \(P_{c,j}\) 的统一正 demand；
4. 远区 \(B\) 在 \(A\) row 主出生前已越过同一阈值；一个真正的 selection-order theorem 可以尝试禁止或收费这种先行 receiver。

因此这不是 NS-154 first-singular incidence 的反例，更不是 NS 正则性结论。它只证明 v0.15 的重开条件不能写成“补上 initial-empty 即可”。

## 8. 债务迁移与唯一下一步

本轮 scoped 负结果记为

\[
\textbf{XI-INITIAL-EMPTY-ALONE-INCIDENCE-NOGO-01}.
\]

它停止把 **XI-INITIAL-EMPTY-SOURCE-WORK-INCIDENCE-01** 理解为单一空阈值引理。父义务

\[
\textbf{XI-RADIAL-ARRIVAL-WORK-COMMON-CARRIER-01}
\]

仍未关闭，并保留 leakage/payment 项。incidence 的真正剩余版本改写为

\[
\textbf{XI-FIRST-SINGULAR-COFINAL-INCIDENCE-01}.
\]

该命题必须在 NS-154 §7 的同一父解、同一 cofinal 抽取上，实际使用至少一项本有限构造没有的结构：

- \(\ell_j/k_j\) 的分离及阈值选择顺序；
- first-singular \(P_{c,j}\)／matched-work 的统一正需求；
- 不交窗口与同父历史的非重复支付；
- 对先行远区 receiver 的排除、归属或独立收费。

所需结论仍是

\[
\sum_{\gamma\sim\delta_j}
\mathcal W_{\alpha_j\gamma}
\ge
c\,P_{c,j}
\quad\text{或同一事件 demand},
\qquad
c>0\text{ 与 }j\text{ 无关}.
\tag{8.1}
\]

唯一下一步：回到 NS-154 §7 的量词顺序，做一个 backward deletion audit。逐项检查 \(\ell_j/k_j\to\infty\)、终端选择和 \(P_c\) 增长中，究竟哪一项能排除本稿的“两区先行 receiver”机制。若仍只能得到 global work、global age、矩阵总正值或不同中心的分别下界，应停止 incidence 路线，不把它记作 common-carrier 推进。

## 9. BRK 与证据边界

本轮实际刷新 `NS_INTERACTION_DEV_V01`：

- head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；
- contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`；
- scope：normalized periodic smooth instantaneous fields；
- consumers、payments、verified results 为空；
- consumer-control、commutator、joint-budget、scale-uniformity、formal-binding 五债未单独认证；
- related-debt 文本检索无匹配；
- real dynamics、infinite scale、cross-component binding 与 mathematical-bound mapping 未建立。

本构造使用真实全空间有限历史、局部强解 Taylor 展开、actual source partition、短时 Duhamel 和离对角 Hodge 核。它不属于当前 BRK 冻结域，也没有合适的有限代数 Lean 内核，故不新建 Lean 工作区。Git 合并不产生 BRK settlement、consumer 选择或历史剪枝。

## 10. 结论

\[
\boxed{
\begin{array}{c}
\text{同一阈值可以在起点全局为空，}\\
\text{远区 receiver 先越阈而源区 row 稍后出生，}\\
\text{同一 actual row 的 terminal arrival 留在 }A,\\
\text{其正 matched work 却由抛物远距的 }B\text{ 主导，}\\
\text{且任意固定源区邻域的 work 比例趋于零。}
\end{array}}
\]

所以 initial-empty 不是 v0.15 separator 所缺的空间刚性；真正尚未检验的是同父 first-singular cofinal selection、分离阈值和统一 demand 能否共同产生 near-diagonal incidence。
