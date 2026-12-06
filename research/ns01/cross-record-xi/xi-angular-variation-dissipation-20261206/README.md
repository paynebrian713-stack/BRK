# 真实旋流轴向导数的耗散和原余功支付

2026-12-06（Asia/Shanghai），NS-01。推导基准 main 0d919285c4f5d911ad52342584cd66a29347c68c。直接接 [#289 整门符号与轴向变差](../xi-whole-gate-axial-sign-20261206/README.md)、[#287 接收前缀](../xi-receiver-prefix-and-curvature-20261206/README.md) 和 [#204 真实漂移与原预算](../true-terminal-drift-and-circulation-defect-20261204.md)。从实际旋流方程得到新的径向加权耗散，再对原接收轴向导数作精确线性切分。所得支付使用同一父解、原出生门和所有正规终端，不要求 #289 的整个临界接收变差先可积。

## 1. 对实际高阈值轴向导数的抛物不等式

固定原三维无外力、黏性一、严格轴对称的光滑有限能量父解及 \(a\le v\le T<T_*\)。物理测度 \(d\mu=r\,dr\,dz\)。记
\[
 f=u^\theta,\quad W=\partial_z f,\quad F=f/r,\quad
 U=b^r/r,\quad \Gamma=rf,\quad \mathbf Y=r^{-1}\nabla\Gamma,\quad
 D_c=\int(r^2|\nabla F|^2+F^2/2)\,dr\,dz .
\]
保持原 \(P(t)=P_c(a,t)=\int_a^t D_c(v)dv\)、\(k>0\)、\(H_t=(F(t)^2-k^2)_+\) 和固定尺度 \(m_a=m(a)>0\)。设
\[
 L_\theta=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}-r^{-2},\qquad
 \mathcal L_\theta=\partial_t+b\cdot\nabla-L_\theta+U.
\]
真实旋流分量满足 \(\mathcal L_\theta f=0\)。沿轴微分得到
\[
 \mathcal L_\theta W
 =-(\partial_z b)\cdot\nabla f-(\partial_z U)f
 =-(\partial_z b)\cdot\mathbf Y .
\tag{1}
\]
最后一个等号使用 \(f\partial_z U=F\partial_z b^r\) 和
\(\mathbf Y=\nabla f+F e_r\)。因此源是两个实际物理梯度的乘积。这里用旋转对称 NS 的旋流分量，参见 [Lei 与 Zhang 的轴对称方程](https://arxiv.org/abs/1505.02628v2) 和 [#204 (7) 的实际梯度](../true-terminal-drift-and-circulation-defect-20261204.md#L109-L115)。

为匹配原接收阈值，定义
\[
 X=|W|+m_a|f|,\qquad V=(X-m_a k r)_+ .
\]
在 \(|F|>k\) 上 \(V\ge |W|\)。因为 \(L_\theta r=0\) 且 \(Ur=b^r\)，阈值函数的实际演化项是 \(\mathcal L_\theta(m_a k r)=2m_a k b^r\)。Kato 型不等式与正部链式法则在离轴给
\[
 \begin{split}
 \mathcal L_\theta V
 &\le \mathbf1_{\{X>m_a k r\}}\bigl(|\partial_z b\cdot\mathbf Y|
               +2m_a k(b^r)_-\bigr)\\
 &\le |\partial_z b\cdot\mathbf Y|+2U_- X .
 \end{split}
\tag{2}
\]
第二个不等式使用实际活跃集合上的 \(m_a k r<X\)。在 \(f,W\) 的零点与最终正部阈值处，凸链式法则的二阶扩散项均具有耗散号。零阶项随绝对值和正部一起传递，因为这两个函数满足 \(\beta'(x)x=\beta(x)\) 几乎处处。

## 2. 可由原物理耗散支付的径向权

定义
\[
 M(v)=\int r^{-1/2}V(v)\,d\mu,\qquad
 Z(v)=\int_{\{|F(v)|>k\}} r^{-5/2}|W(v)|\,d\mu,\qquad
 N_Q(v)=\int r^2F(v)^2\,dr\,dz .
\]
在物理测度下 \(L_\theta r^{-1/2}=-(3/4)r^{-5/2}\)。输运权导数是 \(b\cdot\nabla r^{-1/2}=-\tfrac12 U r^{-1/2}\)。连同 \(\mathcal L_\theta\) 的零阶 \(U\)，在左端有 \(\tfrac32\int U r^{-1/2}V\,d\mu\)。由 (2) 及 \(0\le V\le X\)，
\[
 \frac{d}{dv}M(v)+\frac34 Z(v)
 \le 2\|\partial_z b\|_{2,\mu}\sqrt{D_c(v)}
   +\frac72 \|U_-\|_{2,\mu}
               \bigl(\sqrt{D_c(v)}+m_a\sqrt{N_Q(v)}\bigr).
\tag{3}
\]
这里
\[
 \begin{split}
 \|r^{-1/2}\mathbf Y\|_{2,\mu}^{2}
 &=\int(r^2|\nabla F|^2+2F^2)\,dr\,dz\le4D_c,\\
 \|r^{-1/2}W\|_{2,\mu}^{2}&=\int r^2|F_z|^2\,dr\,dz\le D_c,\qquad
 \|r^{-1/2}f\|_{2,\mu}^{2}=N_Q.
 \end{split}
\]
第一式中的径向交叉项 \(\int 4rFF_r\,dr\,dz=-2\int F^2\,dr\,dz\) 已计入。

对正规时刻，\(V\le X^2/(m_a k r)\) 保证 \(M\) 有限。具体地 \(r^{-3/2}\le 1+r^{-2}\)，而 \(f,W,f/r,W/r\) 的物理 \(L^2\) 来源于该正规前缀上 \(u,\partial_z u\) 的角向 Sobolev 范数。再用
\(\lvert V(t)-V(v)\rvert\le \lvert X(t)-X(v)\rvert(X(t)+X(v))/(m_a k r)\)，由同一加权 \(L^2\) 连续性得到 \(M\) 的连续时间迹。可先在有界离轴区域作 (3)，以固定轴向截断消去轴端后再推远端。轴正则 \(f,W=O(r)\) 使近轴截断误差为 \(O(\varepsilon^{1/2})\)（权及其二阶导数乘厚度 \(\varepsilon\) 和物理半径因子）。远端用 \(\chi((r^2+z^2)/R^2)\)，其径向导数多一因子 \(r\)，故乘 \(r^{-1/2}\) 后的交叉误差由正规前缀的加权 \(L^1\) 控制。凸链式法则可先光滑逼近后取极限。于是 (3) 可在任一固定正规内部区间积分，所有终端一致结论再从该式推导。

令
\[
 d_b(v)=\int_v^{T_*}(\|\partial_z b\|_{2,\mu}^{2}+\|U_-\|_{2,\mu}^{2})\,dt .
\]
它受真实物理能量控制，且 \(d_b(v)\to0\)。\(\int_a^{T_*}N_Q<\infty\) 同样由
\(N_Q=\int fF\,d\mu\)、\(\sup_t\|f\|_2<\infty\) 与真实角向耗散的 \(\int\|F\|_2^2<\infty\) 得到。由 Cauchy–Schwarz，(3) 给每个固定正规 \(v\) 与所有 \(T\ge v\)
\[
 \int_v^T Z(t)dt
 \le C(v)+C\sqrt{d_b(v)}\sqrt{P(T)} .
\tag{4}
\]
因此在 \(P(T)\to\infty\) 的原首次奇异假设下，先取 \(T\uparrow T_*\)，再取 \(v\uparrow T_*\)，得到
\[
 \int_a^T Z(t)dt=o(\sqrt{P(T)}),\qquad
 \int_a^T \sqrt{1+P(t)}\,Z(t)dt=o(P(T)).
\tag{5}
\]
后式用 \(P(t)\le P(T)\)。若 \(P(T)\) 一致有界，两项都有统一有限界。两种情形都允许把后式的有限前缀估计写成任意 \(\epsilon P(T)+C_\epsilon\)。这是从实际方程得到的整段估计，权只施加在原高阈轴向导数上。

## 3. 在 #289 的原正核上一次支付

保持 [#289 (1)、(3)、(6)–(7)](../xi-whole-gate-axial-sign-20261206/README.md) 的同一原余项
\[
 \mathcal C^{\rm act}[\eta](a,T)
 =-\int_{a\le s<t\le T}\eta_t(s)
 \langle G_0(s),T_{s,t}\mathscr P G_k(t)\rangle_\mu\,ds\,dt ,
\quad
 G_0(s)=\partial_z F(s)^2,\quad G_k(t)=\partial_z H_t .
\]
\(T_{s,t}\) 是全段实际漂移的标量对偶，\(\mathscr P\) 是原正偶 Newton 核，\(\eta_t(s)\) 是 #204 原剩余门。用原 \(s\in\mathcal I_j\) 的出生量 \(D_j^*(s)=\min(D_c(s),M_j\int r|G_0(s)|d\mu)\)。对任何接收 \(0\le c(s,t,y)\le1\)，把终端读数 **在求出 \(G_k\) 后** 换为 \(cG_k\) 时，单对的绝对值由
\[
 C D_j^*(s)\frac{\int r_y |G_k(t,y)|c(s,t,y)\,d\mu(y)}{\sqrt{t-s}}
\tag{6}
\]
控制。这是 #289 正核范数与实际短出生窗轴存活率的结合。\(c\) 可以沿接收空间和时间对变化，作用在已经求出的终端导数上。它无需满足关于 \(z\) 的平滑或对称条件。

定义同一个真实接收时刻的原出生权合计及量纲无关的量
\[
 S(t)=\int_a^t\eta_t(s)D_{j(s)}^*(s)\,ds\le P(t),\qquad
 X_*(s,t,y)=\frac{|\Gamma(t,y)|\sqrt{r_y}}{\sqrt{m_a(t-s)}} .
\]
对任何预先固定的 \(L>0\)，在原时间对上按下列条件拆分实际终端导数：
\[
 c_L(s,t,y)=\mathbf1_{\{(1+S(t))X_*(s,t,y)\le L\sqrt{1+P(t)}\}}.
\tag{7}
\]
记两份实际原功为 \(\mathcal C_{\le L},\mathcal C_{>L}\)。正好有
\(\mathcal C^{\rm act}[\eta]=\mathcal C_{\le L}+\mathcal C_{>L}\)，因为拆分的是同一个实际 \(G_k\) 的两个互补线性读数。等式不产生阈值、接收掩码或 \(b_z\) 的新交换项。

在原阈值上 \(r|G_k|=2|FW|\)，所以
\[
 \frac{r|G_k|}{\sqrt{t-s}}
 =2\sqrt{m_a}\,X_*(s,t,y)\, r^{-5/2}|W(t,y)|\mathbf1_{\{|F(t,y)|>k\}}.
\]
将 (7) 代入 (6)，所有真实出生只乘一次 \(S(t)/(1+S(t))\le1\)。于是
\[
 \boxed{\displaystyle
 |\mathcal C_{\le L}(a,T)|\le C L\sqrt{m_a}\int_a^T\sqrt{1+P(t)}\,Z(t)dt
 \le\epsilon P_c(a,T)+C_{\epsilon,L}.
 }\tag{8}
\]
对固定 \(L\)，\(\epsilon>0\) 可任取。\(C_{\epsilon,L}\) 只随原父史、固定参数与 \(\epsilon,L\) 变化，对全部正规前缀统一。公式也适用于仅看 #204 原集合 \(B\)，而 \(S(t)\) 仍取该时刻的同一个原出生门。可以将 \(L\) 选为一个随真实历史趋末端缓慢发散的非减函数：在 \(P\to\infty\) 时，令
\(\mathcal J(T)=\sqrt{m_a}\int_a^T\sqrt{1+P}Z\)，选 \(t_n\uparrow T_*\) 使 \(T\ge t_n\) 时 \(\mathcal J(T)/(1+P(T))\le2^{-2n}\)，取 \(L(t)=n\) 于这些档间区间，早期取 1。则累计 \(\int_a^T L(t)d\mathcal J(t)\le L(T)\mathcal J(T)=o(P(T))\)，仍可作 (8)。这个离线版本的选择只用于估计，沿用原 \(B_n\) 的事后历史范围。

## 4. 还欠的原有符号项

若在 #204 的失败序列上 \(\mathcal C^{\rm act}[\eta]-P_c/192\to+\infty\)，每个固定 \(L\) 下都必须有
\[
 \liminf_{T_i\uparrow T_*}
 \frac{\mathcal C_{>L}^{\,B}(a,T_i)}{P_c(a,T_i)}\ge\frac1{192}.
\tag{9}
\]
证明是 (8) 给 \(o(P_c)\)，而 \(B\) 外的原正功已由 #204 (4) 的统一常数处理。故同一个真实反号净贡献必须留在违反 (7) 的接收位置与对应出生时刻。若为 (8) 固定预留 \(P_c/768\)，原补集足够界为 \(P_c/256+C\)。两份之和仍是原 \(P_c/192+C\)，其余 #204 已付项没有重复领取。

还可与 [v0.55 的径向外区估计](../xi-v055-radial-exterior-swirl-budget-20261201.md#L19-L61) 在同一个原消费者上合用。先拆掉整个接收外区 \(r_y\ge h_\delta(t)\)，取
\(h_\delta(t)=K_\delta\sqrt{D_\theta(a,T_*)D_\theta(t,T_*)}\)，其中 \(D_\theta(v,w)=\int_v^w\|\nabla(f e_\theta)\|_{2,\mu}^2dt\)。零旋流尾处相应接收为零。径向截止与 \(\partial_z\) 交换，故外区用 v0.55 (55.2) 的终端 Hardy 界，源用原 \(\|G_0(s)\|_1\le\sqrt2D_c(s)\)。原外区绝对功至多
\[
 CP(T)\int_a^{T_*}\frac{2\|\nabla(f e_\theta)\|_{2,\mu}^2}{h_\delta(t)}dt
 \le \delta P(T)
\]
（取一次充分大 \(K_\delta\)）。然后只对 \(r<h_\delta(t)\) 内的实际 \(G_k\) 应用 (8)。这个先后次序保证外区仍是径向截断后的 \(H_t\) 终端，内区才按 (7) 分轴向导数。若各预留 \(P_c/1536\)，两份合计为 \(P_c/768\)，原剩余 \(r<h_\delta(t)\)、违反 (7) 的同父有符号项仍用 \(P_c/256+C\) 验收。两种切分可用任意小固定份额，失败序列上这个更小的补集仍有 (9) 相应的正下界，扣除所选外区份额。

(8) 直接由实际方程支付一部分原积分。它保留实际出生权 \(S(t)\)、环量、接收半径与真实滞后。原总预算仍缺 (9) 对应的真实补集。尺度检查给出明确边界：仅假设 \(d=t-s\) 在 \(M_j^{-2}\) 的固定倍数、\(r_y\) 在 \(M_n^{-1}\) 的固定倍数及 \(|\Gamma|\) 不小，\(X_*\) 量级为 \(M_j/\sqrt{m_a M_n}\)。固定档差时这个量可随峰值增长，因此不能由尺度关系直接覆盖该补集。首次奇异同族 Hall 与整个原余额仍开放。

[有理复算](check.py) 检查角向权的耗散号、阈值源界、径向梯度的积分恒等式、互补有符号读数、原预算分数及尾小性乘法。连续部分为手工解析，待独立数学复核。BRK 的现行瞬时根契约五项义务仍开放。接续优先在 (9) 的同一个实际补集上检验环量、半径和真实传播能否继续保持足够大的反号净贡献。
