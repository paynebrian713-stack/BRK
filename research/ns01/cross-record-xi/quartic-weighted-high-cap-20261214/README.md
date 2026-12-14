# 四次旋流高幅余层的全滞后加权结算

2026-12-14（Asia/Shanghai），NS-01。推导基准 7ce8f97ad17a1579745ad613adde7b82387aa32a。固定 [#404 的同一父解、原时间块及物理耗散](../quartic-physical-entrance-dissipation-20261214/README.md) 与 [#399 的联合接收](../quartic-terminal-ring-short-age-20261209/README.md)。本节取 \(\nu=1\)，严格轴对称、全空间无外力强解，截点 \(a\) 和候选首次奇异时刻 \(T_*\) 固定。使用原文的四次旋流及物理能量归一化。[Shahmurov v1](https://arxiv.org/html/2610.24142v1#S2)

记 \(s=t(x), v=t(y)\)，\(x=\tau(s),y=\tau(v)\)，\(\tau(t)=\log((T_*-a)/(T_*-t))\)，\(h_s=T_*-s\)，\(\ell_s=\sqrt{h_s}\)，\(L=\log4\)，\(\tau_n=nL\)。沿用
\[
 A(x)=\sqrt{h_s}\,V_4(s),\quad
 H(x)=C_4\sum_{i<n}B_i+C_4\int_{t_n}^{s}V_4^2dt\quad(x\in[\tau_n,\tau_{n+1})),\quad
 p(x)=H(x)-3x/2,\quad E(x)=e^{-2p(x)}.
\]
\(j(x)=h_s\int r^{-2}d\pi_4(s)\) 为原角向四次耗散的对数时间密度。\(D_\theta(q)=\int_q^\infty E j\)、\(R(q)=\int_q^\infty E\)。首次奇异假设下这两积分有限，由 #403 和 #404 (5)。

在 #404 已作分部积分的原共享区间上，\(Q_{s,v}\) 表示既有未付比例所读的实际连续余量 \(a_{s,v}/r^2\) 中尚未结算的部分。\(0\le Q_{s,v}\le F(s)^2\)，\(F=u^\theta/r\)。系数与 \(z\) 无关。下述帽层、剩余超额和径向比例保持原零端点。每一分层的源功都使用真实 \(\partial_z\varphi_v(s)\)，\(\varphi_v=r^2p_v\)，与 #404 同一符号约定。其他原分支照实保留。

## 1. 较厚低余层的尾误差

令 \(e_n=\int_{I_n}\|F(s)\|_{2,\mu}^2ds\)。对任意固定 \(\Lambda_n\ge0\) 且 \(\sum_n\Lambda_n e_n<\infty\)，可从实际 \(Q_{s,v}\) 逐对转出
\[
 Q^{\rm lo}_{s,v}=\min(Q_{s,v},\Lambda_n h_s^{-3/2}),\qquad s\in I_n.
\]
将 #404 的低帽作为已付层，当前仅截扣后的连续超额。定义出生标量 \(u(x)=h_s^{5/4}\|\min(F(s)^2,\Lambda_n h_s^{-3/2})\|_{2,\mu}\)。由 \(\min(a,b)^2\le ab\)，\(\int u^2dx\le\sum\Lambda_n e_n\)。

设 \(c_{\rm lo}(y)\) 为该层逐对绝对接收密度，出生可从原 \(a\) 开始。物理核 \(K(x,y)=h_s^{-1/4}h_v\|\partial_z\varphi_v(s)\|_{2,\mu}\) 的列年龄壳界沿用 #404 (8)。对于 \(y-x\in[\delta,2\delta]\subset(0,\log2]\)，密度至多 \(C\delta^{-1/4}\|u\|_{L^2(y-2\delta,y-\delta)}\)。在接收变量取 \(L^2\) 后，Fubini 给该壳范数 \(C\delta^{1/4}\|u\|_2\)。旧龄壳 \(y-x\in[kL,(k+1)L]\)、\(k\ge1\)，同法给 \(C4^{-k}\|u\|_2\)，中间固定带也可付。因此 \(c_{\rm lo}\in L^2(0,\infty)\)，并有
\[
 \int_q^\infty E\,c_{\rm lo}
 \le \|c_{\rm lo}\|_{L^2(q,\infty)}\sqrt{(E(q)+3R(q))R(q)}
 =o(E(q)+R(q)).
 \tag{1}
\]
使用 \(E'\le3E\) 给 \(\sup_{y\ge q}E(y)\le E(q)+3R(q)\)。这里已包含出生 \(x<q\) 的实际交接。未加权累计亦为 \(o(\sqrt S)\)，由固定前段和 \(L^2\) 尾分别估计。

由原物理能量 \(\sum e_n<\infty\)。可取 \(T_n=\sum_{i\ge n}e_i\) 和 \(\Lambda_n=(T_n+2^{-n})^{-1/2}\)，因为 \(e_n/\sqrt{T_n}\le2(\sqrt{T_n}-\sqrt{T_{n+1}})\) 于 \(T_n>0\)。这是从同一条历史读取的固定事后帽。若有原环量界 \(\Gamma_*\)，新高余层的出生必须满足 \(r<\Gamma_*^{1/2}\Lambda_n^{-1/4}h_s^{3/8}=o(h_s^{3/8})\)。物理能量只给这类依实际尾量的增厚，未给统一发散速度。

还可对已扣后的帽使用 \(L_\eta(s)=\eta^2 h_s^{-5/2}/\|F(s)\|_{2,\mu}^2\)。零旋流切片直接取零贡献。此时 \(u(x)\le\eta\) 点态。每个固定接收的短壳与远壳分别付 \(C\eta\delta^{1/4}\) 与 \(C\eta4^{-k}\)，因而该补充分层无条件有 \(\int_q^\infty E c_\eta\le C\eta R(q)\)。若采用且有 \(\Gamma_*\)，其余量另满足 \(r/\ell_s<\Gamma_*^{1/2}\eta^{-1/2}(\sqrt{h_s}\|F(s)\|_2^2)^{1/4}\)。

## 2. 高幅余层的全龄角向支付

先收紧 #404 的实际入口价。取 \(\chi_m(r)=\min(1,\ell_m/r)\)、\(\ell_m=\sqrt{h(t_m)}\)，并定义
\[
 X_m(t)=\int\chi_m(r)^2(|\omega^r|^2+|\omega^\theta|^2)\,d\mu,\qquad
 d_m^\sharp=\frac1{\ell_m}\int_{I_m}e^{-[H(\tau(t))-H(\tau_m)]}X_m(t)\,dt .
\]
#404 的径向分部积分对该连续 Lipschitz 权可直接用。内侧 \(1-\chi_m-r\chi'_m/2=0\)，外侧 \(1-\chi_m-r\chi'_m/2=1-\chi_m/2\le1\)，而 \(r^{-2}=\ell_m^{-2}\chi_m^2\) 于外侧。故
\[
 Y\le\sqrt{X_m Z}+\ell_m^{-2}X_m .
\]
沿用 #404 的同一积分因子和倒数估计，\(y(\tau_{m+1})\le(5/9)e^{b_m}d_m^\sharp\)，因为两项分别给 \(2/9\) 与 \(1/3\)。因此原指数尾 (1) 对 \(d_m^\sharp\) 成立。点态 \(\chi_m^2\le\mathbf1_{r<2R}+(\ell_m^2/R^2)\mathbf1_{r>R}\)，所以 \(d_m^\sharp\le d_m(R)\) 对任一原单半径 \(R\) 成立。时间权与径向权都读取同一条解；没有变更源或接收门。

在每个出生块 \(x\in[\tau_m,\tau_{m+1})\)，取
\[
 D(x)=C_0(1+d_{m+1}^\sharp),\qquad
 \Upsilon(D)=D^{1/3}(1+\log D)^\beta,\quad \beta>1/2 .
\]
\(d_{m+1}^\sharp\) 是下一实际入口块的带权物理耗散。\(C_0\ge1\) 为统一常数。首次奇异假设下
\[
 \sqrt{E(y)/E(x)}=e^{p(x)-p(y)}
 \le\min(e^{3(y-x)/2},D(x)).
 \tag{2}
\]
第一项由 \(H\) 非降得到。第二项在相邻两个块内直接用第一项。对接收块 \(n\ge m+2\)，\(H\) 非降给 \(p(x)\le p(\tau_{m+1})+3L/2,\ p(y)\ge p(\tau_n)-3L/2\)。再用 #404 (1) 从入口 \(m+1\) 到端点 \(n\) 的单项，给 (2)。这一用法读取实际下一块，适用于事后延拓审查。

固定 \(K_0>0\)。将高余层 \(Q^{\rm hi}\) 的份额
\[
 q_r(x,r)=\min\!\left(1,\frac{r}{K_0\sqrt{h_s A(x)}\,\Upsilon(D(x))}\right)
 \tag{3}
\]
提取出来。非零旋流时 \(A>0\)，\(A=0\) 的切片无该源。因 \(\|rF^2\|_{2,\mu}^2=V_4J_\theta\)，有
\[
 h_s^{5/4}\|q_r Q^{\rm hi}\|_{2,\mu}
 \le \frac{\sqrt{j(x)}}{K_0\Upsilon(D(x))}.
 \tag{4}
\]
在任意尾段 \(q\)，只支付其中**出生 \(x\ge q\)** 的部分。对更早的出生，完整高幅读数仍在剩余历史。设 \(C^{(q)}_{\rm rad}\) 为因此选中的实际有符号源功，则
\[
 \boxed{\quad
 \int_q^\infty E\,|dC_{\rm rad}^{(q)}|
 \le \frac{C_\beta}{K_0}\sqrt{D_\theta(q)R(q)}
 \le\epsilon D_\theta(q)
      +\frac{C_\beta^2}{4\epsilon K_0^2}R(q).
 \quad} \tag{5}
\]
\(|dC|\) 表示原接收密度的绝对值积分，上界亦控制逐对放绝对值。可从有限真实前缀取极限。对报告尾段使用其实际 \(D_\theta(q)\) 的一份，原其余径向、轴向耗散和剩余角向负项保持在净额中。

证明是在年龄核中把 \(E(y)=\sqrt{E(x)}\sqrt{E(y)}\sqrt{E(y)/E(x)}\) 分开。令 \(g=\mathbf1_{x\ge q}\sqrt{E(x)j(x)}\)，接收端用 \(\sqrt E\) 的 \(L^2\) 范数。短龄及中间固定年龄带由 (2) 的第一项和 #404 的列 \(L^2\) 壳估计给 \(C\|g\|_2\)。远龄壳 \(kL\le\lambda=y-x<(k+1)L\) 含核因子 \(4^{-k}\)。若 \(a_x=(2/3)\log D(x)\)，则
\[
 e^{-\lambda}D(x)^{-1/3}\min(e^{3\lambda/2},D(x))
 =\exp[-(a_x-\lambda)_+/2-(\lambda-a_x)_+].
\]
把出生按 \(iL\le a_x<(i+1)L\) 分成互斥集合，记对应 \(g_i\)。每个远龄壳的列界乘上权和 \(D^{-1/3}\) 后，至多 \(C e^{-L|k-i|/2}\)，另有 \((1+i)^{-\beta}\) 系数。对每壳用 Cauchy–Schwarz 和 Fubini，在 \(y\) 上取 \(L^2\)；固定 \(i\) 的 \(\sum_k e^{-L|k-i|/2}\) 一致有限。再用
\(\sum_i(1+i)^{-\beta}\|g_i\|_2\le C_\beta\|g\|_2\) 得 (5)。该论证不要求对任意移动的核中心给列 Schur 常数。

因此在出生、接收都属同一尾段的部分，未付高幅余量限制到
\(r<K_0\ell_s\sqrt{A(x)}\,\Upsilon(D(x))\)。若 \(A,D\) 在这些实际出生上有界，径向宽度为固定倍数的抛物尺度。没有获得这两项普遍有界或轴向定位。

## 3. 留存净功的正尾要求

记 \(\Phi=\log(A/A_*)\)、\(A_*=\sqrt{3/(2C_4)}\)。沿用 #404 的同父校准 \(\mathcal N=N_{\rm joint}+R_*\)，并取同一 \(E\) 权。首次奇异时原 (6) 给
\[
 \int_q^\infty E\,d\mathcal N=-E(q)\Phi(q)/4+R(q)/8
                          +\tfrac12\int_q^\infty E p'\Phi.
\]
\(p'\Phi\ge0\)。\(E(q)=2\int_q^\infty E p'\)，且
\(p'\le(3/2)(e^2-1)+p'\Phi\)。故当 \(A(q)\le A_*\)，原尾下界至少为 \(c_0(E(q)+R(q))\) ，包括临界等号。由 #404 (7)，原校准误差为 \(o(E(q)+R(q))\)。第 1 节加厚误差也是同阶小量。第 2 节扣所选有符号贡献后，把角向份额 \(\epsilon D_\theta(q)\) 加回作为已用额度（等价于在留存净额里只扣 \(1-\epsilon\)）。选小 \(\eta\) 和大 \(K_0\)，则任意足够晚的上述入口还要求
\[
 \boxed{\quad
 \int_q^\infty E\,d\bigl(N_{\rm joint}-C_{\rm lo}-C_\eta-C_{\rm rad}^{(q)}\bigr)
              +\epsilon D_\theta(q)\ \ge c_1(E(q)+R(q)).
 \quad} \tag{6}
\]
这里 \(c_1>0\)。入口以前的未付高幅出生仍在左侧，持续生效的径向与轴向负项也都保留。

若候选历史满足 \(\liminf A<\infty\)，至少沿一列晚入口可得到同型正要求。若 \(A(q)\le A_*\) 任意晚出现，直接用上式。否则尾部 \(\Phi>0\)，且 \(c_*=\liminf\Phi<\infty\)。取 \(c=\max(0,c_*-\vartheta)\)，沿晚入口 \(q_i\) 有 \(\Phi(q_i)\le c+2\vartheta\)，且全尾 \(\Phi\ge c\)。以 \(E(q_i)=2\int_{q_i}^\infty Ep'\) 将 \(\Phi\) 在原式两处同时换成 \(\Phi-c\)；此时 \(\int E p'(\Phi-c)\ge0\)，且 \(p'\le (3/2)(e^{2(c+1)}-1)+p'(\Phi-c)\)。对固定有限 \(c_*\) 选足够小的 \(\vartheta\)，入口丢失吸收于原正项。于是 (6) 沿该子列成立，常数可依 \(c_*\) 调整。\(A\to\infty\) 的分支未用这一有界尾下确界论证处理。

## 4. 物理耗散密度的附带约束

由改用 \(d_m^\sharp\) 的指数尾，若 \(S_m=\sum_{n\ge m}E(\tau_n)\)，则 \(S_m/E(\tau_m)\le C(1+(d_m^\sharp)^2)\)。因此
\[
 p(\tau_N)-p(\tau_m)
 \ge c\sum_{k=m}^{N-1}(1+(d_k^\sharp)^2)^{-1}
             -\tfrac12\log[C(1+(d_m^\sharp)^2)] .
\]
证明用 \(S_{k+1}=S_k-E(\tau_k)\le(1-1/[C(1+(d_k^\sharp)^2)])S_k\)、\(E(\tau_N)\le S_N\)。若首次奇异历史处于 \(p(\tau_N)=o(N)\) 的临界平均分支，则任意固定阈值以下的 \(d_m^\sharp\) 所占块密度趋零。总 Leray 耗散的有限性仍容许这样的大尺度化读数，因为入口尺度几何衰减。

本文为手工连续推导，已与同任务解析复核交叉检查，尚无新增 Lean 或外部独立复核。在线 BRK 三项读取返回 429。下一项是在 (6) 的真实剩余中控制内侧高幅、跨入口旧源及原未作分部积分的分支，或从方程约束临界情形下密集的大 \(d_m^\sharp\)。原 Ξ 的 \(P_c/256+C\)、续解桥与同族 Hall 开放。
