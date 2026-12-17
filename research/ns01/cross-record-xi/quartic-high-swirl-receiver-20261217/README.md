# 接收端高振幅旋流与原四次净功

2026-12-17，NS-01。基准 dd63f0f81b1769b2a1aa3be77c347988f50a3f6f。沿用 [#416 的出生区间、分组和原耗散](../quartic-chronological-reuse-20261216/README.md) 以及 [#414 的不交生产段和高幅源](../../paired-production-review-20261214/renewal.md)。同一条黏性一、全空间、无外力、光滑、有限能量的严格轴对称强解，初值属 \(H^m,\ m\ge3\)，原正规截点 \(a<T_*\)，在非零旋流分支取各个正规前缀 \(a<T<T_*\)。下文首次奇异仅用作必要条件的假设。

本轮把接收端缩到实际物理旋流较大的点。固定参数时，校正后的高振幅读数与原四次净功相差一致有界，适用原指数判据。阈值随对数时钟增加时，校准误差为 \(o(S)\)，适用 #416 的严格 \(1/8\) 斜率检验。两种估计都保留真实子午漂移，原四次耗散在最终公式中各扣一次。

## 1. 接收阈值由当时的旋流决定

写 \(f=u^\theta,\ w=f^2,\ U=u^r/r,\ d\mu=r\,dr\,dz,\ V=\int w^2d\mu=V_4\)。令 \(E=\int |u(a)|^2d\mu>0\)，去掉共同周向常数。物理动能等式给
\[
 \int w(t)d\mu\le E,\qquad
 e_\theta(t)=\int (|\nabla f|^2+w/r^2)d\mu,\qquad
 \int_a^{T_*}e_\theta(t)dt\le E/2 .
\]
记 \(S=S(T)=\log((T_*-a)/(T_*-T))\)，时间积分均用物理时间。取正的非降 \(C^1\) 函数 \(A(t)\)，规定 \(K,k,y,m,B\) 如下。
\[
 K=\int (w-AK)_+^2d\mu,\qquad
 k=AK,\quad y=(w-k)_+,\quad m=\int y\,d\mu,\quad B=1+2Am .
 \tag{1}
\]
右端随 \(K\) 非增，从 \(V>0\) 开始，故正根唯一。\(x_+^2\) 的一阶导数连续，隐函数方程对 \(K\) 的左减右导数为 \(B\ge1\)。在正规紧前缀可以按时间微分；\(0\le y\le w\)、\(w\in L^1\cap L^2\) 和强解的局部正则性给所需支配。实际接收密度及系数为
\[
 \rho_A=\frac{w y}{K B},\qquad \theta=\frac{KB}{V}.
\]
由 \(\int wy=K+km\)、\(V=K+2km+\int\min(w,k)^2d\mu\)，有
\[
 \int\rho_A d\mu=\frac{1+Am}{1+2Am}\in(1/2,1],\quad
 0<\theta\le1,\quad K\le V\le(1+2AE)K.
 \tag{2}
\]
最后一项也来自 \(w^2-y^2\le2kw\)。\(\rho_A\) 是一个新测试密度；它与原 \(f^4/V\) 的联系在下节证明。直接给原密度乘硬截断并不产生这些系数。

受测点满足 \(w>k\)。由 \(V=\int wy+\int w\min(w,k)\le\sqrt{VK}+kE\)，令 \(\alpha=AE,\ x=kE/V\)，得到 \(1\le\sqrt{x/\alpha}+x\)。于是
\[
 k\ \ge\ c(\alpha)\,V/E,\qquad
 c(\alpha)=\frac{\sqrt{1+4\alpha}-1}{\sqrt{1+4\alpha}+1}.
 \tag{3}
\]
例如取 \(\alpha=90\)，接收只在 \(w>0.9 V/E\)。\(V/E\) 使用原截点的全速度能量上界。如果另有 \(\sup |rf|\le\Gamma_*\)，还有接收半径 \(r<\Gamma_*/\sqrt{k}\)。前面的振幅结论无需这项环量假设。

## 2. 直接在真实旋流方程上计算价格

物理旋流满足
\[
 (\partial_t+b\cdot\nabla-\Delta_3)w
       =-2Uw-2w/r^2-2|\nabla f|^2,\qquad
 \Delta_3=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}.
\]
对 (1) 求导有 \(B K'=2\int y\,w_t d\mu-2Km A'\)。输运项由物理无散消失。扩散给 \(-\int_{\{w>k\}}|\nabla w|^2d\mu\) 的配对，\(|\nabla w|^2=4w|\nabla f|^2\)。可先作空间截断并对正部光滑化，\(k>0\) 和轴正则给零轴边界，\(y\) 的弱一阶导数为 \(\mathbf1_{\{w>k\}}\nabla w\)。这里微分的是平方超额的积分。[文献四次恒等式和真实源配对](https://arxiv.org/html/2610.24142v1#S6) · [已有一次正部界面问题的范围](../xi-receiver-threshold-evolution-20261209/README.md)

令
\[
 c_A=-\int U\rho_A d\mu,\qquad
 d_A=\frac{1}{KB}\int_{\{w>k\}}
   \big[(3w-k)|\nabla f|^2+w(w-k)/r^2\big]d\mu,\qquad
 l_A=\frac{m A'}{2B}.
\]
由此得到
\[
 \frac14(\log K)'=c_A-d_A-l_A,\qquad
 0\le l_A\le A'/(4A).
 \tag{4}
\]
原四次黏性为 \(d=D_4/V=\int(3w|\nabla f|^2+w^2/r^2)d\mu/V\)。把它分为高振幅份额 \(\theta d_A\) 和余下的 \(d_{\rm low}=d-\theta d_A\)。在 \(w\le k\) 处保留全部原密度，在 \(w>k\) 处余下 \(k|\nabla f|^2+kw/r^2\)，两处都已经除以 \(V\)。这给出
\[
 0\le d_{\rm low}\le (k/V)\int(3|\nabla f|^2+w/r^2)d\mu
                 \le 3A e_\theta.
 \tag{5}
\]
接收归一化产生的非负项为 \(J_A=(1-\theta)d_A\)。以 \(d+J_A=d_A+d_{\rm low}\) 代入 (4) 可得完整的有符号关系
\[
 \begin{split}
 \mathcal N(T)&=\frac14\log\frac{V(T)}{V(a)}
       =\int_a^T(c_A-d-J_A)\,dt+\Delta_A(T),\\
 \Delta_A(T)&=\frac14\log\frac{V(T)K(a)}{K(T)V(a)}
                   +\int_a^T(d_{\rm low}-l_A)\,dt .
 \end{split} \tag{6}
\]
\(J_A\) 的系数来自同一份高振幅黏性按 \(KB\) 归一化。式 (6) 是其符号和使用次数的依据。\(d_{\rm low}\) 的上界只使用已知可积的物理能量密度，在 (6) 中处于误差的一侧。

- 任意固定 \(\alpha=AE>0\) 时，\(\sup_{T<T_*}|\Delta_A(T)|\le\frac14\log(1+2\alpha)+3\alpha/2\)。因此全真实场下 (6) 中校正后的积分与原净功在指数中相差有界因子。固定 \(a\) 的继承场具有 \(L^1_tL^\infty_x\) 的 Hodge 速度，故这一结论也适用于从 \(a\) 开始的完整源及 #416 绝对可和的 \(7m/4+3\) 早段约化。若只保留 \(c_A-d\)，得到同一误差内的单侧上界。原指数等价采用含 \(J_A\) 的式子。[Shahmurov v1 定理 1.1](https://arxiv.org/html/2610.24142v1#S1.Thmtheorem1) · [固定截点继承场](https://arxiv.org/html/2610.24142v1#S3)
- 取 \(A(t)=(1+S(t))/E\) 时，端点对数和 \(\int l_A\) 均为 \(O(\log(2+S(T)))\)。对每个固定 \(u<T_*\)，将 \(\int_a^T(1+S)e_\theta\) 分在 \(u\) 两侧。晚段除以 \(S(T)\) 的上极限至多为 \(\int_u^{T_*}e_\theta\)，再让 \(u\uparrow T_*\)。式 (5) 给 \(\sup_{a\le v\le T}|\Delta_A(v)|=o(S(T))\)。此时 (3) 的 \(c(1+S)\uparrow1\)。这控制了所有正规报告前缀，包括未完的最后一个时间块。该参数选择按当时的旋流读数和指定的候选终点时钟计算。

**同一报告可以同时测试一族阈值。** 固定 \(M>0\)。令 \(\Pi_T(M)\) 为 \([a,T]\) 上所有正的非降 \(C^1\) 函数，要求 \(E A(T)\le M(1+S(T))\)。不同报告可以选择不同函数。则
\[
 \sup_{A\in\Pi_T(M)}\sup_{a\le v\le T}|\Delta_A(v)|=o(S(T)).
 \tag{6a}
\]
对任意实际 \(s\)，正根保证 \(k(s)<\|w(s)\|_\infty\)，故 (5) 中的 \(k/V\) 在任一固定早前缀上有独立于全族的界。晚段用 \(k/V\le A(T)\)，再用任意小的物理耗散尾和。端点项由 (2) 一致控制。最后 \(m\le E\) 给 \(0\le l_A\le E A'/[2(1+2AE)]\)，其积分至多 \(\tfrac14\log(1+2E A(T))\)，也统一为 \(o(S(T))\)。这覆盖许多个单调增长阶段。若容许阈值参数反复降低，式 (4)、(6) 中仍应保留带符号的 \(\int l_A\)；端点上界本身不提供其总变差估计。

## 3. 接回同一批出生和同一份轴向耗散

取 #416 的 \(\mathcal P_{7/4}\)，沿用其实际 \(q_n,\bar q_n,L_n\) 和 \(B_j\)。这些出生条件用 \(F=f/r\)；本稿在接收时刻对 \(f^2\) 取门。令 \(\widetilde U(v)\) 为原保留标签的 Hodge 速度，在固定早接收段沿用全场。#414 式 (3) 的证明在取接收概率以前即控制速度差的 \(L^1(I_n;L^\infty)\)，上界为 \(C\sqrt{\epsilon_n}\)。#416 式 (4) 同样逐完整出生段在取接收分布以前控制 Hodge 速度。故对任何当时选择、质量至多一的非负密度，换成 \(\widetilde U\) 的完整前缀误差至多为 \(C+C\sum_{n\le n(T)}\sqrt{\epsilon_n}=o(S(T))\)。两次比较先合计段内有符号源，保留段内相消。[#414 全前缀证明](../../paired-production-review-20261214/renewal.md) · [#416 式 (2)–(7)](../quartic-chronological-reuse-20261216/README.md)

在 #416 式 (7) 把接收终端换为 \(\partial_z(-L_5)^{-1}(\rho_A(v)/r^2)\)，得到 \(p_v^A(s)\)。定义
\[
 P_j^A=\mathbf1_{B_j}\sqrt{V(s)/3}
     \int_{\max(s,t_{n_0})}^{\min(T,t_{j+1})}p_v^A(s)\,dv,\qquad
 X=\sqrt{3/V}\,f f_z,\quad X_j=\mathbf1_{B_j}X .
\]
空时间区间取零。每个正规紧前缀上 \(\rho_A\le(1+2AE)\rho_4\)，其中 \(\rho_4=w^2/V\)，故 #416 的终端可积性和时空配对同样成立。记 \(X_\varnothing\) 为未被分组的其余 \(X\)，\(\mathcal D_\perp=\int(D_{4,r}+D_{4,\theta})/V\)，范数用 \(ds\,d\mu\)。对晚前缀，令
\[
 {\cal R}_A(T)=
 \sum_j\big(\|P_j^A\|^2-\|X_j+P_j^A\|^2\big)
 -\|X_\varnothing\|^2-\mathcal D_\perp(T).
\]
它精确等于 \(\int_a^T(-\int\widetilde U\rho_A d\mu-d)\,dt\) 减去固定早接收段的压缩积分。出生梯度归一化仍用原来的 \(V\)。每个 \(P_j^A\) 内全部接收时间先以原符号合计，所有交叉项保留。

于是同父首次奇异假设蕴含，对每个固定 \(\alpha>0\)，也对 \(AE=1+S\)，均有
\[
 \boxed{\qquad
 \limsup_{T\uparrow T_*}
  \frac{\mathcal R_A(T)-\int_a^T J_A(t)dt}{S(T)}\ge\frac18 .
 \qquad} \tag{7}
\]
证明用 (6) 和上述速度差。首次奇异时 \(\limsup \mathcal N/S\ge1/8\)，可由原指数必要条件直接反证，或用 #414 的四次累计下界。固定参数下，#414 的移动源起点本身仍带 \(o(S)\) 误差，只传递严格斜率检验。将 (7) 反向用于续解需要严格小于 \(1/8\) 的统一上界。

式 (6a) 还给出同一列报告上的结论。固定 \(M>0\)，对每个 \(T\) 先在 \(\Pi_T(M)\) 内取修正净额的下确界，再随 \(T\uparrow T_*\) 取上极限，(7) 的 \(1/8\) 下界仍成立。原因是速度差估计与早接收段的绝对压缩上界都对质量至多一的密度一致。可直接使用原 \(\mathcal N\) 达到必要斜率的同一列正规前缀。这允许事后比较规则；指定 \(A=(1+S)/E\) 时，每次取阈值只用该时刻的场与指定时钟。

## 4. 对出生侧方向的一个可证伪检验

固定任意 \(L>0\)，令 \(D_L=\{(s,r,z):w(s,r,z)\le L V(s)/E\}\)。有
\[
 \int_{D_L}|X|^2\,ds\,d\mu
 \le (3L/E)\int_a^{T_*}\|\partial_z f\|_2^2ds<\infty.
 \tag{8}
\]
固定一条跨报告共用的参数函数 \(A(t)\)，设 \(P^A(T)=\sum_jP_j^A(T)\)。若某列 \(T_i\uparrow T_*\) 上
\(\|\mathbf1_{D_L}P^A(T_i)\|_2=O(S(T_i))\)，则
\[
 |\langle \mathbf1_{D_L}X,P^A(T_i)\rangle|=o(S(T_i)).
 \tag{9}
\]
确实，对固定 \(u<T_*\)，当 \(s\le u\) 时，因 \(\bar q_n\ge q_n\uparrow T_*\)，该处可参与的接收块有同一个有限上界。充分晚报告在这片固定早出生上的 \(P^A\) 已经不再改变，其配对有限。晚出生再用 Cauchy–Schwarz、(8) 的任意小尾范数。这一证明只在整个出生分组和实际时间合计之后做空间限制，未细分 #416 已删去的早段。

因此若在一列报告上该出生部分单独提供 \(\ge\delta S(T_i)\) 的有符号压缩，固定 \(\delta>0\)，则其合计伴随的 \(L^2\) 范数除以 \(S(T_i)\) 必须趋于无穷。式 (8) 自身并不给这个伴随上界。下一次可以直接检查这些实际接收能否使 (9) 的范数条件失效，以及在余下的高振幅出生上能否维持与 \(-X\) 的方向一致。

## 5. 进展与证据

相对 #416，本次在同一留存时间带内取得了接收端振幅约化。固定参数还有可代回文献定理的有界校正；随时钟增长的参数可将接收下限推到 \((1-o(1))V/E\)。这是对一个重加权的真实接收的全前缀结论，不能从中读取被删点的原功逐点非正，也不能认定同一团流体携带全部功。式 (7) 的严格上界、原 \(\Xi\) 的 \(P_c/256+C\)、续解桥及同族 Hall 仍开放。

连续推导已在会话内复算，待外部独立解析审查。复算范围及标量形式任务见[核验记录](verification.md)。
