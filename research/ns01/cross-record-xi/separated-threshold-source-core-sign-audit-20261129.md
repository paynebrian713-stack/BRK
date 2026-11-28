# Ξ v0.19：分离阈值 source-core 的严格负主项与 near-incidence 删除测试

日期：2026-11-29（Asia/Shanghai）。  
仓库基准：main a834aca201cac6fa34a3ede5ad79b7519f784b43。  
直接来源：

- [Ξ v0.16 initial-empty 同阈值非对角分离](initial-empty-offdiagonal-incidence-separator-20261129.md)，blob 87a0f251d44dba805b6f7da102123e3dd296b727；
- [Ξ v0.18 first-crossing receiver charge 审计](first-crossing-receiver-charge-zero-currency-audit-20261129.md)，blob 1fe94d9119341dc988d23ade3eec0b75d24d4d40；
- [NS-154 matched threshold memory](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)，blob 90405af8e071566bfc9b5a1077b7c1795fb36a34。

证据状态：对真实光滑轴对称 NS 局部 source-label 方程的手工算子恒等、对 v0.16 型短时 crossing jet 的条件渐近定理，以及债务删除审计。没有构造新的 \(k<\ell\) initial-empty 完整 NS separator，没有证明整个 terminal-near column 总和为负，没有建立同父 cofinal first-singular family，未 Lean、未独立同行复核，不结清 NS、Gate P、Ξ 或 BRK 根义务。

## 1. 本轮问题与结论

v0.18 留下的精确测试是：在 source core 上 \(k<\ell\) 且 \(|\mathcal F|>\ell\) 时，

\[
H_k(\mathcal F)
=
H_\ell(\mathcal F)+C_{\ell k},
\qquad
C_{\ell k}:=\ell^2-k^2>0.
\tag{1.1}
\]

新增的 constant baseline \(C_{\ell k}\) 会不会给 selected source row 的 near receiver 强迫一个统一正 work，从而阻止 v0.16 的 off-diagonal 机制？

答案在 v0.16 实际使用的 source-matched flat-core column 上是否定的，而且符号恰好相反：

\[
\boxed{
\text{constant baseline 的首项严格为负，}
\quad
\text{并比同源 }H_\ell\text{ 项高一阶。}
}
\tag{1.2}
\]

更精确地，设 crossing 后的 source density 在一个离轴平坦 core 内满足

\[
p_AH_\ell(\mathcal F(t_\ell+s))
=
c_As\,p_A+R(s),
\qquad
c_A>0,
\tag{1.3}
\]

其中 \(0\le p_A\le1\)、\(\partial_zp_A\not\equiv0\)，且误差满足 v0.16 型短时小量条件。取同一个 \(q_A=p_A\) 作 receiver column。若该 column 位于 \(|\mathcal F|>\ell\) 的 core 内，则在长度 \(h\downarrow0\) 的观察窗上

\[
\boxed{
\begin{aligned}
\mathcal W^{\rm core}_{AA}(h)
={}&
-\frac{c_AC_{\ell k}}6\,\mathcal Q(p_A)\,h^3
-\frac{c_A^2}{8}\,\mathcal Q(p_A)\,h^4\\
&+o(C_{\ell k}h^3+h^4),
\end{aligned}}
\tag{1.4}
\]

其中

\[
\mathcal Q(p_A)
=
\int p_AKp_A\,r^2dA
=
\int\left(r^2|\nabla v_A|^2+\frac12v_A^2\right)dA
>0.
\tag{1.5}
\]

所以任意固定 \(C_{\ell k}>0\) 下，足够短时有

\[
\mathcal W^{\rm core}_{AA}(h)<0.
\tag{1.6}
\]

这排除的是“仅由 \(H_k=H_\ell+C_{\ell k}\) 就得到 source-near 正 coercivity”的版本。它不排除 collar、其他 near columns、真实长历史或 source-row selection 共同产生正量。

## 2. 冻结对象

沿用 v0.15–v0.18 的真实三维全空间光滑有限能量轴对称无外力 NS 正规窗口。记

