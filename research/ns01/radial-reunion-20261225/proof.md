# 中途径向分离、重新靠近与同一段历史的反复接收

2026-12-25 · NS-01 · [基准 368972c](https://github.com/paynebrian713-stack/BRK/commit/368972cdf3426551878112ca2cb8453db1a49899) · [概要](README.md) · [半径与角度](comparison.md) · [分离次数与例外](cycles.md) · [共用入口](freeze.md) · [复算](check.py)

本次 AI 探索性解析候选接[上稿 (5) 和径向结论](../critical-cap-crossing-20261225/proof.md)。含上游依赖，待独立复核。问题是，同一对轨道能否在外送时反复分离又靠近，依靠两条路径所积累的指数差，一次次提供向内正功？

## 1. 固定原配对

沿用全空间、黏性一、无外力的光滑有限能量轴对称有旋流 NS 强解，初值无散属 \(H^k,\ k\ge3\)。假设有限首次奇异时刻为 \(T_*\)。在[上稿 §1](../critical-cap-crossing-20261225/proof.md) 的同一报告列 \(0<a<T<T_*\) 上写
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad b=(u^r,u^z),\quad U=u^r/r,\quad f=u^\theta,\quad
 V=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad \Pi_t=W^2,\\
 S=\log((T_*-a)/(T_*-T)),\qquad \tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S,\quad
 B=S+\int_a^T\|\nabla W\|_2^2dt,\\
 Z=1+\int_a^T\max(\|u(t)\|_\infty^2,(T_*-t)^{-1})dt,\quad
 \kappa=B/(B+Z)\to0,\quad L=\log(1/\kappa),\quad \mathcal L=1+L .
 \end{gathered}
\]
保留固定外带单独承担 \(d_0B\)、移除近场标签损失至少 \(\beta B\) 的附加前件。首次奇异还没有推出这些前件或本次受测分支有固定正份额。

在 \(v,r'\) 固定后，取 \(\{z':W(v,r',z')>\lambda\}\) 的连通区间，两端从相同方位出发，使用同一个三维布朗运动及同一父解
\[
             dX_i=b(w,X_i)dw+\sqrt2\,dB_w,\qquad i=p,f .
\]
先固定一种左右排序，最后检验指定事件，再交换排序。令 \(R_i(w)\) 为轨道半径，\(u_i=u^r(w,X_i)\)，\(Y_i(t)\) 为终点的子午面坐标。对 \(v\le u\le t\) 记
\[
 \begin{split}
 E_i(u)&=\int_v^u (u_i)_+^2dw,\qquad
 Q_i(u)=\int_v^u R_i^{-2}dw,\qquad
 x_i(u)=\int_v^u(u_i/R_i-1/R_i^2)dw,\\
 {\cal D}_i(u)&=E_i(u)/4-x_i(u)
      =\int_v^u\left[\tfrac14((u_i)_+-2/R_i)^2+(u_i)_-/R_i\right]dw .
 \end{split}                                                       \tag{1}
\]
\({\cal D}_i\) 非负非降，衡量偏离临界外送所损失的对数传播权。它与流体的动能耗散是不同的量。

