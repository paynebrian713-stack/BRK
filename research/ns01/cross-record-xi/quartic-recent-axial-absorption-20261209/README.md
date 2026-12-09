# 四次旋流近期源的轴向耗散吸收与旧源交叉项

2026-12-09（Asia/Shanghai），NS-01。推导基准 main 80da5406ff580166ef76316f6f0b958bccfcefb0，整合基准 ea0d9f49a2f6f207d15d58a99588730cc62cf07d。沿用 [#385 的实际近轴剩余源](../quartic-old-source-axis-survival-20261209/README.md) 的同一严格轴对称、无外力、黏性一的强父解，固定截点 \(a\)、有限终点 \(T_*\)、实际四次旋流接收和剩余源标记 \(\mathcal M(s,t,r)\)。以下估计在所有 \(a<T<T_*\) 的实际前缀上成立。近期指 \(0<t-s<T_*-t\)。现有归一化延拓判据及原有符号配平方见 [Shahmurov，定理 1.1 与命题 6.5–6.7](https://arxiv.org/html/2610.24142v1)。

## 1. 原轴向耗散提供的接收资料

沿用 \(f=u^\theta\)、\(F=f/r\)、\(U=u^r/r\)、\(b=(u^r,u^z)\)、\(d\mu=r\,dr\,dz\)、\(d\mu_5=r^3dr\,dz\)。设
\[
 V(t)=\int f^4\,d\mu,\qquad \rho(t)=f^4/V(t),\qquad
 Z(t)=\frac{3}{V(t)}\int|f f_z|^2d\mu,\qquad
 J(t)=\int r^{-2}\rho(t)\,d\mu .
\]
\(Z\) 是原轴向四次耗散的瞬时比例，\(J\) 属于其原径向与角向部分。原非零旋流分支上 \(Z,J>0\)。例如 \(Z=0\) 会使 \(f^2\) 沿 \(z\) 常值，有限能量则要求该切片旋流为零。

设 \(P_t=H^{*,5}[\rho(t)/r^2]\)，其中 \(H=-\partial_z(-L_5)^{-1}\)，\(p_t(s)=S_b(t,s)^{*,5}P_t\)。本轮用两个不同的物理范数。\(P_t\) 是五维势，以下 \(L^1\) 与 \(L^2\) 范数均用物理 \(d\mu\)。

## 2. 终端势的轴向估计和反向扩散

写 \(\beta>0\)，\(h_\beta(r)=1-\exp[-r^2/(4\beta)]\)。对固定接收 \(t\)，有
\[
 \|h_\beta P_t\|_{1,\mu}
 \le C\sqrt{Z(t)}\,\chi_\beta(t),\qquad
 \chi_\beta(t)=
   \min\left\{\sqrt{\frac{J(t)}{Z(t)}},
   \ 1+\log_+\frac{\min(J(t),\,\beta^{-1})}{Z(t)}\right\}.
\tag{1}
\]
不加 \(h_\beta\) 时也有同一式，将 \(\beta^{-1}\) 理解为无穷大。

证明以 \(X=(X',z)\in\mathbb R^4\times\mathbb R\) 写五维 Newton 核 \(N_5\)，其量级为 \(|X-Y|^{-3}\)。物理 \(d\mu\) 是五维径向测度乘 \(|X'|^{-2}\)。对固定 \(Y\) 和距离壳大小 \(d\)，有
\(\int_{|X-Y|<d}|X'|^{-2}dX\le Cd^3\)。当 \(d<r_Y/2\) 还可取 \(Cd^5/r_Y^2\)，\(r_Y=|Y'|\)。这两界和一阶势核直接给
\(\int|X-Y|^{-4}|X'|^{-2}dX\le C/r_Y\)。用 \(\rho(t)d\mu\) 为概率，得到 \(\|P_t\|_{1,\mu}\le C\int \rho/r\,d\mu\le C\sqrt J\)。

再在距离 \(R\) 切开 Newton 核。近端沿 \(z\) 把导数移给 \(\rho/r^2\)，远端保留核导数，包括截断导数。远端对固定 \(Y\) 的物理绝对积分至多 \(C/R\)。近端逐壳用 \(|X'|^{-2} h_\beta(|X'|)\le \min(|X'|^{-2},(4\beta)^{-1})\)，得到
\[
 \|h_\beta P_t\|_{1,\mu}\le C\left[
 R^{-1}+
 \int |\partial_z\rho|\left(1+\log_+
   \frac{R}{\max(r,\sqrt{\beta})}\right)d\mu\right].
\tag{2}
\]
具体地，距离壳在 \(\sqrt{\beta}\) 以下贡献至多 \(Cd^2/\beta\)，在 \(r_Y/2\) 以下亦可用 \(Cd^2/r_Y^2\)。其余有限壳按每壳常数计。令 \(h=\rho\,d\mu\) 为该时刻的概率测度。对任意非负权 \(W\)，
\[
 \int |\partial_z\rho| W d\mu
 \le (4/\sqrt3)\sqrt Z\,\|W\|_{L^2(h)}
\]
由 \(\partial_z\rho=4 f^2(f f_z)/V\) 和 Cauchy–Schwarz 得出。取 \(R=Z^{-1/2}\)。无扩散权时，\(\log_+(R/r)\) 的 \(L^2(h)\) 范数至多 \(\log_+(R\sqrt J)+1\)，因为 \(\|(r\sqrt J)^{-1}\|_{L^2(h)}=1\)。有扩散权时还可用 \(\log_+(R/\sqrt\beta)\)。与第一条 \(\sqrt J\) 界合并得 (1)。

固定 \(s<t\)，令 \(m=(s+t)/2\)、\(d=t-s\)，写
\[
 M_\pm(q)=\|(\pm U(q))_+\|_\infty,\qquad
 B_+(s,t)=\int_s^t M_+(q)dq,\qquad B_-(s,t)=\int_m^t M_-(q)dq,
 \qquad
 \beta_{s,t}=\int_m^t \exp\!\left(-2\int_q^t M_-(v)dv\right)dq .
\]
\(\beta_{s,t}\ge(d/2)e^{-2B_-}\)。在反向时间，\(p_t\) 的方程是 \(L_5+b\cdot\nabla+2U\)。最大值比较先把势项用 \(e^{2B_+}\) 支配。剩余传输的真实漂移是反向时间中的 \(-b\)，故前半段 \(t\to m\) 用 [#385 的物理轴端存活界](../quartic-old-source-axis-survival-20261209/README.md#1-实际漂移下的出生质量)，其向外上界为 \(M_-\)。后半段 \(m\to s\) 用同一物理 Nash \(L^1\to L^2\)。因此
\[
 \boxed{\quad
 \|p_t(s)\|_{2,\mu}
 \le C d^{-3/4}e^{2B_+(s,t)}\sqrt{Z(t)}\,\chi_{\beta_{s,t}}(t).
 \quad}
\tag{3}
\]
物理存活作用于终端势的绝对初值。\(M_\pm\) 均为同一实际父速度的上界。正规前缀上先用光滑截断的终端数据，物理 \(L^1\) 界和对偶给出原终端的极限。

无扩散权的对数可由真实可实现切片检验。取 \(f_\epsilon(r,z)=\phi(r/\epsilon)g(z)\)，\(\phi\ge0\) 光滑支撑在 \(1<r/\epsilon<2\)，\(g\) 光滑紧支撑，且归一化后的 \(g^4\) 在 \([-1,1]\) 上导数严格正。这是光滑无散纯旋流初值。此时 \(Z\) 为正常数，\(J\asymp\epsilon^{-2}\)，\(W_t=\rho/r^2\) 在五维横向是总质量固定的半径 \(\epsilon\) 环壳。将 \(\partial_z\) 移给它的固定轴向剖面。对 \(|z|\le1/2\)、\(4\epsilon<r<r_0\)，轴向近段 \(|z-z'|\le r\) 的 Newton 积分给 \(c r^{-2}\)，可能为负的轴向段距离至少 \(1/2\)，贡献绝对值至多固定常数。取固定小 \(r_0\) 即有 \(|P_t|\ge c' r^{-2}\)。故 \(\|P_t\|_{1,\mu}\gtrsim \log(1/\epsilon)\)。该锐例的范围是终端物理 \(L^1\) 势估计，式 (3) 的实际反向扩散会改变这一权重。

## 3. 在原轴向预算内吸收一部分近期源

设 \(h_s=T_*-s\)、\(\ell_s=\sqrt{h_s}\)。在近期三角形上 \(d<h_t\)，等价于 \(d<h_s/2\)。定义时间核和其实际系数
\[
 \kappa(s,t)=h_s^{-1/4}d^{-3/4}\mathbf1_{\{0<d<h_t\}},\qquad
 G(s,t)=\sqrt{\ell_s V(s)}\,e^{2B_+(s,t)}\chi_{\beta_{s,t}}(t),\qquad
 K(s,t)=\kappa(s,t)G(s,t).
\]
取实际近期源对的任意可测子集 \(\mathcal Q\)（只依赖 \(s,t\)），在前缀 \(T\) 的物理时空 Hilbert 空间记
\[
 X(s)=\sqrt{3/V(s)}\,f(s)f_z(s),\qquad
 Y_{\mathcal Q,T}(s)=\sqrt{V(s)/3}
      \int_s^T\mathbf1_{\mathcal Q}(s,t)\mathcal M(s,t,r)p_t(s)\,dt .
\]
\(\|X\|^2=\mathcal D_z(T)=\int_a^T Z(s)ds\)。式 (3) 控制 \(Y_{\mathcal Q,T}\) 的出生切片范数，其时间输入正是 \(\sqrt{Z(t)}\)。原空间门 \(\mathcal M\) 的乘法权介于零和一。时间 Schur 给
\[
 \|Y_{\mathcal Q,T}\|\le C\sqrt{R_{\mathcal Q,T}\,C_{\mathcal Q,T}}\,\|X\|,\quad
 R_{\mathcal Q,T}=\sup_s\int_s^T \mathbf1_{\mathcal Q}K(s,t)dt,\quad
 C_{\mathcal Q,T}=\sup_t\int_a^t \mathbf1_{\mathcal Q}K(s,t)ds .
\tag{4}
\]
这是全体近期源可以直接采用的检验，两项用实际行列积分计算。若乘积足够小，其原压缩 \(-2\langle X,Y_{\mathcal Q,T}\rangle\) 可被一份任意预设的原轴向耗散比例支付。

为得到一类无须假定整体小性的源，对任意 \(\varepsilon>0\) 保留为可支付的近期对满足
\[
 \int_s^t K(s,q)dq\le\varepsilon,\qquad
 \int_s^t K(q,t)dq\le\varepsilon.
\tag{5}
\]
固定出生行时第一项随 \(t\) 单调，固定接收列时第二项随 \(s\) 后移而下降。因而 (5) 的总行和总列各至多 \(\varepsilon\)，所有前缀同时成立。这个时间门读取固定候选终点及当次接收 \(t\) 以前的记录。若沿用 #385 的耗散尾量空间门，其适用范围仍为事后判据约化。每个正规时刻附近，它包含正宽度的近期对角区间。若相关系数 \(G\le B\)，\(d/h_t\le(\varepsilon/(4B))^4\) 即为一个充分范围。若 \(G\le\varepsilon/4\) 对全体近期对成立，(5) 可覆盖全部近期。由 (4)，(5) 中的压缩绝对值 \(\le 2C\varepsilon\,\mathcal D_z(T)\)。出生端与接收端读的都是原轴向耗散的同一总账，费用已经合计。

还可用较宽的检验，在轴向耗散之外允许预设的小对数斜率费用。定义
\[
 G_0(s,t)=\sqrt{\ell_s V(s)}\,e^{2B_+(s,t)}(1+B_-(s,t)),
 \qquad\tau(T)=\log\frac{T_*-a}{T_*-T}.
\]
取近期子集 \(\mathcal Q\subset\{G_0\le\eta\}\)。因 \(\beta_{s,t}\ge(d/2)e^{-2B_-}\)，式 (3) 中的轴向因子有
\[
 \sqrt{Z(t)}\,\chi_{\beta_{s,t}}(t)
 \le C(1+B_-)\bigl[
     (1+\log(h_t/d))\sqrt{Z(t)}+h_t^{-1/2}\bigr].
\]
这里 \(\sqrt{x}\log_+(1/x)\le 2/e\) 用于 \(x=h_t Z(t)\)。\(\kappa(1+\log(h_t/d))\) 的行列积分均至多 \(20\)（用 \(\int_0^1 x^{-3/4}(1+\log(1/x))dx=20\)）；\(h_t^{-1/2}\) 的前缀时间平方积分为 \(\tau(T)\)。于是
\[
 \boxed{\quad
 \|Y_{\mathcal Q,T}\|^2\le C\eta^2\bigl[\mathcal D_z(T)+\tau(T)\bigr].
 \quad}
\tag{6}
\]
对任意预设 \(\delta>0\)，取 \(\eta\) 足够小，(6) 给该部分压缩的上界 \(\delta\,\mathcal D_z(T)+C_\delta\eta^2\tau(T)\)。式 (4) 的纯轴向测试与式 (6) 的扩展测试是同一净额的两种上界。

## 4. 交叉项在同一配平方中保留

\(Y_o\) 表示 #385 留存的旧源，\(Y_h\) 是此次测试子集 \(\mathcal Q\) 之外的近期源。置 \(Y_0=Y_o+Y_h\)、\(Y_q=Y_{\mathcal Q,T}\)。令 \(\mathcal D_\perp(T)=\int_a^T D_{4,\perp}/V\)，沿用 #385 的完整径向与角向负项。实际剩余净额精确为
\[
 \begin{split}
 N_{\rm rem}(T)&=\mathcal B(T)+\|Y_q\|^2,\\
 \mathcal B(T)&=\|Y_0\|^2+2\langle Y_0,Y_q\rangle
       -\|X+Y_0+Y_q\|^2-\mathcal D_\perp(T).
 \end{split}
\tag{7}
\]
\(\|Y_0\|^2\) 包含 \(2\langle Y_o,Y_h\rangle\)，\(2\langle Y_0,Y_q\rangle\) 包含 \(2\langle Y_o,Y_q\rangle\)。两处都按实际合计符号读取。负相位平方保持原样。用 (4) 或 (6) 上界 \(\|Y_q\|^2\) 即可，上一节所列的压缩吸收式无需再次加入 (7)。

从 #385 已有的有界误差，取 (6) 时下式足以续解，
\[
 \limsup_{T\uparrow T_*}
 \frac{\mathcal B(T)+C\eta^2\mathcal D_z(T)}{\tau(T)}
 < \frac18-C\eta^2 .
\tag{8}
\]
反过来若续解失败，在某列 \(T_i\uparrow T_*\) 上，(8) 左侧分子至少为 \((1/8-C\eta^2)\tau(T_i)-O(1)\)。这是由原指数 Cesàro 判据推出的必要超额。任何固定早期出生截段 \(s\le b_1<T_*\) 的相关交叉项都可纳入常数，因为 #385 的剩余源对这些 \(s\) 在充分晚的接收 \(t\) 精确为零。

## 5. 实质进展与下一项

式 (5) 给一批实际近期源仅由原轴向四次耗散吸收，式 (6) 给可调小对数斜率费用的扩展。反向半程扩散限制了薄径向接收的对数损失。完成的是原预算内的近期源估计和保留全部旧源交叉项的全前缀判据。全体近期所需的行列小性及 (8) 的严格缺口仍待证明。原能量确给 \(\int_a^{T_*} V(t)\,dt\le\Gamma_*^2\int F^2\,d\mu dt<\infty\)，但这个积分允许临界量级 \(V(t)\propto(T_*-t)^{-1/2}\)，因此无法仅凭它推出归一化 \(\ell_t V(t)\) 小。终端切片例也给出单靠轴向耗散控制终端势时可能出现的对数成本。

下一项优先估计实际高系数近期源 \(Y_h\) 和旧源 \(Y_o\) 在共享出生时刻上的有符号交叉项及合计负相位，按 (8) 直接检查斜率。Ξ 原 \(P_c/256+C\)、原续解桥与同族 Hall 保持开放。

证据为内部连续解析推导和外部预印本的延拓定理，待独立复核。97,775 组精确复算覆盖近期窗换元、有符号交叉项与双向行列截断，另有 15,001 组浮点诊断核对对数标量界。在线读取了 `NS_INTERACTION_DEV_V01` 的 state、contract 与 frontier，三者同头 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，其范围为恢复的历史快照及瞬时场，本命题尚无形式验收。
