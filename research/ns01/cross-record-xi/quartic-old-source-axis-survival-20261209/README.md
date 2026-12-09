# 四次旋流的近轴旧源与实际扩散费用

2026-12-09（Asia/Shanghai），NS-01。解析基准 main 631508c33e697a1f8bdf56bed637ebd33564be7d，整合基准 20f22dfc281fcfb54d63eadbf7c7a83f293bc480。沿用 [#382 的四次旋流延拓约化](../xi-joint-shear-and-quartic-origin-cut-20261209/README.md) 的强解、固定正规截点 \(a\)、有限终点 \(T_*\)、环量上界和原接收。这里继续计算 #382 留下的 \(r<R_{n(t)}\) 实际产生区域。证明真正同父传播中的一部分近轴旧源只造成有界累计误差，再把余项接回原四次有符号判据。

记 \(f=u^\theta\)、\(F=f/r\)、\(b=(u^r,u^z)\)、\(U=b^r/r\)、\(d\mu=r\,dr\,dz\)、\(L=\sqrt{T_*-a}\)。黏性为一，\(L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)，\(S_b(t,s)\) 为 \(\partial_t+b\cdot\nabla-L_5\) 的实际齐次传播，\(H=-\partial_z(-L_5)^{-1}\) 还原 \(U\) 的相应分量。四次接收为 \(\rho_4=f^4/V_4\)、\(V_4=\int f^4d\mu\)、\(\pi_4=\rho_4d\mu\)。采用 #382 的有界误差半径 \(R_n=L^{1/4}(L2^{-n})^{3/4}(1+n)^\gamma\)，\(1/4<\gamma<3/4\)。\(n(t)\) 由 \(t_n=T_*-L^24^{-n}\le t<t_{n+1}\) 确定。用 \(T<T_*\) 表示当前报告前缀。并发的接收阈值演化审查给出了连续归一化下应保留的原四次耗散项。本稿直接读取同一时刻的 \(\pi_4\)，在源端改变切分。[并发接收阈值审查](../xi-receiver-threshold-evolution-20261209/README.md#6-自审文献和交接)

## 1. 实际漂移下的出生质量

在 \(d\mu\) 下，\(S_b(t,s)^*\) 的反向生成元为
\[
 L_{-1}+b\cdot\nabla,\qquad L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz},
\]
有零轴端。定义实际外伸上界 \(M(q)=\|(U(q))_+\|_\infty\)，以及
\[
 \alpha_{s,m}=\int_s^m \exp\!\left(-2\int_s^\sigma M(q)\,dq\right)d\sigma
 \qquad(a\le s<m<T_*) .
\tag{1}
\]
比较常数外伸情形与 [v0.57 §2](../xi-v057-comparable-radial-shell-survival-20261202.md)。对于现在整个 \(s\to m\) 段上的实际 \(M\)，
\[
 0\le S_b(m,s)^*1(r,z)
 \le h(s,r):=1-\exp\big(-r^2/(4\alpha_{s,m})\big).
\tag{2}
\]
证明固定 \(m\)。视 \(h=h(\alpha,r)\)，有 \(\partial_s\alpha=-1+2M(s)\alpha\)、\(L_{-1}h=h_\alpha\) 和 \(rh_r=-2\alpha h_\alpha\)。因此
\[
 (\partial_s+L_{-1}+b\cdot\nabla)h
 =2\alpha(M-U)h_\alpha\le0.
\]
\(h\) 在轴端为零，\(s\uparrow m\) 时在 \(r>0\) 上趋于一。反向比较可先对终端一取紧支撑、离轴的非负逼近。其实际伴随除以 \(r^2\) 后满足 \(L_5+b\cdot\nabla+2U\) 的反向式，在每个正规前缀上有界，故在 \(r=\varepsilon\) 的比较误差为 \(O(\varepsilon^2)\)。让截轴与远端截断消失，再用单调收敛得到 (2)。

固定 \(s<t\)，令 \(m=(s+t)/2\)。正性与 (2) 给
\(\|S_b(m,s)g\|_{1,\mu}\le\int |g|h(s,r)d\mu\)。
剩余半段用物理 Nash 界
\[
 \|S_b(t,m)v\|_{\infty}\le C(t-m)^{-3/2}\|v\|_{1,\mu},
 \qquad \|S_b(t,m)v\|_{1,\mu}\le\|v\|_{1,\mu}.
\]
物理 \(L^2\) 能量的轴端有利，\(L_{-1}\) 伴随在零轴端上也有普通梯度耗散。正向的物理 \(L^1\) 收缩来自非负解的轴端流失，反向的 \(L^1\) 收缩来自正向最大值原理的对偶。分别用三维物理 Nash \(L^1\to L^2\)，再由对偶和半时组合得上式。漂移在两种 \(L^2(d\mu)\) 能量内均由物理无散消失。[原物理 Nash 与轴端约定](../signed-adjoint-axial-variance-and-receiving-tail-20261203.md)

