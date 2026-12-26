# 远处补入要穿过多少环，抵达后要付多少代价

2026-12-26 · NS-01 · [基准 99219bb](https://github.com/paynebrian713-stack/BRK/commit/99219bbcf66948ca08d20b8af4aaf24fc75be5f9) · [概要](README.md) · [首次抵达](shells.md) · [接收后](arrival.md) · [重复起落](budget.md) · [有限复算](check.py)

AI 探索性解析候选。以下沿用[上稿主文 §1–3](../receiver-turnover-20261226/proof.md) 的条件与原选择。连续论证及上游输入待独立复核。问题来自上稿中两次实际读取之间的远处旋流补入。需要把路径位移改写为同一父解上的量，同时防止用接收次数重复要求同一批补入。

## 1. 固定量和适用范围

全空间黏性一、无外力、三维轴对称有旋流的光滑有限能量 NS 强解，无散初值属 \(H^k,\ k\ge3\)。设有有限首次奇异时刻 \(T_*\)。取非零旋流的同一报告列 \(0<a<T<T_*\)，记
\[
\begin{gathered}
 d\mu=r\,dr\,dz,\quad b=(u^r,u^z),\quad U=u^r/r,\quad f=u^\theta,\quad
 \Gamma=rf,\quad p=\Gamma^4,\quad V=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad\Pi=W^2,\\
 S=\log\frac{T_*-a}{T_*-T},\quad\mathcal N(t)=\tfrac14\log\frac{V(t)}{V(a)},\quad
 \mathcal N(T)\ge(1/8-o(1))S,\quad
 \mathcal G=\int_a^T\|\nabla W\|_2^2dt,\quad G_z^W=\int_a^T\|\partial_z W\|_2^2dt,\\
 B=S+\mathcal G,\qquad Z=1+\int_a^T\max(\|u\|_\infty^2,(T_*-t)^{-1})dt,\qquad
 \kappa=B/(B+Z)\to0,\quad L=\log(1/\kappa),\quad\mathcal L=1+L .
\end{gathered}
\]
\(U_\pm=(\pm U)_+\)。以下 \(\mathfrak I,\mathfrak R,\mathfrak A\) 分别为 \(U_-\Pi,U_+\Pi,\Pi/r^2\) 对 \(d\mu\,dt\) 的积分，括号标注子时段或子区域。由[原四次恒等式 (1)](../joint-quartic-reception-20261225/proof.md)，
\[
 \mathcal N'=\mathfrak I'-\mathfrak R'-\mathfrak A'-\tfrac34\mathcal G'.      \tag{1}
\]
保留固定外带、近场移除损失 \(d_0 B,\beta B\) 和原好配对极小接收档，见[上稿范围](../receiver-turnover-20261226/proof.md)。\(R\) 二进，\(j\) 为原格。实际接收支撑在
\[
 F_{R,t}=\{R\le r<2R,\ -\kappa R u^r(t,X)\ge b_0>0\},\qquad
 \sum_R|\mathcal J_R|/R^2\le C\kappa B,                           \tag{2}
\]
其中 \(\mathcal J_R\) 是本档原保留接收时间，见[快接收 (S1)](../receiver-turnover-20261226/space.md) 及[时间 (J1)](../receiver-turnover-20261226/returns.md)。原密度 \(m_{t,R,j}=a_{t,R,j}\sqrt V\,\Pi\)，每时每档至多三格，\(0\le a_{t,R,j}\le C\) 含原选择及覆盖。原有符号轴向反射差核 \(k\) 给 \(g=km\)，绝对核两向积分至多 \(C\delta\)，输出端半径在 \((R/2,3R)\)。改变接收份额时保留原选择与 \(V(t)\)。

\(P\) 取[原有符号功 (1)](../signed-reuse-20261225/proof.md) 在[时间表 (C1)](../signed-reuse-20261225/coherence.md) 中一行。涡量出生 \(v,r'\)，两端从同一水平区间起步，共用噪声，漂移 \(b\)，扩散系数 \(\sqrt2\)，\(E_i=\int_v^t(u^r(w,X_i(w)))_+^2dw\)，原符号及路径权不变。沿用
\[
 \begin{gathered}
 E_p\le K<E_f\le K',\quad K=(2+\epsilon_T)L,\quad K'=K+\ell_T,\quad
 |\log(V(v)/V(t))|\le\epsilon_T L,\\
 \kappa^{1+\omega_T}\le r'/R\le\kappa^{1-\omega_T},\quad
 0\le t-v\le3\mathcal L^3R^2,\quad
 \epsilon_T,\omega_T\to0,\quad 0\le\ell_T=o(L),\\
 H_0=1+\log\mathcal L+\epsilon_T L+\ell_T=o(L),\quad
 \Lambda=(3\epsilon_T L+\ell_T)/4,\quad h=e^{-32H_0},\quad\tau=e^{-48H_0},
 \quad q=\kappa^{-1}e^{-128H_0}.
 \end{gathered}
\]
所有小量参数非负。尚未从首次奇异推出该分支有固定份额。只从同一 \(P\ge cB\) 推出必要条件。

## 2. 一条位于两次真实读取之间的必要条件

令 \(J=[u,b_J)\) 长至多 \(hR^2\)，从 \(a\) 起分格，末格可截短。用[上稿 (J2) 前的定义](../receiver-turnover-20261226/returns.md)，取定排序和一个端，记
\[
 \begin{split}
 {\cal B}_*&=\frac{\kappa hB}{\mathcal L^4 e^{2\Lambda}},\quad
 \langle F\rangle_*=\int\sum_{\rm 对}\frac1{r'^2 H}\sum_{R,J}\mathbb E[F]\,d\vartheta,\\
 K_\tau(d)&=2\left\langle\int_J d(s)
      \left(\int_{t\in J,\ t>s+\tau R^2}d(t)dt\right)_+ds\right\rangle_* .
 \end{split}                                                       \tag{3}
\]
\(H,d\vartheta\) 为原换元权和出生测度，\(d=a_i\) 或 \(\bar a_i\) 为 (C1) 的同一端的实际信号或给定格左端前史的条件平均。由上游 (C6)，若 \(P\ge cB\)，可选端使两版各有 \(K_\tau(d)\ge c_1{\cal B}_*\)。下述分流分别对两版进行，所占份额可以不同。

用[上稿 (B1)–(B3)](../receiver-turnover-20261226/balance.md) 的正传播 \({\cal P}_4(t,s)\) 将 \(p(t)\) 按来路分开。这里读取的是四次密度，不能把各路的有符号速度分别四次方再相加。正向旋流路径相对于 \(d\mu\) 的漂移为 \(b+2e_r/r\)，与涡量路径共用父解，噪声不绑定。半径记为 \(\rho\)。取上稿同一 \(\chi_R(r)=\chi(r/R)\)，\(0\le\chi\le1\)，在 \([1,2]\) 为一，光滑支撑于 \((1/2,3)\)。记
\[
 O_{s,t}=\int_s^t\chi_R(\rho_w)(u^r(w,X_w))_+\,dw/R,\quad
 A=(q/(1+C_0))^{1/4},\qquad N_s(w)=\max_{s\le v'\le w}V(v').
\]
固定 \(C_0\ge0\)，\(1\le D\le e^{8H_0}\)。在 (3) 里固定原后续积分为正的指标，然后仅分解第二次接收。近处且 \(O_{s,t}\le C_0\) 的部分为 \(o({\cal B}_*)\)。以下三项至少一项在该**固定指标下**贡献 \(\ge c_2{\cal B}_*\)。

1. \(O_{s,t}> C_0\)。
2. \(O_{s,t}\le C_0,\ \rho_s> AR,\ N_s(t)>D V(t)\)。
3. \(O_{s,t}\le C_0,\ \rho_s> AR,\ N_s(t)\le D V(t)\)。

若第三项达标，则每个 \(8\le m=2^n\le A/4\) 都满足
\[
 \boxed{\qquad
 \mathcal F_m\ \ge\ c_3\,\frac{m^{-4}}{(1+C_0)D}
                    \frac{B}{\mathcal L^8 e^{4\Lambda}} .
 \qquad}                                                        \tag{4}
\]
\(\mathcal F_m\) 是[首次抵达稿 (6)](shells.md) 在 \(mR\) 环带上、尚未抵达 \(3R\) 的真实正份额的向内功减向外功，按早时刻平均。先在该份额内相减。没有推出整个环带的净功为正。各档都由同一份额强制，原权下的下界按几何级数下降。不能将各档先乘 \(m^4\) 后再与同一份原功比较。

## 3. 另从抵达后检验整个原功

在各 \(J\) 内另分长度至多 \(\xi R^2\) 的细格 \(I\)，末格截短，\(\xi=\kappa e^{64H_0}\ll\tau\)。\(b_I\) 记右端。将 \(P\) 按实际接收时刻分成
\[
 P_{\rm calm}(D):\ \max_{t\le w\le b_I} V(w)\le D V(t),\qquad
 P_{\rm rise}(D):\ \max_{t\le w\le b_I} V(w)>D V(t).
\]
时间指标对整项相同，两部分之和就是原 \(P\)。这是事后检验。由[接收后估计 (6)](arrival.md)，
\[
 \boxed{\quad |P_{\rm calm}(D)|\le C\delta e^\Lambda
           \sqrt{D G_z^W(\mathfrak R+\tfrac34\mathcal G)}+o(B).\quad}             \tag{5}
\]
该界允许任意起始半径及任意回程。常数依赖原固定参数和截断。它去掉了[上稿 (B7)](../receiver-turnover-20261226/balance.md) 的起始半径费用，改用未来一小段的增长限制，并计入真实梯度。两界各有适用范围，不能相加领取两次反向功。

取 \(D=e^{2\epsilon_T L+4}\le e^{8H_0}\)，\(n_*=\lfloor q\rfloor\)。若 \(P_{\rm rise}(D)\ge cB\)，则按[重复起落稿](budget.md) 的同端检验，可限于同一格内有至少 \(n_*\) 个不同细格带正的时间积分的历史，仍保留 (3) 所需量级。在实际噪声版，这些读数位于同一出生、同一端、同一涡量轨道。每个这样的 \(J\) 内都有
\[
 \boxed{\quad
 \mathfrak R(J)+\tfrac34\mathcal G(J)+
 \mathfrak A\big(J,\ r<\sqrt{8h/n_*}\,R\big)
       \ \ge\ 7n_*/8-1 .
 \quad}                                                          \tag{6}
\]
这来自至少 \(n_*-1\) 个内部不交的回落段。不同轨道与不同 \(R\) 的 \(J\) 可能重叠。重要的限制是 (6) 还含更靠轴的角向耗散。它未给出全前缀矛盾。

(4) 用一对时刻之间的回落限制。(5)–(6) 用每次接收以后的一小段。除非另作同一选择下的交集检验，不能认为 (4) 中的那一对必定还受 (6) 限制。原预算的剩余系数见[重复起落稿 §3](budget.md)。

当 (6) 中的反向功和梯度较小时，[峰值稿 (1)–(3)](peaks.md) 还将超过一半的全空间四次量定位到若干次峰值时的近轴区域。每个峰值从峰顶降至其 \(e^{-4}\) 倍以前，在半峰以上的时间占比 \(\rho_i\) 还满足
\[
               \mathfrak R(J)+\tfrac34\mathcal G(J)
                        \ge \tfrac1{256}\sum_{i<n_*}\rho_i .
\]
这条时间比例界无须预设反向功或梯度小。它和 (6) 比较同一批费用，不能叠加。
