# 一份旧传播权差能在后续接收中持续做多少正功

2026-12-25 · NS-01 · [基准 368133f](https://github.com/paynebrian713-stack/BRK/commit/368133f91393d18239d93bca5c0462e92c9153ac) · [概要](README.md) · [全部回访](reuse.md) · [有符号时间和](coherence.md) · [接收端检验](test.md) · [有限复算](check.py)

本次 AI 探索性解析候选接[上稿 §3–4](../radial-reunion-20261225/proof.md) 和[共同入口 §5](../radial-reunion-20261225/freeze.md)。含上游依赖待独立复核。上稿限制了两条轨道重新形成权差的次数，却容许已有权差被反复使用。本稿直接估计这种使用在原有符号功中能承担的份额。

## 1. 同一报告、同一接收

沿用全空间无外力、黏性一、光滑有限能量的轴对称有旋流 NS 强解，无散初值属 \(H^k,\ k\ge3\)。假设存在有限首次奇异时刻 \(T_*\)。沿同一报告列 \(0<a<T<T_*\) 记
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad b=(u^r,u^z),\quad f=u^\theta,\quad
 V(t)=\int f^4\,d\mu,\quad W=f^2/\sqrt V,\quad\Pi_t=W^2,\\
 S=\log((T_*-a)/(T_*-T)),\quad
 \tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S,\quad
 G_z^W=\int_a^T\|\partial_z W\|_2^2dt,\qquad B=S+\int_a^T\|\nabla W\|_2^2dt,\\
 Z=1+\int_a^T\max(\|u(t)\|_\infty^2,(T_*-t)^{-1})dt,\quad
 \kappa=B/(B+Z)\to0,\quad L=\log(1/\kappa),\quad \mathcal L=1+L .
 \end{gathered}
\]
保留固定外带单独承担 \(d_0B\)、移除近场标签损失至少 \(\beta B\) 的附加前件和[原接收选择、覆盖与高幅生产门](../outward-source-return-20261225/proof.md)。这些前件和下文受测分支的正份额都未从首次奇异推出。