由 [#382 §3](../xi-joint-shear-and-quartic-origin-cut-20261209/README.md#3-外侧源的全前缀估计) 的五维角核比较，\(|Hv|\) 被三维 \(|x-y|^{-2}*|v|\) 控制。以距离 \(d\) 分近远得到 \(C(d\|v\|_\infty+d^{-2}\|v\|_{1,\mu})\)，优化得 \(\|Hv\|_\infty\le C\|v\|_{1,\mu}^{1/3}\|v\|_\infty^{2/3}\)。合计以上两段，
\[
 \boxed{\quad
 \|H S_b(t,s)g\|_\infty
 \le \frac{C}{t-s}\int|g(r,z)|
            \big(1-e^{-r^2/(4\alpha_{s,(s+t)/2})}\big)d\mu .
 \quad}
\tag{3}
\]
实际标签走完全段 \(b\)。式 (1) 只用前半段实际外伸上界，式 (3) 对后半段保持物理空间的漂移一致性。

## 2. 用实际角向与轴向耗散结清的一类旧源

给出生时刻 \(s\) 定义真实费用密度和尾量。
\[
 e(s)=\int r|\partial_z F^2(s)|\,d\mu,\quad D(s)=\int_s^{T_*}e(q)dq .
\]
\(r|\partial_z F^2|=2|F f_z|\le F^2+|f_z|^2\)，故 \(D(a)\) 由原物理耗散支付。该物理费用见 [Shahmurov 命题 6.6](https://arxiv.org/html/2610.24142v1)。下式使用物理简化测度，周向常数一致省略。

定义
\[
 \omega_{s,t}(r)=\frac{1-e^{-r^2/(4\alpha_{s,(s+t)/2})}}{r},
 \qquad \omega_{s,t}(0)=0 .
\]
给定非负权 \(K(s)\) 且 \(\int_a^{T_*}K(s)e(s)ds<\infty\)。设 \(\lambda=(t-s)/(T_*-s)\)，取
\(\vartheta(\lambda)=\min(1,\sqrt{2\lambda})\) 及 \(\Theta(s,t)=K(s)\vartheta(\lambda)\)。
式 (4) 规定从 #382 内侧源中删去的部分。
\[
 r<R_{n(t)},\qquad L\omega_{s,t}(r)\le\Theta(s,t).
\tag{4}
\]
当 \(\lambda\ge 1/2\)，源龄至少达到接收时剩余寿命，这时使用全额 \(K(s)\)。近期源的接收权按相对源龄衰减。若只处理旧源，可改用 \(\vartheta=\mathbf1_{\{\lambda\ge1/2\}}\)。删去标记 \(B(s,t,r)\) 与 \(z\) 无关。因此强迫项是 \(B\,\partial_z F^2=\partial_z(BF^2)\)。对每个实际接收 \(t\) 用 \(S_b(t,s)\) 从 \(a\) 积分。由 (3) 及原 \(\pi_4\) 为概率，删去贡献的绝对接收时间积分满足 (5)。
\[
\begin{aligned}
 &\int_a^T\left|
 \left\langle\int_a^t H S_b(t,s)
       [B(s,t,\cdot)\partial_z F^2(s)]\,ds,\ \pi_4(t)\right\rangle
       \right|\,dt\\
 &\ \le \frac{C}{L}\int_a^{T_*}K(s)e(s)
       \left[\int_s^{T_*}\vartheta\!\left(\frac{t-s}{T_*-s}\right)\frac{dt}{t-s}\right]ds
   =\frac{C(2+\log 2)}{L}\int_a^{T_*}K(s)e(s)ds .
\end{aligned}
\tag{5}
\]
尖锐径向选择可直接在真实 \(\partial_z F^2\) 上使用。各正规前缀的实际强迫在物理 \(L^1\cap L^\infty\) 中有界，传播与源积分可用光滑逼近和支配收敛。交换积分时应用的是非负上界。换元后接收行系数为 \(\int_0^1\vartheta(\lambda)d\lambda/\lambda\)。其中旧源段贡献 \(\log2\)，近期段贡献 \(2\)，费用统一按一份出生 \(e(s)ds\) 累计。

固定 \(K\) 立即给全前缀常数，晚出生费用随 \(D(s)\) 趋零。也可在固定父史上取 \(K(s)=\sqrt{D(a)/D(s)}\)（\(D(s)=0\) 时该尾段源几乎处处为零）。由 \(D'=-e\) 得 \(\int K(s)e(s)ds=2D(a)\)，包括所有接收前缀。只计出生时刻 \(s\ge b_1\) 时，右端的加权费用是 \(2\sqrt{D(a)D(b_1)}\)。该选择用到父史的实际耗散尾量，属于事后判据约化。固定 \(K\) 的版本独立于尾量选择。

记剩余源标记
\(\mathcal M(s,t,r)=\mathbf1_{\{r<R_{n(t)}\}}-B(s,t,r)\)，计算 \(N_{\rm rem}\) 时保留原 \(D_4/V_4\) 全部一次。由 (5) 和 #382，
\(\sup_{T<T_*}|N_a(T)-N_{\rm rem}(T)|<\infty\)，故原定理 1.1 的指数 Cesàro 延拓条件与 \(N_{\rm rem}\) 版精确等价。[原延拓定理](https://arxiv.org/html/2610.24142v1)

## 3. 尚能供给净功的半径与源龄

由 \(\omega_{s,t}(r)\le\min(r/(4\alpha_{s,(s+t)/2}),1/r)\)，所有留存来源须满足
\[
 \boxed{\qquad
 \frac{4\alpha_{s,(s+t)/2}\Theta(s,t)}{L}<r<
       \min\{R_{n(t)},\,L/\Theta(s,t)\}
 \qquad(\Theta(s,t)>0).
 }
\tag{6}
\]
旧源中 \(\Theta(s,t)=K(s)\)。若 \(\alpha_{s,(s+t)/2}\ge L^2/(4K(s)^2)\)，该出生接收对的全部近轴旧源都已结清。取耗散尾量版本时 \(K(s)\) 随 \(s\uparrow T_*\) 发散，实际费用仍有限。

对任意固定 \(b_1<T_*\)，当 \(s\le b_1\) 且 \(t\) 足够晚，\(m\le(b_1+T_*)/2<T_*\)，\(\alpha_{s,m}\) 有固定正下界。于是 \(R_{n(t)}\to0\) 使 (4) 覆盖这种固定早期内侧源（取固定 \(K>0\) 或上述尾量权）。真正留下的是随末端移动的出生时刻。旧源通过 (6) 需要 \(\alpha_{s,m}<Lr/(4K(s))\)。当以下右端为正时，这还给出实际外伸上界的时间积分条件，
\[
 \int_s^{(s+t)/2}M(q)dq>
    \tfrac12\log\frac{2K(s)(t-s)}{Lr}.
\]
它使用全空间外伸上界，结论范围止于该上界在时间上的累计。

## 4. 保持原轴向耗散的有符号配平方

按 [Shahmurov 命题 6.5–6.7](https://arxiv.org/html/2610.24142v1) 的归一化，用 \(d\mu_5=r^3dr\,dz\) 的伴随。将角常数同时从分子和分母移掉后，定义
\[
 p_t(s)=S_b(t,s)^{*,5}H^{*,5}[\rho_4(t)/r^2],\quad
 \Pi_T(s)=\int_s^T\mathcal M(s,t,r)p_t(s)\,dt,\quad
 w=f f_z,\quad k=3/V_4 .
\]
在固定正规前缀上，\(H^{*,5}\) 的同一物理角核比较给 \(L^{6/5}(d\mu)\to L^2(d\mu)\) 的势估计。终端 \(\rho_4/r^2=F^2f^2/V_4\) 在此 \(L^{6/5}\) 中一致有界。反向 \(p_t\) 的势项为 \(2U\)，可由该前缀上的 \(\|U\|_\infty\) 控制物理 \(L^2\) 能量。于是有界标记下的 \(\Pi_T(s)\) 在正规前缀上可作平方和时间积分。

由于 \(d\mu_5/r^2=d\mu\)，保留源的压缩读数精确是 \(-2\int_a^T\langle w(s),\Pi_T(s)\rangle_\mu ds\)。原轴向四次耗散正好是 \(k\|w\|_{2,\mu}^2\)。设 \(D_{4,\perp}=\tfrac34\int|\partial_r(f^2)|^2d\mu+\int f^4/r^2d\mu\)。因此
\[
 \boxed{
 N_{\rm rem}(T)
 =\int_a^T\left[\|\Pi_T/\sqrt{k}\|_{2,\mu}^2
           -\|\sqrt{k}w+\Pi_T/\sqrt{k}\|_{2,\mu}^2\right]ds
    -\int_a^T D_{4,\perp}/V_4\,ds .
 }
\tag{7}
\]
近期与旧源的伴随先在 \(\Pi_T\) 内合计。平方里同时保留它们的实际相位及共享的原轴向耗散。若续解失败，原指数平均判据与有界误差给某序列 \(T_i\uparrow T_*\) 上的 \(N_{\rm rem}(T_i)\ge\tau(T_i)/8-C\)，其中 \(\tau(T)=\log((T_*-a)/(T_*-T))\)。因此只估第一项平方而丢掉失配无法判定这笔净功。

## 5. 实质进展与下一项

式 (5) 从 #382 的近轴剩余历史中统一支付一类旧源，以及满足相对源龄权的近期源。式 (6) 给仍可承担临界净功的来源附加了实际源龄与有效扩散限制，式 (7) 保留了延拓判据的真实符号和一份原耗散。本轮未取得剩余净功的 \(1/8\) 严格斜率缺口。下一项在 (7) 里检验 \(t-s<T_*-t\) 的实际近期源能否被同一轴向四次耗散吸收，并保留旧源与近期源的交叉项。Ξ 的 \(P_c/256+C\)、原延拓桥和同族 Hall 仍开放。

证据为内部连续解析推导、既有物理估计及外部预印本的延拓定理。有限复算覆盖 11,232 组扩散比较符号、43,200 组半径门、39,710 组耗散尾权和 21,609 组有符号配平方。连续部分待独立复核，未新增 Lean 验收，在线 BRK 返回 429，可信证书状态未刷新。