保留原上限 \(K=(2+\epsilon_T)L,\ \epsilon_T\ge0,\ \epsilon_T\to0\)。本稿主要处理
\[
     {\cal I}(t)=\mathbf1_{\{E_p(t)\le K<E_f(t)\le K'\}},\qquad
          K'=K+\ell_T,\qquad 0\le\ell_T=o(L).                    \tag{2}
\]
\(p\) 为通过端，\(f\) 作下标时为超限端。\(K'\) 只划出超限部分中本次能估计的范围，未改变 \(K\) 或删除其他来源。令 \(s=1\) 当 \(p\) 为左端，否则 \(s=-1\)。用同一实际权 \(\Pi_t\)、覆盖和固定选择 \(a_\xi\) 合成的有符号 [Hodge 读数 \(g=g_{t,R,j}\)](../edge-return-20261225/transport.md)，
\[
  A=s{\cal I}(t)\mathbf1_{\mathcal P_p}e^{x_p(t)}g(Y_p(t)),\qquad
  C=s{\cal I}(t)\mathbf1_{\mathcal P_f}e^{x_f(t)}g(Y_f(t)).
\]
\(\mathcal P_i\) 为[原四项路径检验](../outward-source-return-20261225/proof.md)。整对取 \(A-C\)，相消后归于通过端的份额按[上稿 (3)](../critical-cap-crossing-20261225/proof.md) 写成 \(S_p=(A_+-C_+)_+-(A_--C_-)_+\)。归属依赖共同噪声配对和相消约定。

以下 \(\mathcal N(F)=\int\sum{\cal R}(|F|)d\vartheta\) 和 \(\|F\|_{\rm pair}\) 采用[上稿 (2)](../critical-cap-crossing-20261225/proof.md) 和[上稿 (B2)](../critical-cap-crossing-20261225/bounds.md) 对同一端点先合并以后接收的方式。仍含 \(\lambda_R<\lambda\)、原时间权、出生纪录、\(|\log(V(v)/V(t))|\le\epsilon_T L\)、\(r'/R=\kappa^{1+o(1)}\) 的确定半径档。\(R\le r<2R\) 是实际接收档，\(j\) 是时间格。 \(\mathcal N\) 仅用于误差，原功保留符号。

## 2. 真实半径差能持续多久

置
\[
 H_0=1+\log\mathcal L+\epsilon_T L+\ell_T,\qquad
 \delta_0=H_0/L,\qquad B_0=L\,\delta_0^{1/12}=o(L).
\]
\(H_0=o(L)\)，故 \(H_0=o(B_0)\)。下面的 \(B_0\) 是单对轨道的无量纲尺度，与全前缀的 \(B\) 分开使用。

先限于 (2) 中两端都满足 \({\cal D}_i(t)\le64H_0\) 的路径。只要两端都通过 \(\mathcal P_i\)，该条件就成立。[分离稿 §1](cycles.md) 说明一端偏差过大时仅能去掉那一端，另一端仍可能重要。

令 \(z=\log(R_p/R_f)\)，\(\phi\) 为两端方位角差，\(dq=dQ_p+dQ_f\)，
\[
 y=1-\frac{\cos\phi}{\cosh z},\qquad
 J_r=\int_v^t(1/R_p-1/R_f)^2dw
      =\int_v^t(1-\operatorname{sech}z)dq .
\]
由[比较稿](comparison.md) 和[分离稿](cycles.md)，除去在 \(\mathcal N\) 下合计 \(o(B)\) 的例外，两端在整段前史上同时满足
\[
 \boxed{\begin{split}
 J_r&\le C\int_v^t y^{1/12}dq\le C' B_0,\\
 {\rm Var}_{[v,t]}(x_p-x_f)&\le C' B_0,\\
 N_\rho&\le C_\rho B_0 \quad\text{对预先固定的 }\rho>0 .
 \end{split}}                                                      \tag{3}
\]
\(N_\rho\) 数 \(|z|\) 从至少 \(\rho\) 回到至多 \(\rho/2\) 的不重叠完整次数。两端实际通过原四项并到达读取环时，\(q(t)=(1+o(1))L\)，故固定幅度的半径差只能占扩散时钟的趋零比例。上述总变差还限制了重新形成固定大小指数优势的次数。它不限制已经有优势以后能被读取几次。

对终点相距至多 \(\kappa^{2\alpha}R\) 的情形，\(0<\alpha<1/20\) 固定。由[上稿 (R1)](../critical-cap-crossing-20261225/radius.md)，若此处两端偏差都小的分支能单独承担 \(cB\) 正读数，仍可要求
\[
             \kappa^{8\alpha}<J_r\le C B_0,\qquad B_0/L\to0 .      \tag{4}
\]
下界趋零，上界可以增长。两界仍然相容。

## 3. 同一批回访可以共用多早的指数差

设 \(u_*(t,R,j)\) 是对该批接收共同指定的较早时刻，\(a\le u_*\le t\)。写
\[
 Z_i(u)={\cal I}(u)e^{x_i(u)}\quad(u\ge v),\qquad Z_i(u)=0\quad(u<v),
 \qquad \Delta_* = Z_p(u_*)-Z_f(u_*) .
\]
这里 \(Z_i\) 只作轨道权。对 (2) 中全部路径，[共用入口稿](freeze.md) 不要求两端偏差都小。若采用[原共同入口 \(s_j\)](../entry-and-recent-swirl-20261225/windows.md)，在 \(D_{\rm near}=\{|Y_p(t)-Y_f(t)|\le\kappa^{2\alpha}R\}\) 内有
\[
 \boxed{\begin{split}
 {\cal N}\!\left(\mathbf1_{D_{\rm near}}
       \big[A-C-s\Delta_* g(Y_p(t))\big]\right)&=o(B),\\
 {\cal N}\!\left(\mathbf1_{D_{\rm near}}
       \big[S_p-s(\Delta_*)_+g(Y_p(t))\big]\right)&=o(B).
 \end{split}}                                                      \tag{5}
\]
同式允许将接收时间按 \(R\) 分成长度 \(\exp(-\sqrt{LH_0})R^2\) 的格，并用每格左端。该长度除以 \(\kappa R^2\) 趋于无穷。此处用 \({\cal I}(u_*)\) **替换** (2) 的时间指标，已计入只在其一时刻成立的误差。若再把所有项都限制到 (2) 也成立的接收，误差只会变小。

(5) 保留了每次实际接收的终点、核、四次量分母、生产门和选择。它仅冻结同一个出生端点对沿同一噪声的权重。若改用更长的格，不同的旧格仍用各自原 \(c_{R,j}\)。即使 \(\Delta_*>0\)，实际 \(s g\) 的符号仍可能变化，未证明共同入口读数为正。

## 4. 实质评估与下一项

(3) 限制了两条近临界路径反复制造差异的能力。(5) 也指出一种不能忽略的可能性。一次较早的径向分离已经形成指数差，后来同一段上的多次接收都可用它。即使每次重新建立这种差异很贵，也不能用回访次数直接乘单次代价。

下一项应计算同一早期权差与整组真实 Hodge 读数有符号相加后的大小，并分开检查超限端已基本失去传播权、仅通过端仍有贡献的情形。若把组内每次接收重新取正部，就会失去本轮得到的共同权重。远超 \(K\) 的超限端、非临界分支、整个 \(D_+^2\)、全前缀严格 \(1/8\)、旧 Ξ、同族 Hall 和续解均未关闭。
