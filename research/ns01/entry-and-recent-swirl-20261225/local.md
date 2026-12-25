# 真实涡量在小环上的局部演化

接[主稿](proof.md)。用[上轮局部引理](../intermediate-ring-bound-20261225/local.md)的旋度分部积分，改用半径 \(R\) 及时间 \(R^2\) 作单位。下文 \(c,C\) 可依固定环量上界，独立于 \(R,\kappa\)。\(B_d(c)\) 表示无量纲子午面圆盘，\(c\) 可随时间运动。

## 1. 真实场有两种局部界

用 \(x=(r'/R,z'/R),\ v=(t-t_0)/R^2,\ b=R(u^r,u^z),\ w=R^3G\)，其中 \(G=(\partial_z u^r-\partial_r u^z)/r'\)。于是
\[
 \begin{split}
 w&=x_1^{-1}(\partial_2 b_1-\partial_1 b_2),\qquad
 \operatorname{div}(x_1 b)=0,\\
 \partial_v w+b\cdot\nabla w
   &=\Delta w+(3/x_1)\partial_1w+\partial_2 J,\qquad
 J=R^4(f/r')^2 .
 \end{split}\tag{L1}
\]
以下在 \(1/4<x_1<3\) 使用此式。在 \(R\le R_0\) 时 \(|J|\le C\)，由[环量界 (4)](../ns01-maintenance-review-20261225/proof.md)在 \(r'\le3R_0\) 上应用。只用正截点后的正规时间，局部常数可从 \(a/2\) 取得。

设 \(0<T\le1\) 为本节的无量纲时长，\(c_1(v)\in[3/4,9/4]\) 为中心的第一分量。记
\[
 D(v)=\sup_{B_{1/2}(c(v))}|b(v,x)-c'(v)|,\qquad
                           \int_0^T D(v)dv\le1/64.
\]
对固定中心可以直接用 \(\|b(v)\|_\infty\) 代替 \(D\)。有
\[
 \sup_{0\le v\le T}\int_{B_{1/4}(c(v))}w^2 dx
 \le C\left(1+\int_{B_{1/2}(c(0))}w(0)^2dx\right).
 \tag{L2}
\]
若 \(T=1\)，还有不含旧入口的
\[
                  \int_{B_{1/4}(c(1))}w(1)^2dx\le C .
                  \tag{L3}
\]

**证明。** 取 \(0\le\theta\le1\)，令
\[
  d_\theta(v)=1/4+\theta/8+\int_v^T D(s)ds .
\]
圆盘 \(B_{d_\theta(v)}(c(v))\) 始终在 \(B_{1/2}(c(v))\) 内。(L2) 使用整个时间区间，(L3) 使用 \([(1-\theta)/2,1]\)，相应时空域记作 \(\mathcal Q_\theta\)。令 \(E_\theta\) 是这些圆盘上的 \(\int w^2 dx\) 的时间上确界加上 \(\int_{\mathcal Q_\theta}|\nabla w|^2dx\,dv\)。

给定 \(\theta<\theta'\)，取 \(j=(\theta+\theta')/2,\ h=\theta'-\theta\)。从 \(d_\theta\) 到 \(d_j\) 作光滑非增截断 \(\phi\)，它在内盘等于一，在外盘边界前消失，满足
\[
 (\partial_v+b\cdot\nabla)\phi\le0,\qquad
 |\nabla\phi|\le C/h,\quad |\Delta\phi|\le C/h^2 .
\]
用 \(\phi^2 w\) 乘 (L1)，按 \(x_1 dx\) 积分。输运项用 \(\operatorname{div}(x_1b)=0\) 后只剩上述截断导数，故不损失中心自身的速度。扩散可写成 \(x_1^{-1}\operatorname{div}(x_1\nabla)+2x_1^{-1}\partial_1\)，后一项有界，分部积分或吸收半份梯度即可。源项沿 \(\partial_2\) 分部积分，只用 \(J\) 的平方。(L3) 再取时间截断从外一层 \(\mathcal Q_j\) 起点的零升至 \(\mathcal Q_\theta\) 起点的一。于是
\[
     E_\theta\le C h^{-2}\left(1+E_{\rm init}+\int_{\mathcal Q_j} w^2\right).
\]
这里 (L2) 的 \(E_{\rm init}\) 为初始半径 \(1/2\) 盘上的平方积分，(L3) 为零。

在每一时刻，(L1) 的旋度式中可以用 \(b-c'(v)\) 代替 \(b\)，因为减去的向量仅依赖时间。取中盘到外盘的另一个截断，对一份旋度分部积分，记中盘平方积分为 \(Y_j\)、外盘的平方和梯度平方积分分别为 \(Y_{\theta'},P_{\theta'}\)，则
\[
 Y_j\le C D(v)\left(\sqrt{P_{\theta'}}+h^{-1}\sqrt{Y_{\theta'}}\right),\qquad
 \int_{\mathcal Q_j} w^2
 \le(\sup Y_j)^{1/3}\int Y_j^{2/3}dv
 \le C h^{-2/3} E_{\theta'}^{2/3}.
\]
末步用 Hölder 和 \(T\le1\)。因此 \(F_\theta=1+E_\theta/(1+E_{\rm init})\) 满足
\(F_\theta\le C h^{-3} F_{\theta'}^{2/3}\)。沿 \(\theta_k=1-2^{-k}\) 迭代对数界，因 \(\sum (1+k)(2/3)^k<\infty\)，每个正规前缀的末项趋零。得 (L2)、(L3)。

## 2. 短时间上从粗界得到内部精确分解

在固定中心 \(c\) 上，另设 \(T\le C_1\kappa\)，\(\int_0^T\|b\|_\infty dv\le 1/64\)。令 \(p\) 满足 (L1) 的演化式，右侧用 \(\partial_2 J_p\)，允许 \(p\) 不满足旋度式。设
\[
             \sup_{0\le v\le T}\int_{B_{1/4}(c)}p^2 dx\le C_2\kappa^{-6},
             \qquad |J_p|\le C_2 .
\]
在同样向内收缩的八层圆盘上做上节的能量估计。具体取
\[
        d_j(v)=1/16+j/64+\int_v^T\|b(s)\|_\infty ds,\quad j=0,\ldots,8 .
\]
最大半径小于 \(1/4\)。对 \(Y_j=\sup_{0\le v\le T}\int_{B_{d_j(v)}(c)}p(v)^2dx\)，\(A=\int_{B_{1/4}(c)}p(0)^2dx\)，有
\[
          Y_j\le C A+C T Y_{j+1}+C T\|J_p\|_{\infty,\mathrm{loc}}^2 .
\]
时间因子来自整个较大圆盘上的平方积分先取时间上确界。输运项通过收缩消掉，不含 \(\sup_v\|b\|_\infty\)。迭代八次得
\[
 \boxed{\quad
     \sup_{0\le v\le T}\int_{B_{1/16}(c)}p(v)^2dx
        \le C A+C T\|J_p\|_{\infty,\mathrm{loc}}^2+C'\kappa^2 .
       \quad}\tag{L4}
\]
其中 \(C'\) 可依 \(C_1,C_2\)。这一步既允许强的盘外源，也没有在圆盘边界人为规定零值。

## 3. 为什么零入口部分满足粗界

设 \(s\) 是[时间选择](windows.md)给出的物理入口时刻，\(t_0=s\)，
\(\|G(s)\|_\infty\le C_\rho M_R^3,\ M_R=1/(\kappa R)\)。写 \(\mathcal S(t,s)\) 为真实子午漂移下的无源 \(G\) 演化算子。五维提升的漂移 \((u^r e_{r,4},u^z)\) 在正规前缀光滑，故最大值原理给 \(L^\infty\) 收缩。按物理测度 \(d\mu=r'\,dr'dz'\) 还有
\[
             \|\mathcal S(t,s)H\|_{2,\mu}\le\|H\|_{2,\mu}.
\]
这是用 \(H\) 乘方程得到的能量式，轴上多出耗散 \(\int |H(0,z')|^2 dz'\)。五维提升及最大值原理的背景可对照 [Koch 等 §5](https://arxiv.org/pdf/0709.3599)。本文传播时保留了有旋流解的真实漂移。

所以旧场 \(R^3\mathcal S(t,s)G(s)\) 点态至多 \(C_\rho\kappa^{-3}\)，真实总场的粗界则由 (L2) 得出。对原标签 \(g_n=g_n^+\) 及其旧场，用[生产纪录引理](records.md)的 (R1) 控制与这两者的差。任一物理场 \(H\) 在盘内满足
\[
 \int_{B_{1/4}(c)}|R^3 H|^2dx\le C R^3\|H\|_{2,\mu}^2 .
\]
上式右侧对差场至多 \(C R^3 h_n^{-3/2}\)，此处原块有完整访问原段，\(h_n\ge c/M_R^2\)，故至多 \(C\kappa^{-3}\)。标签在 \(q_n\) 前补零，(R1) 允许 \(s\) 早于原接收块。八层估计只需算到该配对结束时刻。

因此对 \(H=G,g_n\) 均可令
\[
 H_{\rm old}(t)=\mathcal S(t,s)H(s),\qquad H_{\rm new}(t)=H(t)-H_{\rm old}(t).
\]
两部分都满足所需粗界。\(R^3 H_{\rm new}\) 的入口为零，在盘内的 \(J_p\) 分别为 \(R^4(f/r')^2\) 或 \(R^4\mathbf1_{\{t\ge q_n\}}((f/r')^2-L_n)_+\)，均一致有界。取 (L4) 得
\[
 \sup_{s\le t\le s_{j+1}}
       \int_{B_{1/16}(c)}|R^3H_{\rm new}(t)|^2dx\le C_\rho\kappa .
       \tag{L5}
\]
而对 \(H_{\rm old}\)，(L4) 的源项为零，故内部平方积分至多为入口较大盘的平方积分乘常数，再加 \(C_\rho\kappa^2\)。这些结论适用于整段演化形成的有符号场。不能将 \(H_{\rm new}\) 替换成把每一出生时刻的贡献先取绝对值再求和的场。原标签截断在正规前缀上可由光滑逼近及同一能量估计取极限。