\[
\mathcal F=\frac{u^\theta}{r},
\qquad
U=\frac{u^r}{r},
\qquad
\mathcal L_5
=
\partial_{rr}+\frac3r\partial_r+\partial_{zz},
\qquad
A_5=-\mathcal L_5,
\tag{2.1}
\]

\[
H_a(x)=(x^2-a^2)_+.
\tag{2.2}
\]

对一个 physical source partition \(p_A\)，source row 由

\[
(\partial_t+b\cdot\nabla-\nu\mathcal L_5)\Omega_A
=
\partial_z\!\left(p_AH_\ell(\mathcal F)\right),
\qquad
\Omega_A(t_\ell)=0,
\tag{2.3}
\]

\[
U_A=-\partial_zA_5^{-1}\Omega_A
\tag{2.4}
\]

给出。本文只检查 crossing 后的 newborn row；不删除真实 \(b\)、黏性传播或其他 source rows，只把它们计入短时余项。

定义冻结 Hodge 算子

\[
K=-\partial_{zz}A_5^{-1}.
\tag{2.5}
\]

v0.16 的 flat-core 机制给出一种标准局部模型：source threshold 刚越过后，实际 \(H_\ell\) 在 \(p_A\) 的支撑上以同一正速度出生，而空间 source profile 由 \(p_A\) 提供。因此主项正是 (1.3)。

需要明确区分三个区域：

1. source core：\(p_A\) 支撑且 \(|\mathcal F|>\ell\)，可用 (1.1)；
2. collar：\(k<|\mathcal F|\le\ell\)，此处不能写成 \(H_\ell+C_{\ell k}\)；
3. 其他 near/far receiver columns：不由本轮的 \(q_A=p_A\) 恒等控制。

## 3. 引理 A：source-matched Hodge 二次型严格为正

令

\[
v_A=A_5^{-1}\partial_zp_A.
\tag{3.1}
\]

则

\[
Kp_A=-\partial_zv_A.
\tag{3.2}
\]

在 \(r^2dA\) 配对下积分分部，

\[
\begin{aligned}
\int p_AKp_A\,r^2dA
&=
-\int p_A\partial_zv_A\,r^2dA\\
&=
\int(\partial_zp_A)v_A\,r^2dA\\
&=
\langle A_5v_A,v_A\rangle_{r^2}.
\end{aligned}
\tag{3.3}
\]

NS-154 的加权分部积分给

\[
\langle A_5v_A,v_A\rangle_{r^2}
=
\int\left(r^2|\nabla v_A|^2+\frac12v_A^2\right)dA.
\tag{3.4}
\]

因此

\[
\mathcal Q(p_A):=\langle p_A,Kp_A\rangle_{r^2}\ge0,
\tag{3.5}
\]

且只要 \(\partial_zp_A\not\equiv0\)，便有 \(\mathcal Q(p_A)>0\)。

这是 NS-154 (154.7) 的同一个 source-matched 负号，现把 receiver 拆成 separated-threshold baseline 与同源部分。它不是对任意不同 source/receiver profile 的正定性陈述。

## 4. 引理 B：flat-core frozen birth 的 baseline 仍是负号

先冻结一个时刻，并令 source density 为

\[
g=a\,p_A,
\qquad a>0.
\tag{4.1}
\]

其 newborn radial response 是

\[
\dot U_A=Kg=aKp_A.
\tag{4.2}
\]

在 source core 上，source-matched receiver column 为

\[
p_AH_k
=
p_AH_\ell+C_{\ell k}p_A
=
(a+C_{\ell k})p_A.
\tag{4.3}
\]

于是冻结出生 work 精确为

\[
\begin{aligned}
-\int \dot U_A\,p_AH_k\,r^2dA
&=
-a(a+C_{\ell k})
\int p_AKp_A\,r^2dA\\
&=
-a(a+C_{\ell k})\mathcal Q(p_A)
<0.
\end{aligned}
\tag{4.4}
\]

所以 separated threshold 没有把同源瞬时抑制翻成正号；它只乘上一个更大的正 receiver 系数。

特别地：