固定 \(v,r'\) 和正的常规水平 \(\lambda\)，对 \(\{z':W(v,r',z')>\lambda\}\) 每个连通区间取两端 \(z_-,z_+\)，
\[
 H=|\partial_z W(v,r',z_-)|+|\partial_z W(v,r',z_+)|,\qquad
 d\vartheta=r'dr'\,dv\,d\lambda,\quad
 \int\sum_{\rm 对} H\,d\vartheta=G_z^W .
\]
两端从相同方位共用一条三维布朗运动，运行 \(dX_i=b(w,X_i)dw+\sqrt2\,dB_w\)。\(R_i(w)\) 为轨道半径，\(Y_i(t)\) 为终点的子午面坐标。记 \(u_i=u^r(w,X_i)\)，
\[
 E_i=\int_v^t(u_i)_+^2dw,\quad Q_i=\int_v^t\frac{dw}{R_i^2},
 \quad x_i=\int_v^t \frac{u_i}{R_i}dw-Q_i,\quad
 {\cal D}_i=E_i/4-x_i,\quad L_V=\tfrac12\log(V(v)/V(t)).
\]
主要分支为
\[
 {\cal I}(t)=\mathbf1_{\{E_p\le K<E_f\le K'\}},\quad
 K=(2+\epsilon_T)L,\quad K'=K+\ell_T,\quad
 \epsilon_T\ge0,\quad\epsilon_T\to0,\quad 0\le\ell_T=o(L).
\]
下标 \(p,f\) 分别指通过端和超限端，先固定 \(p\) 为左端取 \(s=1\)，另一排序取 \(s=-1\)。仍按[上游 (1)–(3)](../critical-cap-crossing-20261225/proof.md) 使用
\[
 \begin{split}
 A&=s{\cal I}\mathbf1_{{\cal P}_p} e^{x_p}g_{t,R,j}(Y_p(t)),\qquad
 C=s{\cal I}\mathbf1_{{\cal P}_f} e^{x_f}g_{t,R,j}(Y_f(t)),\\
 S_p&=(A_+-C_+)_+-(A_--C_-)_+ ,\\
 P(F)&=\int\sum_{\rm 对}\frac1{r'}\sum_{R:\lambda_R<\lambda}
      \sum_j\int_v^T c_{R,j}(v,r',t)e^{L_V}\,\mathbb E[F]dt\,d\vartheta .
 \end{split}                                                       \tag{1}
\]
这里 \({\cal P}_i\) 是原四项路径检验。\(P(A-C)\) 为该部分整对功，\(S_p\) 的归属依赖上游相消约定。终点靠近指 \(|Y_p(t)-Y_f(t)|\le\kappa^{2\alpha}R\)，\(0<\alpha<1/20\) 固定。\(c_{R,j}\) 和[有符号 Hodge 读数](../edge-return-20261225/transport.md) 仍含原接收 \(R\le r<2R\)、时间格 \(j\)、固定选择 \(0\le a_\xi\le1\)、\(\Pi_t\) 和真实分母。沿用 \(|2L_V|\le\epsilon_T L\)，\(\kappa^{1+\omega_T}\le r'/R\le\kappa^{1-\omega_T}\)，\(\omega_T\to0\)。若检验原余项正部，则 \(a_\xi\) 由全余项符号选定。没有为每一时间、路径或分量重新选择正部。


## 2. 所有回访合在一起，能付多少

令 \(\Lambda=(3\epsilon_T L+\ell_T)/4\)。[总量稿 (R1)–(R6)](reuse.md) 给
\[
 \boxed{\begin{aligned}
 P(|A|+|C|)&\le C_0\delta e^\Lambda\sqrt{B G_z^W},\\
 P(\mathbf1_{\{R|u^r(t,Y_p)|>M\}}|A|)
 +P(\mathbf1_{\{R|u^r(t,Y_f)|>M\}}|C|)
    &\le C_0\delta e^\Lambda M^{-1/2}\sqrt{B G_z^W}\quad (M\ge1).
 \end{aligned}}                                                   \tag{2}
\]
只看快速向外可将 \(M^{-1/2}\) 改成 \(M^{-1}\)。对 \({\cal D}_i\ge n\) 的该端，可给第一式乘 \(C e^{-n/2}\)。每条只使用同一个 \(G_z^W\)。要点是把归一化后的传播权写成
\[
   \mathbf1_{E_i\le K'} e^{x_i-K'/4}
       =\mathbf1_{E_i\le K'} e^{-(K'-E_i)/4} e^{-{\cal D}_i} .
\]
固定出生沿未来积分，第一个因子限制过早的读数，第二个限制偏差已经过大的读数。固定接收沿真实逆流向过去积分，仍能用同一对单调量。两次积分都有绝对常数界，合计不需要回访次数、时间跨度或额外对数倍数。即使 \(E_f\) 刚过 \(K\)，若 \(f\) 端的偏差已经很大，能舍去的是它自己的读数。通过端仍可在相同接收处留下正功。

这条方法还直接作用于[上游 (3) 前的全部历史](../outward-source-return-20261225/proof.md)。在 \(|L_V|\le w\) 且 \(E/4+L_V\le L/2-d\) 的路径中，全部绝对误差至多
\[
                  C_0\delta(1+w)e^{-d}\sqrt{B G_z^W}.             \tag{3}
\]
所以固定 \(w\) 时，任意 \(d\to+\infty\) 均可舍去。若 \(d\) 有界，仅有定量比较。该式不依赖两端同时有效或某个固定的 \(K\)。四次量比不限时的另一条件见[总量稿 §3](reuse.md)。

## 3. 大的净正功要求怎样的时间接续

取 \(H_0=1+\log\mathcal L+\epsilon_T L+\ell_T\)，
\[
 h=e^{-32H_0},\qquad\tau=e^{-48H_0},\qquad
 \eta=e^{-8H_0},\qquad M=e^{8H_0}.
\]
在每格 \(J\) 的左端 \(u\) 只读一次权。令 \(Z_i(u)={\cal I}(u)e^{x_i(v,u)}\)，出生前补零。对靠近的整对，正差由 \([Z_p(u)-Z_f(u)]_+\) 乘本端的 \(s g\)，负差由 \([Z_f(u)-Z_p(u)]_+\) 乘另一端的 \(-s g\)。对不筛靠近的整对，两端分别读自己的权及自己的终点。对 \({\cal D}_f(t)\ge64H_0\) 的读数只需检查通过端。三种替换总误差各为 \(o(B)\)。

对[时间稿 (C1) 表](coherence.md) 中任一选定的 \(P\ge cB\)，\(c>0\) 固定，有两项必要条件。

* [时间稿 (C5)–(C6)](coherence.md) 要求在同一格内，当前的有符号读数与相隔至少 \(\tau R^2\) 的后续**净正功**有足够大的配对。既对同一早期历史下的条件平均成立，也对同一条扩散中先做时间和再统计的量成立。只有短时尖峰的部分不能单独承担该功。两次非零读取之间，同一有效端的 \(E_i/4+{\cal D}_i\) 增量至多 \(\eta\)。
* [接收端 (T1)–(T2)](test.md) 消去了出生参数。至少一个方向必须在真实漂移下把同向的 Hodge 读数连接起来，时间差在 \([\tau R^2,hR^2]\) 内，两个涡量终点都满足 \(R|u^r|\le M\)。在不筛终点靠近的整对上，[接收端 (T3)–(T8)](test.md) 还保留了空间积分中的正负相消。对同一入口的两个条件平均、同一条未来的两个实际读数，两个空间相关量都必须达标。任一个低于必要量级就可排除整对的固定正份额。

\(\tau/\kappa\to\infty\)，因此检验跨过许多原入口格的时间尺度。但 \(h\to0\)，并未证明有固定倍数 \(R^2\) 的持续接收，也未要求中间每个时刻都为正。

## 4. 实质评估

(2)–(3) 缩小了需要处理的实际功。主要新限制是，旧差异能够反复起作用的部分须在核的涡量端相对缓慢的径向运动中，继续获得一段时间以后的同向接收。速度阈值 \(M/R\) 比原 \(1/(\kappa R)\) 小得多，但可以高于 \(1/R\)。真正的旋流接收点与涡量端可以相距 \(2\delta r\)，原读数还包含圈平均之差。没有由此推出两地速度矛盾。

目前 \(\Lambda\) 可以趋于无穷，两个时刻的相关也可能足够强，故没有给出整个临界项的 \(o(B)\) 或严格吸收。下一项直接估计 (T1) 或 (T3) 中，缓慢涡量端能否两次读到同侧的真实旋流反射差。先把核仅限于两时刻均能保留足够接收密度的区域，并检查所需的空间速度差是否可由同一耗散控制。不得把高圈差改成每个核点都高速，也不得把一次形成权差的费用乘回访数。

远超 \(K\) 的另一端、非临界来源、完整 \(D_+^2\)、全前缀严格 \(1/8\)、旧 Ξ、同族 Hall 与续解仍开放。
