# 四次旋流最内侧短滞后源的径向衰减

2026-12-14（Asia/Shanghai），NS-01。推导基准 614e5254390e643a1f79205731d0d684d7d33a84。固定 #407 的同一条全空间、无力、黏性一轴对称强解、正规截点 \(a\)、有限候选首次奇异时刻 \(T_*\)、原四次接收和同一配对的真实漂移。接 [#407 的纪录前缀](../quartic-record-prefix-and-inner-survival-20261214/README.md)，回读 [#408 的跨入口帽](../quartic-cross-entry-cap-20261214/README.md) 和 [#410 的实际单次正净功](../quartic-positive-cross-entry-event-20261214/README.md)。本次处理 #407 未付的一个最内侧部分，并将它和 #408 按顺序分账。#410 的真实正事件继续约束普遍判号的适用范围。[公开四次源接收公式](https://arxiv.org/html/2610.24142v1#S6)

## 1. 实际伴随的近轴梯度

物理测度 \(d\mu=r\,dr\,dz\)，\(b=(u^r,u^z)\)、\(U=u^r/r\)。\(S_b(t,s)\) 是 \(L_5-b\cdot\nabla\) 的原真实传播，\(L_5=\partial_r^2+3r^{-1}\partial_r+\partial_z^2\)。物理对偶 \(S_b(t,s)^*\) 的反向生成元是 \(L_{-1}+b\cdot\nabla\)，\(L_{-1}=\partial_r^2-r^{-1}\partial_r+\partial_z^2\)，轴端零迹。令 \(\varphi_v(s)=r^2p_v(s)\) 为 [#404](../quartic-physical-entrance-dissipation-20261214/README.md) 的同一真实环接收伴随。非负性、\(S_b^*1\le1\) 及 \(\|\varphi_v(v-\theta)\|_{2,\mu}\le C\theta^{-1/4}\) 均沿用原物理估计。

固定一接收 \(v<T_*\) 与物理年龄尺度 \(D>0\)。只取 \(a\le s<v\) 内的年龄壳
\(\mathscr I_D(v)=\{s:D/2\le v-s\le2D\}\)。设 \(R_0=2\sqrt D\) 及
\[
 B_D(v)=\int_{\max(a,v-2D)}^v M(t)\,dt,\qquad
 M(t)=\|(U(t))_+\mathbf1_{r<R_0}\|_\infty .
\]
本轮的实际估计为
\[
 \boxed{\quad
 \left(\int_{\mathscr I_D(v)}\int_{r<R}|\partial_z\varphi_v(s)|^2\,d\mu\,ds\right)^{1/2}
 \le C e^{C B_D(v)}D^{-1/4}\left(\frac{R}{\sqrt D}\right)^2,
 \qquad 0<R\le\tfrac12\sqrt D .
 \quad} \tag{1}
\]
常数不含轴向剪切和接收角向矩。局部外伸以 \(B_D(v)\) 显式计入。

### 轴端存活与四维占据

对于处在 \([\max(a,v-2D),v]\) 内、长度介于 \(D/8\) 与 \(D\) 的传播段 \([s,t]\)，[#407 的局部比较](../quartic-record-prefix-and-inner-survival-20261214/README.md) 给
\[
 \sup_{r<R} S_b(t,s)^*1\le C e^{2B_D(v)}(R/\sqrt D)^2 .
 \tag{2}
\]
比较在 \(r<R_0\) 内使用 \(M\)，把 \(e^{2\int_s^t M}r^2/R_0^2\) 加到原轴端存活上解来控制出筒。在轴端和外侧分别使用零迹与全场上界一。

另外有正向占据界
\[
 \|S_b(t,s)\mathbf1_{r<R}\|_\infty
 \le C e^{C B_D(v)}(R/\sqrt D)^4 . \tag{3}
\]
证明在四维半径 \(R_0\) 球上解 \(w_t=\Delta_4w-M(t)X\cdot\nabla w\)，取 Neumann 边界和初始径向递减的 \(\mathbf1_{|X|<R}\)（先平滑）。\(w_r\le0\) 由其导数方程的势 \(-3/r^2-M\le0\) 及两端零导数得到。把 \(w(t,r)\) 在 \(r\ge R_0\) 延拓为边界值。内侧对真实正向算子作差为 \((U-M)r w_r\ge0\)。外侧 \(w_t(t,R_0)=w_{rr}(t,R_0)\ge0\)，因 \(w_r\le0\) 而 \(w_r(R_0)=0\)。径向一阶导数连续，故此延拓给全空间弱上解，原 NS 传播并未改为反射边界。比较后只需给球上 \(w\) 估计。对偶中涉及的全轴向柱指示可由非负的有限轴向截断取单调极限。

球上正向 \(L^1\) 至多按 \(e^{4\int M}\) 增长，\(L^2\) 梯度能量右端至多 \(2M\|w\|_2^2\)（以半平方作能量）。对偶的密度满足 Robin 边界 \(\partial_n w^*+MR_0 w^*=0\)，质量守恒，\(L^2\) 得同一能量上界。两个 \(L^2\) 式的额外球面项均为 \(-MR_0\int_{\partial}(w^{(\cdot)})^2/2\)。在每一半段对相应方向用
\[
 \|g\|_2^3\le C\|g\|_1(\|\nabla g\|_2^2+R_0^{-2}\|g\|_2^2)
\]
（四维单位球 Sobolev、插值和缩放）。乘 \(e^{-4\int M}\) 后再吸收 \(R_0^{-2}\) 项，解能量不等式得 \(L^1\to L^2\) 上界 \(Ce^{C\int M}(t-s)^{-1}\)，球半径项因 \((t-s)/R_0^2\le1\) 有界。对偶半段给 \(L^2\to L^\infty\)，组合得 \(Ce^{C\int M}(t-s)^{-2}\)。初始 \(L^1\) 质量为 \(O(R^4)\)，给 (3)。变时系数的对偶按原时序反向使用。可对连续 \(M\) 上逼近及初始帽平滑取极限。

### 从占据到梯度

对 \(\theta=v-s\in[D/4,2D]\) 且 \(s\ge a\)，取物理中点 \(t=(s+v)/2\) 和 \(T=S_b(t,s)^*\)。次马尔可夫 Jensen 给 \(|Tg|^2\le (T1)T(|g|^2)\)。令 \(g=\varphi_v(t)\)，用 (2)、(3) 与物理对偶转回：
\[
 \int_{r<R}|\varphi_v(s)|^2d\mu
 \le\sup_{r<R} T1 \int |g|^2 S_b(t,s)\mathbf1_{r<R}\,d\mu
 \le C e^{C B_D(v)} D^{-1/2}(R/\sqrt D)^6
 \quad(R\le\sqrt D).
 \tag{4}
\]
这是全轴向积分的径向估计。取递减径向截断 \(\chi_R=1\) 于 \(r\le R\)、零于 \(r\ge2R\)，\(|\chi_R'|\lesssim R^{-1}\)。对反向 \(\varphi\) 作 \(\chi_R^2\) 局部能量，\(-2r^{-1}\partial_r\) 的差项为 \(2\int\chi_R\chi_R'\varphi^2\,dr\,dz\le0\)，轴端项为零。漂移通量由 \(CM(t)\int_{r<2R}\varphi^2d\mu\) 控制，扩散截断费由 \(CR^{-2}\int_{r<2R}\varphi^2d\mu\) 控制。自 \(\theta=D/4\) 起积分，按 (4) 得局部梯度能量上界
\[
 C e^{C B_D(v)}D^{-1/2}(R/\sqrt D)^6(1+D/R^2+B_D(v)).
\]
取平方根并吸收 \(1+B_D(v)\) 即得 (1)。空壳无贡献；触及原 \(a\) 时只使用实际存在的壳段。

## 2. 原高幅连续帽的短龄支付

令 \(x=\tau(s),y=\tau(v)\)、\(h_s=T_*-s\)、\(d=v-s\)、\(u=d/h_s=1-e^{-(y-x)}\)。沿用 \(A(x)=\sqrt{h_s}V_4(s)\)、\(J_\theta(s)=\int r^{-2}d\pi_4(s)\)、\(j_\theta(x)=h_s J_\theta(s)\)。取 #407 已扣完低层、径向份额和轴向份额之后的实际共享区间连续余帽 \(Q_{s,v}\)，满足 \(0\le Q\le F(s)^2\)。原标记、零端点和真实轴向弱导数保持。采用与 \(z\) 无关的分账系数，故原带符号功的该份额可在同一接收上写成相应 \(\int Q\,\partial_z\varphi_v\,d\mu\) 的时空配对，符号与 #407 一致。

取 \(1/2<\alpha\le1,\ \sigma>0\)，定义
\[
 a_\alpha(\rho)=\rho(1+\log(1/\rho))^\alpha,\qquad
 b_\sigma(u)=\frac{u^{1/4}}{(1+\log(1/u))^{1+\sigma}},\qquad
 B_{s,v}=\int_{\max(a,v-4d)}^v\|(U(t))_+\mathbf1_{r<4\sqrt d}\|_\infty\,dt .
\]
只在 \(\rho=r/\sqrt d<c_*=1/8\) 内取新份额
\[
 \vartheta(s,v,r)=\min\!\left(1,
       \frac{\eta b_\sigma(u)}
            { e^{C_B B_{s,v}}\sqrt{A(x)}\,a_\alpha(\rho)}\right),
 \qquad \eta>0 ,
 \tag{5}
\]
其他处取零。\(A=0\) 时整片源为零，轴端值对积分无影响。\(C_B\) 是 (1) 可取的固定放大常数。由于 \(\vartheta\) 不依赖 \(z\)，切分 \(\vartheta Q\)、\((1-\vartheta)Q\) 保留原幅度端点，无新的轴向界面源。

取 \(L_d(r)=\rho^{-2}(1+\log(1/\rho))^{-\alpha}\) 于 \(0<\rho<c_*\)。在 \(D/2\le d\le2D\) 上，把 \(r/\sqrt D\) 分为二进环带。由 (1) 的二次衰减，乘 \(L_d\) 后每条环带的**平方**费用至多 \(C e^{C B_D(v)}D^{-1/2}(1+j)^{-2\alpha}\)，\(j\) 为环带序号。因而
\[
 \left\|e^{-C_B B_{s,v}}\mathbf1_{\rho<c_*} L_d\,\partial_z\varphi_v
          \right\|_{L^2(\mathscr I_D(v);L^2(d\mu))}\le C_\alpha D^{-1/4}.
 \tag{6}
\]
这里 \(B_{s,v}\ge B_D(v)\)，因 \(4d\ge2D\)、\(4\sqrt d\ge2\sqrt D\)。\(L_d\) 与 \(r\) 的指数允许在同一壳中让实际 \(d\) 和 \(r\) 逐对变化。由 \(L_d^{-1}=\rho a_\alpha(\rho)\)、\(\|rF^2\|_2^2=V_4J_\theta\)，
\[
 \|L_d^{-1}\vartheta Q_{s,v}\|_{2,\mu}
 \le \eta b_\sigma(u)e^{-C_B B_{s,v}}d^{-1/2}h_s^{-3/4}\sqrt{j_\theta(x)} .
 \tag{7}
\]

记 \(C_{\rm small}\) 为此新份额的实际接收累计。对任一非增非负报告权 \(W\)，有
\[
 \boxed{\quad
 \int W\,|d C_{\rm small}|
 \le C_{\alpha,\sigma}\eta
                 \sqrt{\int Wj_\theta}\sqrt{\int W}
 \le \epsilon_{\rm small}\int Wj_\theta
           +\frac{C_{\alpha,\sigma}^2\eta^2}{4\epsilon_{\rm small}}\int W .
 \quad} \tag{8}
\]
上界也控制在逐对空间积分中取绝对值的版本。证明将 \(ds\,dv\) 变为 \(h_s h_vdx\,dy\)。在固定 \(y\) 的物理壳 \(d\asymp D\)，\(h_s\asymp H_s\)（壳内固定尺度）。由 (6)–(7)，除去出生 \(\sqrt{j_\theta(x)}\) 及 \(\eta b_\sigma(u)\) 后，核列 \(L^2(dx)\) 至多 \(C h_v H_s^{-1/4}D^{-3/4}\)。短壳 \(D=2^{-k}h_v\) 得 \(C2^{3k/4}\)。\(b_\sigma\) 给 \(2^{-k/4}(1+k)^{-1-\sigma}\)，对接收取 \(L^2\) 再用 Fubini 时，壳对数长度 \(O(2^{-k})\) 给 \(2^{-k/2}\)，故合计系数为 \(C(1+k)^{-1-\sigma}\)。旧壳 \(D=2^k h_v\) 的核列至多 \(C2^{-k}\)，对数长度有统一上界。两类都可求和。权重先分为 \(\sqrt{W(x)}\sqrt{W(y)}\)，剩余比值 \(\sqrt{W(y)/W(x)}\le1\)。因此所有出生都可参与，包括报告入口以前的出生。

(5) 在满足 \(e^{C_B B_{s,v}}\sqrt A\,a_\alpha(r/\sqrt d)\le\eta b_\sigma(u)\) 的最内侧将原余帽全部转入 (8)。它允许直接检验非零短滞后。若局部外伸和 \(A\) 有界，在 \(u\downarrow0\) 包含
\[
 r\le c\,\sqrt{h_s}\,u^{3/4}(1+\log(1/u))^{-(1+\sigma+\alpha)}
\]
的短龄出生，其中 \(c\) 依固定预算和这两个界。该范围来自二次梯度衰减；\(r\) 达到 \(\sqrt d\) 量级的短龄实际相位仍需另证。两个对数指数分别来自径向平方壳与时间壳的求和，本稿未断言它们对真实解最优。

## 3. 接回 #407–#410

取 #407 的 \(W=W_q\)，并令原角向份额与 \(\epsilon_{\rm small}\) 之和小于一。式 (8) 只使用同一原角向四次耗散的剩余份额，原轴向、径向费用保持原位置。用 \(\mathcal R_{407}\) 记该稿真实留存前缀，定义
\[
 \mathcal R_{\rm new}(S)=\mathcal R_{407}(S)-C_{\rm small}(S)
                              +\epsilon_{\rm small}\int_0^S j_\theta\,dx .
\]
原校准和 \(\Phi(S)/4\) 照旧。代入 #407 的纪录加权平均，首次奇异时对每个足够晚的 \(q\)，仍存在一个实际纪录 \(S\ge q\) 满足
\[
 \mathcal R_{\rm new}(S)\ge
 \left(\tfrac18-\Delta_{407}
          -\frac{C_{\alpha,\sigma}^2\eta^2}{4\epsilon_{\rm small}}
          -o_q(1)\right) S+\Phi(S)/4 .
 \tag{9}
\]
在此之后可从跨入口余帽再照 #408 取 \(\kappa(q)=\sqrt q\)；减少后的连续余量仍由 \(F^2\) 控制，故 #408 的全未来绝对帽功 \(O(\sqrt q)\) 保持，(9) 只增加 \(O(q^{-1/2})\) 的斜率损失。依赖 \(q\) 的该帽继续作为各报告的分账，不组成跨报告的累计费用。

**实质进展。** (1) 给出了实际伴随在内圆柱中的二次径向衰减；(8) 用它实际支付了此前缺少估计的短龄最内侧部分，原四次耗散只支付一次。剩余部分包括扩散长度量级的内侧配对、超过 (5) 的局部外伸或幅度上界，以及此前未进入共同区间分部积分的真实分支。#410 的单次正事件与这里的子层上界相容。下一项应在完整纪录前缀上估这些留存对与原负相位的合计。

本文为手工连续推导。实际传播、原终端弱估计和记录权依赖已标明，径向比较、范数缩放和短龄幂次逐式复核，外部独立复核及 Lean 验收尚未完成。BRK 在线三项返回 Session terminated，当下状态未刷新。原 \(\Xi\) 的 \(P_c/256+C\)、续解桥与同族 Hall 开放。