- \(C_{\ell k}=0\) 时回到同阈值自抑制；
- \(C_{\ell k}>0\) 时新增项仍是负的；
- \(C_{\ell k}\) 越大，source-matched baseline 的负主项越大，而不是越接近正 incidence。

## 5. 定理 C：v0.16 型短时 crossing jet 的精确阶数

假设在 \(0\le s\le h\) 上，(1.3) 的误差满足

\[
\int_0^h\|R(s)\|_{W^{1,\infty}}\,ds=o(h^2),
\tag{5.1}
\]

并且真实短时传播子、Hodge 恢复及 crossing 前薄层给出的总余项与 v0.16 (4.3)–(4.8) 同阶。Duhamel 强连续性于是给 source core 的局部 \(L^2(r^2dA)\) 展开

\[
U_A(t_\ell+s)
=
\frac{c_A}{2}s^2Kp_A+\rho_U(s),
\tag{5.2}
\]

其中

\[
\int_0^h\|\rho_U(s)\|_{L^2(\operatorname{supp}p_A,r^2dA)}\,ds
=
o(h^3).
\tag{5.3}
\]

在 source core 取 \(q_A=p_A\)。由 (1.1)，

\[
q_AH_k
=
p_AH_\ell+C_{\ell k}p_A.
\tag{5.4}
\]

故

\[
\mathcal W^{\rm core}_{AA}(h)
=
-C_{\ell k}\int_0^h\langle U_A,p_A\rangle_{r^2}\,ds
-\int_0^h\langle U_A,p_AH_\ell\rangle_{r^2}\,ds.
\tag{5.5}
\]

把 (1.3)、(5.2) 代入，第一项为

\[
-\frac{c_AC_{\ell k}}2
\int_0^h s^2\,ds\,\mathcal Q(p_A)
+o(C_{\ell k}h^3)
=
-\frac{c_AC_{\ell k}}6\mathcal Q(p_A)h^3
+o(C_{\ell k}h^3).
\tag{5.6}
\]

第二项为

\[
-\frac{c_A^2}{2}
\int_0^h s^3\,ds\,\mathcal Q(p_A)
+o(h^4)
=
-\frac{c_A^2}{8}\mathcal Q(p_A)h^4
+o(h^4).
\tag{5.7}
\]

这证明 (1.4)。

相对于 v0.16 的 equal-threshold 阶数：

- 原 near work 的自然同源阶是 \(h^4\)；
- separated threshold 新增一个 \(C_{\ell k}h^3\) 主项；
- 但该三阶主项严格为负，不是正的 near incidence。

## 6. 对 common-carrier 消费者的含义

v0.18 的三分测试现在有明确答案：

\[
\boxed{
\text{source-matched core 不具有统一正下界；
其 leading work 反而严格为负。}
}
\tag{6.1}
\]

因此不能再用“\(\ell/k\) 分离后 source 区自动带一个正 baseline”作为

\[
\sum_{\gamma\sim\delta_j}
\mathcal W_{\alpha_j\gamma}
\ge cP_{c,j}
\tag{6.2}
\]

的依据。

若仍要证明 aggregate terminal-near 正 incidence，至少必须由本轮没有控制的项补回

\[
\frac{c_AC_{\ell k}}6\mathcal Q(p_A)h^3
+
\frac{c_A^2}{8}\mathcal Q(p_A)h^4
+
c\,P_{\rm event},
\tag{6.3}
\]

这些项只能来自：

1. \(k<|\mathcal F|\le\ell\) 的 collar；
2. 与 \(p_A\) 不同的其他 near receiver columns；
3. 较长历史中的输运、扩散或 source-profile 变形；
4. 其他 physical source rows；
5. 一个新的 joint source–receiver coercivity theorem。

同时仍须支付 v0.15 的 moving-cutoff leakage 与 rest-source work。式 (6.3) 是新义务，不由阈值代数、initial-empty、first-crossing 时间或 NS-154 的 global work 下界自动提供。

## 7. 本轮 scoped 结果与不能升级的内容

本轮记入

\[
\textbf{XI-SEPARATED-THRESHOLD-SOURCE-CORE-POSITIVE-SIGN-NOGO-01}.
\tag{7.1}
\]

