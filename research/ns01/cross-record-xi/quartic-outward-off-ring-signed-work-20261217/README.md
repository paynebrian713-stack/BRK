# 扩散终点半径至少两倍于物理接收环时的有符号四次功

2026-12-17，NS-01。基准 a9743afd76d50a1cec02bd7108e30240b411d536。固定同一条无外力、全空间、黏性一、有限能量的光滑轴对称强解，初值属 \(H^k,\ k\ge3\)。从正规截点 \(a\) 到候选有限终点 \(T_*\)，取非零旋流的完整正规前缀。本文处理 [#420 式 (9) 的剩余外伸路径](../quartic-first-exit-endpoint-20261217/README.md)，包括原 \(H>\kappa_m\) 条件。对每条路径只选扩散终点半径 \(R_v\) 至少为物理接收环半径 \(\rho\) 两倍的部分。原[出生时间分组](../quartic-chronological-reuse-20261216/README.md)、[高旋流接收](../quartic-high-swirl-receiver-20261217/README.md)及[出生振幅门](../quartic-low-birth-radial-clock-20261217/README.md)均在同一父解上。

式 (5) 直接用同一接收分布的轴向差和出生源的轴向总变差估计同号正功。式 (13) 给出全前缀上可由原角向耗散、原轴向四次耗散各自支付的部分。其余出生必须同时遇到强外向漂移与接收反传的重叠，并使累计接收读数相对当地环量足够大。固定两倍分离的全部项能否在任意同父历史上被吸收，仍取决于这些出生上的实际读数。

## 1. 先在同一接收分布内保留符号

记 \(d\mu=r\,dr\,dz,\ f=u^\theta,\ w=f^2,\ F=f/r,\ U=u^r/r,\ b=u^r e_r+u^z e_z\)。接收时刻 \(v\) 的次概率为 \(d\pi_A=m_v(\rho,z_0)\rho\,d\rho\,dz_0\)，其中 \(m_v=\rho_A(v)\) 是 #418 由真实 \(w\) 决定的密度；\(j=j_A(v)=\int\rho^{-2}d\pi_A\)，\(\mathcal J_A(T)=\int_a^T j_A(v)dv\)。时间和路径标记用 #420 的 \(\mathcal P\)，它可依赖整条路径及两个端点，与被积接收环的标签 \((\rho,z_0)\) 无关。

对固定 \(R,z\)，令 \(a_\omega=R^2+\rho^2-2R\rho\,\omega_1\)，角平均 \(\langle\cdot\rangle\) 采用 \(S^3\) 的归一化面积。对 \(\rho\le R/2\)，把同一物理接收先合成为端点函数
\[
 \Phi_v(R,z)=\frac34 R^2\int_0^{R/2}\rho\,d\rho\int_0^\infty
       \left\langle\frac{y}{(a_\omega+y^2)^{5/2}}\right\rangle
       [m_v(\rho,z+y)-m_v(\rho,z-y)]\,dy.                    \tag{1}
\]
它是 \(R^2\partial_z(-L_5)^{-1}(m_v/r^2)\) 在指定接收环上的部分。五维 Newton 基本解为 \(|X|^{-3}/(3|S^4|)\)，轴向求导产生 \(-(z-z_0)\)，且 \(|S^3|/|S^4|=3/4\)。源测度中的 \(\rho^{-2}\) 与五维壳测度合成 \(\rho\,d\rho\,dz_0\)。因此式 (1) 用的是原归一化和原符号。[原轴对称源–接收公式](https://arxiv.org/html/2610.24142v1#S6) · [此前的单环表示](../quartic-terminal-ring-short-age-20261209/README.md)

对 \(a>0,y\ge0\)，有 \(a^2 y/(a+y^2)^{5/2}\le16/(25\sqrt5)\)，等号在 \(4y^2=a\)。四维单位球的 Poisson 核对归一化球面测度的积分为一，故
\[
 \langle a_\omega^{-2}\rangle=[R^2(R^2-\rho^2)]^{-1}\quad (R>\rho).
\]
从而 (1) 的正部与负部分别受同侧密度差的正部与负部控制。具体地，取 \(\sigma\in\{-1,1\}\)，有
\[
 [\sigma\Phi_v(R,z)]_+
 \le \frac{12}{25\sqrt5}\int_0^{R/2}\frac{\rho\,d\rho}{R^2-\rho^2}
          \int_0^\infty[\sigma(m_v(\rho,z+y)-m_v(\rho,z-y))]_+dy .
                                                               \tag{2}
\]
若只取 \(R\ge M\rho,\ M\ge2\)，记相应的**重新积分**为 \(\Phi_{v,M}\)。单调性只用于非负包络。对所有 \(M\) 有
\[
 \|\Phi_{v,M}\|_\infty\le \frac{12}{25\sqrt5(M^2-1)}j,\qquad
 \|\Phi_v\|_\infty\le c_0 j,\quad c_0=\frac4{25\sqrt5}.
                                                               \tag{3}
\]
这使用 \(1/(R^2-\rho^2)\le \rho^{-2}/(M^2-1)\)。式 (3) 是显式上界；标量极值在每个角上精确，未求整个环平均的最优常数。[球面 Poisson 核](https://www.acadsci.fi/mathematica/Vol11/vol11pp029-037.pdf#page=1) · [标量极值的形式证明](axial_kernel_maximum.lean)

端点若恰好位于所截接收的轴向对称平面，(1) 在该点为零。相反，取非零光滑纯旋流初始切片，支撑于 \(1/2<\rho<1,\ 0<z_0<1\)，可得到真实 #418 接收在 \(R=2,z=0\) 的 \(\Phi_v>0\)。将初始切片关于 \(z=0\) 反射，读数变号。这说明径向分离本身允许两种端点符号。该例只检验瞬时接收，不充当通过 #420 时序检验的历史。

## 2. 同号正功直接对原角向预算计价

写 \(T_1\) 为 #420 由正局部鞅得到的、在轴上杀死的物理传播，其生成元为 \(L_{-1}+b\cdot\nabla,\ L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}\)。用 \(T_1^{\mathcal P}\) 表示在同一正路径测度中插入原标记。由 #420 的精确换权，实际有符号伴随的所选部分为 \(r^{-2}T_1^{\mathcal P}\Phi_v\)。标记可依赖整段，只有无标记的 \(T_1\) 在下文用作演化算子。

令 \(h_m=(T_*-a)4^{-m}\)，\(I_m=[T_*-h_m,T_*-h_{m+1})\)，\(s\in I_m,\ v\in I_n\)。记 \(E=\int |u(a)|^2d\mu,\ W_m=(1+m)a_m/(E\sqrt{h_m})\)。\(a_m,\kappa_m\) 取 #419 式 (8)–(9) 之前的同父耗散尾选择。在 #416 留存的 \(s\ge\bar q_n\) 上定义
\[
 H_{n,m}(s,r,z)=\big[\min(F(s,r,z)^2,W_m/r^2)-L_n\big]_+ .
\]
其轴向导数等于原源导数乘 \(F^2>L_n,\ w\le W_m\) 两个门，等值面按弱导数处理。对 \(v\) 固定，任取仅依赖 \(s,v\) 的可测出生时段 \(K(v)\subset[\bar q_n,v]\)，并与原正规时间区间相交。时间区间为空时下列读数为零。令
\[
 \mathsf V_K(v)=\int_{K(v)}\!\int|\partial_z H_{n,m}|\,d\mu ds,\qquad
 \beta_v=\frac{\|(\Phi_v)_+\|_\infty+\|(\Phi_v)_-\|_\infty}{2j}\le c_0 .
\]
若 \(j=0\)，相应接收与正功均为零，比例定义为零。

记 \(W_+(v;K)\) 为在每个扩散终点先完成式 (1) 的接收配对，再计入与出生梯度同号的所有正功。具体地，令 \(h=-\partial_z H_{n,m}\)，则
\[
 W_+(v;K)=\int_{K(v)}\!\int
  \big[h_+\,T_1^{\mathcal P}(\Phi_v)_+
        + h_-\,T_1^{\mathcal P}(\Phi_v)_-\big]\,d\mu ds .        \tag{4}
\]
实际压缩还含符号相反的项，故其正净额至多为 (4)。在每个 \(s,r>0\)，\(H_{n,m}(s,r,z)\) 在轴向两端趋零，其正负轴向变差相等，各是总变差的一半。该变差在正规紧前缀可积，可用 \(2|F\partial_z F|\) 及强解正则性验证。利用 \(T_1^{\mathcal P}1\le1\)，得
\[
 \boxed{\quad W_+(v;K)\le j_A(v)\,\beta_v\,\mathsf V_K(v).\quad} \tag{5}
\]
因此预留 \(0<\lambda<1\) 份 \(j_A\) 给这一项时，超过该份额的正功至多为 \(j_A[\beta_v\mathsf V_K-\lambda]_+\)。例如 \(\mathsf V_K\le25\sqrt5/8\) 保证足以用半份原角向费用支付，较小的实测 \(\beta_v\) 会放宽这个条件。这里的常数乘源的轴向总变差，和全前缀的 \(1/8\) 斜率属于不同的量。

同样的计算可定量结算很远的接收。对给定 \(v,K(v),\lambda>0\)，凡
\[
 R_v\ge M(v)\rho,\qquad
 M(v)=\max\left(2,\sqrt{1+\frac{12\,\mathsf V_K(v)}{25\sqrt5\,\lambda}}\right)
                                                               \tag{6}
\]
的全部路径–接收环配对，先用 \(\Phi_{v,M(v)}\) 合计后，正功至多 \(\lambda j_A(v)\)。阈值允许随实际变差增大。剩余 \(2\le R_v/\rho<M(v)\) 要使用该环带自己的有符号终端。

## 3. 实际外向漂移在哪些时间壳上会消耗预算

本节独立于 (5) 的变差大小。它使 (5) 中需要检验的 \(K(v)\) 进一步缩小。写
\[
 u_v(s)=T_1(s,v)|\Phi_v|,\quad M_v=\|\Phi_v\|_\infty,\quad
 P=u_v/r^2,\quad k=u_v/r,\quad V_\eta(t,r,z)=(U-\eta/r^2)_+ ,
\]
其中 \(0<\eta<1\) 固定。\(V_\eta\) 只在 \(r u^r>\eta\) 处非零。\(u_v\) 是原接收上下相减后取绝对值按同父漂移的反传。对 (4) 的任意原路径标记均可用 \(P\) 作包络。

给 \(v,s\in[a,T]\)、\(s<v,\ s\in I_m\) 取唯一 \(D=2^{-i}h_m,\ D/2<v-s\le D\)。以下壳范数对 \(D/2<v-s\le D\) 的实际部分取 \(L^2(ds\,d\mu)\)。置 \(J=[\max(a,v-D),v]\)。若 \(Dj\le1\) 取 \(J'=J\)，若 \(Dj>1\) 取 \(J'=J\cap\{s\le v-D/4\}\)。有
\[
 \|P\|_{\rm shell}\le C_\eta\left[
 D^{-1/4}\sqrt j\,\min\big((Dj)^{1/4},(Dj)^{-1/2}\big)
                 +\| V_\eta u_v\|_{L^2(J'\times d\mu)}\right].     \tag{7}
\]
这里及下文 \(j>0\)。对第二项还可只用实际漂移与终端幅值，
\[
 \|V_\eta u_v\|_{L^2(J'\times d\mu)}
 \le C\min(M_v,D^{-1})\,\mathcal E_\eta(v,D)^{1/2},\qquad
 \mathcal E_\eta(v,D)=\int_J\!\int V_\eta^2\,d\mu dt .           \tag{8}
\]
全过程 \(\int V_\eta^2\le\int |u^r/r|^2\le E/2\) 是原三维动能等式的一个分量。短时间壳的 \(\mathcal E_\eta/\sqrt D\) 有自己的尺度。

**证明。** 对半径为 \(\rho\)、轴向位置为 \(z_0\) 的单位环，令 \(y=z-z_0\)。当 \(R\ge2\rho\)，其在 \(\Phi_v\) 中的单环函数被 \(C R^2/(R^2+y^2)^2\) 控制。除以 \(R\) 之后取平方并在 \(R\ge2\rho\) 积分，得
\[
 \|\Phi_{\rm ring}/R\|_2^2\le C\int_{2\rho}^\infty R^{-4}dR\le C\rho^{-3}.
\]
因此 \(\|\Phi_v/r\|_2\le C\int\rho^{-3/2}d\pi_A\le C j^{3/4}\)。未除以 \(R\) 的单环函数在物理三维 \(L^{3/2,\infty}\) 中一致有界，由 \((R^2+y^2)^{-1}\) 的分布函数即得。用等价凸范数对次概率平均，可得 \(\|\Phi_v\|_{3/2,\infty}\le C\)。对 \(v-s\ge D/4\) 的相关时段，物理无散漂移 Nash 平滑及收缩给 \(\|u_v(s)\|_2\le C D^{-1/4}\)，\(\|u_v(s)\|_\infty\le\min(M_v,C D^{-1})\)。例如在高度 \(D^{-1}\) 截断弱端点，高部 \(L^1\) 范数至多 \(C D^{1/2}\)，低部 \(L^2\) 范数至多 \(C D^{-1/4}\)，再用 \(L^1\to L^2,L^\infty\) 两个平滑界。此前阶段一直有 \(\|u_v(s)\|_\infty\le M_v\)。[物理传播的能量与弱端点](../quartic-physical-entrance-dissipation-20261214/README.md) · [无散漂移的 Nash 估计](https://mathweb.ucsd.edu/~zlatos/Papers/div-free-drifts_7.pdf#page=2)

在离轴有界域上先取零边界的传播。\(k\) 的反向方程是 \(\partial_{v-s}k=(\Delta_3+b\cdot\nabla+U-r^{-2})k\)，故
\[
 \tfrac12\partial_{v-s}\|k\|_2^2+\|\nabla k\|_2^2+\|P\|_2^2
    =\int U k^2 d\mu
    \le \eta\|P\|_2^2+\int V_\eta u_v P\,d\mu .                 \tag{9}
\]
若 \(Dj\le1\)，自终端直接积分，用 \(\|k(v)\|_2\le C j^{3/4}\) 及 Young 即得 (7)。若 \(Dj>1\)，乘反向时间截断的平方，截断在年龄 \(D/4\) 为零、于 \(D/2\) 等于一，导数至多 \(C/D\)。因 \(k^2=u_vP\)，时间截断误差经 Young 后至多为可吸收的 \(\|P\|_2^2\) 份额和 \(C_\eta D^{-2}\int_{J'}\|u_v\|_2^2ds\)。后者开平方至多为 \(C_\eta D^{-3/4}\)。这给 (7) 的另一支。收缩和平滑直接给 (8)。全论证可先截断非负端点、穷竭有界域，使用正传播单调性及 Fatou，固定正规前缀上有 \(V_\eta\in L^2\)。没有对带路径标记的函数直接微分。

## 4. 全前缀合计与可被反驳的剩余条件

用实际场计算 \(Z_\eta(v,D)=D^{1/4}\|V_\eta u_v\|_{L^2(J'\times d\mu)}/\sqrt j\)。令 \(K_b(v)\) 为 \([\bar q_n,v]\) 中 \(Z_\eta(v,D)>e^{\kappa_m}\) 的出生时刻，其余出生壳均满足 #420 的 \(C_\eta e^{\kappa_m}D^{-1/4}\sqrt j\) 上界。注意 \(K_b(v)\) 依赖 \(s,v\)，而同一出生时刻的全部轴向位置共用该判别，故式 (5) 可用于 \(K_b(v)\)。

对余下的每个时间壳，式 (8) 给如下必要尺度条件（\(M_v>0\)），
\[
 \frac{\mathcal E_\eta(v,D)}{\sqrt D}
 \ \gtrsim\ e^{2\kappa_m}
      \max\!\left(\frac{1}{(M_v/j)^2 Dj},\ Dj\right).           \tag{10}
\]
原动能只控制未除以 \(\sqrt D\) 的量。式 (7) 所用的实际重叠比 (10) 更精细，集中于反传幅值很小的区域也可能已付。

沿用 #420 的
\[
 B(T)=\sum_{m:t_m<T}e^{2\kappa_m}\sqrt{h_m}
  \int_{I_m\cap[a,T]}\!\int_{\{w\le W_m\}} w|\partial_z f|^2d\mu ds
  =o(1+S(T)),\quad S(T)=\log((T_*-a)/(T_*-T)).
\]
在 \(K_b(v)\) 以外将 (7) 与原出生梯度 \(2|f f_z|\) 配对，其时间求和完全使用 #420 的壳估计。具体地，\(n\ge m+2\) 时按块得到 \(C_\eta2^{-(n-m)}\sqrt{B_mj_n}\)；\(n=m,m+1\) 的每个壳经 Fubini 得 \(D^{1/2}D^{-1/4}=D^{1/4}\) 可和。这里 \(j_n=\int_{I_n\cap[a,T]}j_A\)。原标记只在已留存的新高幅出生上缩小积分。再对 \(K_b(v)\) 用 (5)，得到本轮对所问全部同号正功的估计
\[
 \boxed{\ 
 \int_a^T W_+(v;[\bar q_n,v])\,dv
 \le C_\eta\sqrt{B(T)\mathcal J_A(T)}
      +\int_a^T j_A(v)\,\beta_v\,\mathsf V_{K_b}(v)\,dv .\ }  \tag{11}
\]
另可直接对全窗使用 (5)，两个上界均属同一消费者。第一项为 \(o(1)(1+S+\mathcal J_A)\)；若 \(\mathcal J_A=O(S)\)，它本身为 \(o(S)\)。估计对 #418 原参数族的常数统一。

## 5. 同一出生的累计读数与原轴向四次耗散

令 \(V(s)=\int w(s)^2d\mu\)、\(\Gamma=rf\)、\(J_\omega=\omega^r/r=-\partial_z F\)，原轴向四次耗散累计为
\[
 \mathcal D_z(T)=\int_a^T\!\int 3\Gamma^2 J_\omega^2/V(s)\,d\mu ds .
\]
固定同一份报告 \(T\)，对出生 \((s,r,z)\) 定义
\[
 L_T(s,r,z)=\int_s^T\!\beta_v j_A(v)
   \mathbf1_{\{s\in K_b(v),\ F(s,r,z)^2>L_{n(v)}\}}\,dv .
\]
早接收按原分组排除，\(K_b(v)\) 已含 \(s\ge\bar q_{n(v)}\)。\(L_T\) 只合计真实有资格读取这一个出生的接收。对 (11) 最后一项换序，精确得到 \(2\int_{\{w\le W_m\}}|FJ_\omega|L_T\,ds\,d\mu\)。

置 \(\ell_0=\sqrt{T_*-a}\)，在 \(s\in I_m\) 选取
\[
 \ell_0 V(s)L_T(s,r,z)^2\le (1+m)\Gamma(s,r,z)^2.               \tag{12}
\]
对这部分，以 \(\sqrt{3/V}\,|\Gamma J_\omega|\) 匹配同一份原轴向耗散，其余因子至多 \(2\sqrt{(1+m)/(3\ell_0)}\,|F|\)。因此该部分的累计上界为
\[
 \frac2{\sqrt3}\sqrt{\mathcal D_z(T)\,\mathcal L(T)},\qquad
 \mathcal L(T)=\ell_0^{-1}\sum_{m:t_m<T}(1+m)
                \int_{I_m\cap[a,T]}\|F(s)\|_2^2ds=o(1+S(T)).
\]
最后一步来自同父物理耗散 \(\int_a^{T_*}\|F\|_2^2dt\le E/2\)；分固定前段和任意小的后段即可。若 \(\Gamma=0\)，对应的 \(F\) 也为零。这次支付不要求先验给出 \(|\Gamma|\) 的正下界或全局上界。

这种切分也适用于实际同号正功。固定 \(T,s,r\)，\(L_T\) 仅通过 \(F^2\) 与有限个 \(L_n\) 的大小关系依赖出生的 \(z\)；在相邻层高之间，(12) 再给一个关于 \(F^2\) 的阈值，因为 \(\Gamma^2=r^4 F^2\)。与原门相交后，两部分均为 \(F^2\) 值域中的有限个区间。在这些区间分别用上、下阈值裁剪的原函数，带标记的正负轴向变差仍各占一半。故 (5) 可分别用于满足和超出 (12) 的出生。选择依赖给定完整前缀 \(T\)，所有接收共用同一个出生点分组。

令 \(\mathcal U_T(v)\) 是 \(K_b(v)\)、两道出生幅度门以及 (12) 严格反向的交集，记 \(\mathsf V_*(v;T)=2\int_{\mathcal U_T(v)}|FJ_\omega|\,ds\,d\mu\)。对所问的全体同号正功，(11) 加强为
\[
 \boxed{\
 \int_a^T W_+(v;[\bar q_n,v])\,dv
 \le C_\eta\sqrt{B(T)\mathcal J_A(T)}
      +\frac2{\sqrt3}\sqrt{\mathcal L(T)\mathcal D_z(T)}
      +\int_a^T j_A(v)\beta_v\,\mathsf V_*(v;T)\,dv .\ }       \tag{13}
\]
前两项各只需 \(o(S)\) 加对应原耗散的趋零比例。角向和轴向累计均为 \(O(S)\) 时，两项自身均为 \(o(S)\)。这两个原耗散分量是不同积分；轴向量按出生点合计全部接收读数以后使用一次。

给最后一项保留 \(0<\lambda<1\) 份原角向读数，未支付的正额至多为 \(\int_a^T j_A[\beta_v\mathsf V_*-\lambda]_+dv\)。写 \(C_{\rm other}\) 为 #420 的同父剩余有符号压缩中剔除本轮所问整个 \(R_v\ge2\rho\) 项后的量，保留超出生振幅门和 \(R_v<2\rho\) 的原项。若 \(T_*\) 为首次奇异时刻，因而有
\[
 \limsup_{T\uparrow T_*}
 \frac{C_{\rm other}(T)+\int_a^T j_A[\beta_v\mathsf V_*-\lambda]_+dv
   -\int_a^T[d+J_A-(\lambda+\varepsilon_\angle(T))j_A]\,dv
   +\varepsilon_z(T)\mathcal D_z(T)}{S(T)}
 \ \ge\ \tfrac18 .                                               \tag{14}
\]
两个 \(\varepsilon\) 均趋零，来源是 (13) 的几何平均以及 #420 已付项。固定早段并入原 \(o(S)\) 校准。#419 的 \(d_\angle+(1-\theta)j_A\ge j_A\) 保证晚前缀的角向份额足够；原径向负项完整保留，所有未剔除读数继续带符号相加。还可在剩余出生上只采用 (6) 支付更远终端，届时在中间环带重算符号，且 \(\lambda j_A\) 只预留一次。

若在某个接收时刻，\(\mathcal U_T(v)\) 的实际同号功仍超过 \(\lambda j_A(v)\)，则 \(\beta_v>0\)。由 (5) 和 Cauchy–Schwarz，真实源梯度必须满足
\[
 \int_{\mathcal U_T(v)} |J_\omega|^2\,ds\,d\mu
  >\frac{\lambda^2}{4\beta_v^2\int_{\mathcal U_T(v)}F^2\,ds\,d\mu}
  \ \ge\ \frac{\lambda^2}{4\beta_v^2\ell_0\epsilon_n^2}.       \tag{15}
\]
最后一步用 [#414 的原出生起点及物理旋流尾](../../paired-production-review-20261214/renewal.md)。充分晚的 \(n\) 有 \(\bar q_n\ge q_n\ge\hat s_n\) 及 \(\int_{\hat s_n}^{T_*}\|F\|_2^2dt\le\ell_0\epsilon_n^2,\ \epsilon_n\to0\)。不同接收的出生窗可能重叠，(15) 只作逐窗估计。源梯度属于实际出生，(7) 的漂移重叠属于同一时间壳中的反传途径，两者允许在不同的空间位置。

**实质进展。** 固定两倍分离的正功有了显式系数、真实接收两侧之差，以及同时使用原角向和轴向耗散的全前缀余额 (13)。要使这一部分持续供应超预算正功，强外向漂移必须落在反传幅值足够大的时段，还得在 (12) 失效的同一批出生上提供 (15) 的源梯度。剩余量是否达到线性规模仍须在真实 NS 历史上判断。下一项可在这些出生上用 #416 的实际最后接收序号约束 \(L_T\)，检验 \(\int j_A[\beta_v\mathsf V_*-\lambda]_+\) 能否沿原报告列达到 \(S\) 的量级。严格低于 \(1/8\)、原 \(\Xi\) 支付、续解桥与同族 Hall 均开放。[核验记录](verification.md)
