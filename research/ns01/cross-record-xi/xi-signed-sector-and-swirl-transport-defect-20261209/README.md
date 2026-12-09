# 原净功的加权符号判据与旋流演化缺陷

2026-12-09（Asia/Shanghai），NS-01 / Ξ。基准 7c28aa9051c6505f0eb3433e4779dea97ad331c3。接续 [#357 原门与出生密度](../xi-joint-prefix-birth-time-density-20261209/README.md)、[#354 同一出生配对](../xi-paired-cross-lag-norm-and-overlap-20261209/README.md) 和 [#352 完整超额窗](../xi-whole-window-source-pair-renewal-20261209/README.md)。固定原全空间、无外力、黏性一、有限能量、有界环量严格轴对称强父解，原 \(\eta,B,Q_n,B_n,\ell,k,P_c\) 全程保留。本稿以窗内误差恢复原四端配对的完整正偶核，得到有符号能量判据和可追踪的实际演化缺陷。连续推导待独立复核。BRK 在线连接返回会话终止，形式验收未刷新。

## 1. 以同窗误差恢复同档及相邻滞后的完整配对

令 \(W=[b_0,T]\) 为正规晚窗，\(\theta(s,t)\in[0,1]\) 是仅选时间对的权，可取单一滞后档、相邻档的并集，或整个原窗。写 \(w_t(s)=\mathbf1_B(t)\eta_t(s)\theta(s,t)\)，实际 \(\eta\) 不按窗重置。对 \(j=0,\ell,k\) 记 \(G_0=\partial_z F^2\)，\(G_q=\partial_z(F^2-q^2)_+\)。设
\[
 \mathcal W^0(W;\theta)=-\int_{b_0\le s<t\le T}
        w_t(s)\langle G_0(s),T_{s,t}\mathscr P G_k(t)\rangle_\mu\,ds\,dt .
\]
这是同一时间门下未作空间切割的读数。记 \(\mathcal R_0(W;\theta)\) 为 [#312 §1](../xi-ordered-source-gaps-20261208/README.md) 完整原余项限制至同一批时间对。对任意 \(\epsilon>0\)，对所有足够晚的固定正规 \(b_0\)，有
\[
 \big|\mathcal W^0(W;\theta)-\mathcal R_0(W;\theta)\big|
 \le \epsilon P_c(W)+C_{\epsilon,b_0} \quad (b_0\le T<T_*).
\tag{1}
\]
常数统一于 \(T\) 和时间权。证明需要把以前的前缀绝对费用转到当前窗。

- [#293 (1)](../xi-two-end-axial-transport-20261206/README.md) 恢复完整 \(G_0\) 的低出生标签只付统一常数。其物理 \(L^2\) 估计允许任意 \(0\le w_t(s)\le1\)，故这里不要求整个旧前缀始终活跃。
- 原径向接收外区 \(r_y\ge h_\delta(t)\) 的费用为 \(C P_c(W)\int_{b_0}^{T_*}D_\theta(t)/h_\delta(t)\,dt=o_{b_0\uparrow T_*}(1)P_c(W)\)，此处 \(D_\theta(t)\) 指物理旋流耗散密度。用原 \(h_\delta\) 和原尾量换元，时间权只作用在积分外。[#291 §4](../xi-angular-variation-dissipation-20261206/README.md) · [v0.55 (55.2)–(55.3)](../xi-v055-radial-exterior-swirl-budget-20261201.md)
- 将 #291 (3) 从 \(b_0\) 积到 \(T\)，并分别对固定 \(q=k,\ell\) 做同样阈值估计。设 \(Z_q(W)=\int_W\int_{\{|F|>q\}}r^{-5/2}|\partial_z u^\theta|\,d\mu\,dt\)，则
\[
 Z_q(W)\le C_q(b_0)+C_q\sqrt{\mathfrak d_b(b_0)}\sqrt{P_c(W)},\qquad
 \mathfrak d_b(b_0)=\int_{b_0}^{T_*}(\|\partial_z b\|_{2,\mu}^2+\|(b^r/r)_-\|_{2,\mu}^2)dt .
\]
\(\mathfrak d_b(b_0)\to0\)。这一步保留实际 \(b_0\) 的 \(M(b_0)\) 起始迹，不用全前缀的 \(o(P_c(a,T))\) 替代窗内费用。#291 单端小权绝对费用仍按其原 \(\sqrt{1+P_c(a,t)}\) 读数。只在上界用 \(\sqrt{1+P_c(a,t)}\le\sqrt{1+P_c(a,b_0)}+\sqrt{P_c(W)}\)，再代入 \(Z_k(W)\) 并用 Young 即得任意小窗内份额加 \(C_{\epsilon,b_0}\)。
- [#295 (1)–(3)、§4](../xi-paired-level-interval-sign-20261206/README.md) 的 \(H\le L_{\rm cut}\) 及 \(E^c\) 费用是 \(C L_{\rm cut}\nu_\ell(W)\nu_k(W)\)，分别限在本窗出生与接收端。原 \(\nu_q(W)\) 是 \(Z_q(W)\) 的固定倍数。代入同一个 \(Z_q(W)\) 界，乘积的 \(P_c(W)\) 系数随 \(b_0\) 趋晚而小，交叉项由 Young 和固定 \(b_0\) 常数支付。共同 \(E\) 按原四端恢复，每个补集加回一次。

这些都控制前述时间选取下的绝对误差，故可先在 \(\theta\) 中合计同档及相邻档。若还要读 #354、#357 扣过的具体空间／整对小份额，须把其互补费用算进同一个误差。当前判据直接作用于完整的时间组及其原 \(\mathcal R_0\)，不能把任意 \(I,J\) 空间掩码放进下面的算子而省去该桥。

## 2. 实际齐次传播的出生场和当前接收场

设 \(A=-\Delta_5,\ dm_5=r^3dr\,dz\)；角常数均按原归一化省略。记 \(a_t=\int_{b_0}^t w_t(s)ds\)。在 \(a_t>0\) 时定义
\[
 g_t=a_t^{-1}\int_{b_0}^{t}w_t(s)S_b(t,s)G_0(s)\,ds,\qquad
 p=A^{-1}g_t,\qquad q=A^{-1}G_k(t).
\tag{2}
\]
这是从同一真实传播到 \(t\) 的全部出生后再比较当前接收。同一 \(t\) 若只选某个滞后档，\(a_t,g_t\) 自该档计算。选相邻档之并时在 (2) 先加真实出生再归一化。\(a_t=0\) 的读数取零。

旋向 Laplace 恒等式 \(-\Delta_3(r\phi e_\theta)=r(A\phi)e_\theta\) 给原 Newton 核 \(\mathscr P h=r^2 A^{-1}(h/r)\)。在 \(dm_5\) 用 \(A^{-1}\) 的自伴性，原 \(\mathcal W^0\) 的时间密度是
\[
 -a_t\int r^2p\,Aq\,dr\,dz=-a_t\,\mathfrak B(p,q),\qquad
 \mathfrak B(p,q)=\int\bigl(r^2\nabla p\cdot\nabla q-rp\,q_r\bigr)\,dr\,dz .
\tag{3}
\]
可先用光滑提升。正规前缀上 \(G_0,G_k,G_k/r\in L^1\cap L^2(dm_5)\)。对前两者用 \(\|F\|_{2,5}=\|u^\theta\|_{2,\mu}\)、对应轴向导数和 \(\|F\|_\infty\)；对 \(G_k/r\) 用实际 \(F,\partial_z u^\theta\) 和角向梯度范数。\(S_b\) 在固定正规前缀的 \(L^1,L^2(dm_5)\) 界由 \(\operatorname{div}_5 b=2b^r/r\) 有界得到。五维 Fourier 低频的 \(|\xi|^{-4}\) 可积保证两势属于 \(H^2_5\)。径向 Hardy \(\int r|f|^2\le\int r^3|f_r|^2\)、径向加权插值及 \(\int|\phi|^2 dr\,dz\le4\int r^2|\phi_r|^2dr\,dz\) 支撑其下述能量范数。对光滑离远端近似后按这些范数传递 (3)。[原正偶角核](../xi-whole-gate-axial-sign-20261206/README.md) · [五维流函数，式 (2)–(4)](https://arxiv.org/html/2610.24142v1)

## 3. 一个带定量角度的真符号判据

设
\[
 \|\phi\|_{\mathscr H}^{2}
     =\int \left(r^2|\nabla\phi|^2+\tfrac12|\phi|^2\right)\,dr\,dz .
\]
它与 \(D_c\) 使用同一个径向形式，作用对象是势；没有把势的能量另记为原耗散预算。在 \(x=\log r\) 令 \(\widetilde p=e^{x/2}p(e^x,z)\)，\(q\) 同样处理。精确地
\[
 \mathfrak B(p,q)=(p,q)_{\mathscr H}+\mathfrak K(p,q),\qquad
 \mathfrak K(p,q)=-\int\widetilde p\,\widetilde q_x\,dx\,dz,
\]
\[
 \|p\|_{\mathscr H}^{2}=\int (|\widetilde p_x|^2+e^{2x}|\widetilde p_z|^2
                                      +\tfrac34|\widetilde p|^2)\,dx\,dz.
\]
\(\mathfrak K\) 反对称，且
\[
 |\mathfrak K(p,q)|
 \le \tfrac12(\|\widetilde p_x\|_2\|\widetilde q\|_2+
                   \|\widetilde p\|_2\|\widetilde q_x\|_2)
 \le \tfrac1{\sqrt3}\|p\|_{\mathscr H}\|q\|_{\mathscr H}.
\tag{4}
\]
在 \(\mathscr H\) 的实 Hilbert 完备化中，相应反自伴算子 \(K\) 满足 \(\|(1+K)q\|^2=\|q\|^2+\|Kq\|^2\)，故 \(|\mathfrak B(p,q)|\le(2/\sqrt3)\|p\|\|q\|\)。

若两势均非零，记 \(\gamma_t=(p,q)_{\mathscr H}/(\|p\|\|q\|)\)。从 \(q\) 分出沿 \(p\) 的分量，利用 \(\mathfrak K(p,p)=0\)，得到
\[
 \mathfrak B(p,q)\ \ge\ \|p\|\|q\|
                 \left(\gamma_t-\sqrt{1-\gamma_t^2}/\sqrt3\right).
\tag{5}
\]
当 \(\gamma_t\ge1/2\) 时，原未切空间的时间密度非正。零势时密度为零。这个判断可在同一个接收时刻对合并后的相邻滞后档使用。按 \(t\) 选出 (5) 的非正集合，(1) 给该时间组在原 \(\mathcal R_0\) 的上界 \(\epsilon P_c(W)+C_{\epsilon,b_0}\)。任何其余时间组仍保留实际符号；全窗超额并未默认集中到某一档。

## 4. 把真正的失配落到实际旋流方程

令 \(Q=F^2,\ U=b^r/r\)，\(D_b=\partial_t+b\cdot\nabla-\Delta_5\)。由真实旋流方程，轴向源自身满足
\[
 D_b G_0=\Sigma,\qquad
 \Sigma=-2\partial_z|\nabla F|^2-4\partial_z(UQ)-(\partial_z b)\cdot\nabla Q .
\tag{6}
\]
按同一真实齐次 \(S_b\) 写 Duhamel，(2) 的失配势为
\[
 d_t=A^{-1}[G_0(t)-g_t]
  =A^{-1}\left[\frac1{a_t}\int_{b_0}^{t}w_t(s)\int_s^t
                              S_b(t,v)\Sigma(v)\,dv\,ds\right].
\tag{7}
\]
等式可先在光滑正规前缀的分布配对中成立，合计后由 (2) 的 \(L^1,L^2(dm_5)\) 终端范数解释势。窗内实际耗散、压缩和轴向漂移交换都保留在同一失配中，(7) 不需要对阈值交界处的分布求导。

记 \(z_t=A^{-1}\partial_z\min(Q(t),k^2)\)。则 \(q=p+d_t-z_t\)。由 (3) 令两势取 \(z_t\)，在轴向分部，得
\[
 \|z_t\|_{\mathscr H}^{2}
 =-\int r^2 (z_t)_z \min(Q,k^2)\,dr\,dz,\qquad
 \|z_t\|_{\mathscr H}^2\le k^2\int r^2F(t)^2\,dr\,dz .
\]
右端有全历史有限时间积分，来自物理旋流能量和 \(\int\|F(t)\|_{2,\mu}^2dt\) 的乘积界。由于 \(0\le a_t\le T_*-a\)，原固定接收阈值造成的误差只需统一加性常数。使用 (4) 保留同一场的负项，
\[
 -\mathfrak B(p,p+d_t-z_t)
 \le -\|p\|^2+\frac{2}{\sqrt3}\|p\|\|d_t-z_t\|
 \le \tfrac13\|d_t-z_t\|^2 .
\]
由 (1)，对于任意固定 \(\kappa>0\) 有完整窗上界
\[
 \boxed{\qquad
 \mathcal R_0(W;\theta)\le\epsilon P_c(W)+C_{\epsilon,\kappa,b_0}
       +\frac{1+\kappa}{3}
                \int_W a_t\,\|d_t\|_{\mathscr H}^2\,dt .
 \qquad}
\tag{8}
\]
(8) 与原 \(P_c\) 同尺度。没有按档另领一份出生耗散。若整窗 \(\mathcal R_0-\beta P_c\) 失效，固定晚截点 \(b_0\) 后可由 #352 预设超额超过 \(C_{\epsilon,\kappa,b_0}\)，故以 \(\theta=1\) 验收时，(7) 的实际演化失配累计须承担 \((\beta-\epsilon)P_c(W)\) 量级及任意预设的额外余额。对单一滞后组可用原时间权检验同样条件，其在整窗中的份额仍需实证。

(7) 还能直接化为同一真实伴随上的检验。令 \(\lambda_t(v)=a_t^{-1}\int_{b_0}^v w_t(s)ds\)，取光滑紧支撑的测试势 \(\varphi\)，记 \(\Psi_{v,t}=T_{v,t}(r\varphi)\)。交换 (7) 的出生和演化积分，再用 \(\operatorname{div}_\mu\partial_z b=0\)，得
\[
 \mathfrak B(\varphi,d_t)=
 \int_{b_0}^{t}\lambda_t(v)\int
   \bigl[(2|\nabla F|^2+4UQ)\,\partial_z\Psi_{v,t}
                   + Q(\partial_z b)\cdot\nabla\Psi_{v,t}\bigr]\,d\mu\,dv .
\tag{9}
\]
此式同时含原三项的实际符号和原 \(\lambda_t(v)\)；正负部分未预先分别取模。右端作为 \(\mathscr H\) 的线性泛函，其范数在 \(\|d_t\|_{\mathscr H}\) 与 \((2/\sqrt3)\|d_t\|_{\mathscr H}\) 之间，分别由测试 \(\varphi=d_t/\|d_t\|\) 与 (4) 得到。因而下一项所需的临界估计也可用这一真实伴随上的有符号作用检验。

**实质进展。** 原完整四端有了由同窗预算保真的能量符号检验；共同传来的出生场若与接收场足够对齐，会产生非正净功。继续出现正净功时，可把固定阈值从主缺口中扣掉，得到 (7)–(8) 的真实旋流演化债务。下一项是在深开的同档／相邻档，保留 (6) 三项的联合符号，对实际传播后累计的 \(a_t\|d_t\|^2\) 作临界检验。当前没有证明它足够小，原 \(P_c/256+C\)、续解连接及同族 Hall 仍开放。

有限复算覆盖 6,561 组轴正则多项式的真实旋流方程交换项，以及 342,732 组实二维能量与反对称配对（其中 115,980 组越过符号门槛），同组检验完成平方系数。连续积分、窗口重组与 \(\mathscr H\) 范数结论仍为解析推导。