它支付的精确内容是：

> 对 v0.16 型 flat-core newborn source row，取 source-matched receiver column \(q_A=p_A\) 时，separated-threshold baseline 的首项是严格负的 \(C_{\ell k}h^3\) Hodge 二次型；因此 \(H_k=H_\ell+C_{\ell k}\) 本身不能提供正 near coercivity。

以下内容全部保持开放：

- \(\textbf{XI-SEPARATED-THRESHOLD-INITIAL-EMPTY-OFFDIAGONAL-TEST-01}\) 的完整真实 NS 构造；
- \(\textbf{XI-FIRST-SINGULAR-SOURCE-ROW-COHERENCE-01}\)；
- \(\textbf{XI-FIRST-SINGULAR-ROW-NEAR-COLUMN-01}\)；
- \(\textbf{XI-RADIAL-CARRIER-LEAKAGE-PAYMENT-01}\)；
- umbrella \(\textbf{XI-FIRST-SINGULAR-COFINAL-INCIDENCE-01}\)。

本轮尤其没有证明：

1. 整个几何 near 区的 work 都非正；
2. 任意 source profile 与任意 receiver cutoff 都有该符号；
3. separated-threshold far column 必能压过负 core；
4. v0.16 的真实 initial-empty jet 已经实现任意 \(\ell/k>1\)；
5. 瞬时／短时结论可升级为同父 first-singular 历史。

## 8. 下一项有界动作

下一目标改为

\[
\textbf{XI-SEPARATED-THRESHOLD-FAR-COLUMN-COMPETITION-01}.
\tag{8.1}
\]

先做冻结 Hodge 三区测试，而不是直接构造 cofinal family。写

\[
H_k=H_\ell+a,
\qquad
0\le a\le C_{\ell k},
\tag{8.2}
\]

其中 source core 强制 \(a=C_{\ell k}\)，中振幅区允许 \(0<a<C_{\ell k}\)。对一个非负紧支撑 source profile \(g\)，比较

\[
-\langle Kg,H_\ell+a\rangle_{r^2}
\tag{8.3}
\]

在 source core、轴向负核远区和横向正核遗漏区之间的精确质量平衡。

成功标准二选一：

1. 构造一个满足阈值可实现性约束的 smooth receiver profile，使 far positive work 严格压过 (1.4) 的负 core；随后才把它升级为真实 \(k<\ell\) initial-empty NS jet；
2. 证明所有 admissible receiver profiles 都不能压过负 core，从而得到一个真正的 separated-threshold incidence 候选。

无论哪一种，都必须保留 collar、source-row identity、initial-empty 量词与 leakage；冻结 kernel 成功不自动成为真实历史。

## 9. BRK 与证据边界

本轮重新读取的 BRK 现态仍为：

- research id：NS_INTERACTION_DEV_V01；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- scope：normalized periodic smooth instantaneous fields；
- consumers、payments、verified results 为空；
- consumer-control、commutator、joint-budget、scale-uniformity、formal-binding 五项根义务均未单独认证。

related-debt 文本检索没有返回匹配；这不证明本债与其他债无关系。在线 stagnation／representation-churn 只是启发性信号，不能代替 (3.3)–(5.7) 的数学检查。当前冻结 contract 不覆盖本文的全空间真实 NS crossing jet，也没有适合该算子／短时 PDE 渐近的现成 Lean 模板，故不新建工作区、不修改生产 contract、不把 Git 合并记作 settlement。

## 10. 结论

\[
\boxed{
\begin{array}{c}
k<\ell\text{ 在 source core 确实加入了 }C_{\ell k}=\ell^2-k^2,\\
\text{但对 source-matched newborn row，}\\
-\langle Kp_A,(C_{\ell k}+c_As)p_A\rangle_{r^2}<0.\\
\text{因此新增 baseline 是三阶负自抑制，}\\
\text{同源 }H_\ell\text{ 项是四阶负自抑制。}\\
\text{阈值分离本身不提供正 near incidence；}\\
\text{下一步必须直接比较 far-column 正功与该负 core。}
\end{array}
}
