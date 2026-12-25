# 同格余额能否在较早时刻读到

接[主推导](proof.md)。沿用其中的记号和选取次序。这里的较早区间仍是时刻 \(t\) 选中的同一条物理轴段 \(I\)，并非重新选择前一切片上最合适的轴段。

## 1. 回看时长依赖半径

在低层上 \(e_r=\kappa rM_i\le2/b\)。先删去 \(w<w_0\)，费用至多
\(K\kappa w_0\#\{J\}\le C_\eta K w_0 B_T\)。
令 \(\tau_r=\gamma e_r/M_i^2\)，取 \(\gamma\le bw_0/4\)。其余低层上 \(\tau_r\le(t-b_J)/2\)。由[前稿 (12)](../joint-compression-action-20261225/proof.md)的全窗估计，\(l_f<\tau_r\) 的部分用最大时长 \(2\gamma/(bM_i^2)\) 一致控制，正功费用至多
\(C_\eta K(2\gamma/(bw_0))^4\int R^{-2}dt\)。

令 \(t\) 在余下低层，\(x=(r,z)\in F(t)\cap C_j\)。由[前稿附录 (B2)](../joint-compression-action-20261225/variation.md)，在 \([t-\tau_r,t]\) 上真实速度变化至多 \(C\gamma e_r M_i/w_0\)，由 \(p\ge b e_r M_i\) 可使之至多 \(\eta p/2\)。原来选中的两段长度均不超过 \(L\le D_0 R^2/r=D_0/(e_r M_i)\)，各段真实向内速度积分变化至多 \(C\gamma D_0/w_0\)，可压到 \(\eta/8\) 以下。标签差场由前稿已选择的 \(D\) 给出点位变化至多 \(\eta p/2\) 和归一化线积分变化至多 \(\eta/8\)。旋流和 \(\mathcal N\) 的要求由 \(l_f\) 和分段给出。故前稿原来的 (5)、(19) 在整个窗口成立，并有
\[
 \boxed{\quad
 \mathfrak a_\eta^{\rm pair}(t,x)
 \ge (1-\eta)q(t,x)\tau_r
 \ge (1-\eta)b\gamma\,\kappa^{3/2}\frac rR .
 \quad}\tag{15}
\]
它从 \(r\) 与 \(R\) 同阶时的 \(\kappa^{3/2}\)，提高到 \(rM_i\) 与 \(1/\kappa\) 同阶时的 \(\kappa\)。只对按本稿选定的低层点成立。若这一层本就承担不了正功，该提高不能移植到高层。

## 2. 从点位到整个区间的四次权

时刻 \(t\) 的有符号积分还涉及不属于 \(F(t)\) 的位置。为在整段 \(I\) 上估计原权，令
\[
 B_s(z)= f(s,r,z)^4/V(t),\qquad
 D_f(t,r,z)=\frac{\sup_{s\in[t-\tau_r,t]}|f(s,r,z)-f(t,r,z)|^4}{V(t)} .
\]
\(B_s\) 只是中间归一化。去掉满足下式的区间
\[
 \int_I D_f dz >(\xi e_r)^4 m_U .
 \tag{16}
\]
这里 \(\xi>0\) 是小常数，与空间导数的轴向参数无关。因 \(\Delta_I\le K m_U/R^2\)，且 \(I\) 互不重叠，删除的正余额合计至多
\[
 K\kappa\xi^{-4}\sum_J\int_J M_i^2\int e_r^{-4}D_f\,d\mu\,dt ,
\]
内积分只需 \(w\ge w_0,\ b/K\le r/R,\ e_r\le2/b\)。对每个这样的 \(r\)，\(\tau_r\) 在 \(J\) 内固定。基本定理与 Jensen 给
\[
 e_r^{-4}D_f\le
 \frac{\gamma^4}{M_i^8}\frac1{\tau_r}
 \int_{t-\tau_r}^t \frac{|\partial_s f(s,r,z)|^4}{V(t)}ds .
\]
每个较早时刻 \(s\) 上 \(V(t)/V(s)\) 在 \(e^{\pm\eta/8}\) 之间，且 \(s-b_J\ge w_0/(2M_i^2)\)。先按 \(r,z\) 固定，对 \(t,s\) 换序，每个 \(s\) 的权至多为一。再用[前稿附录 (B1)](../joint-compression-action-20261225/variation.md)得到
\[
 \int_J M_i^2\int e_r^{-4} D_f d\mu\,dt
 \le C_\eta (\gamma/w_0)^4 M_i^2|J|.
\]
左边仍只取指定区域。对 \(J\) 求和得 (16) 的费用至多 \(C_\eta K(\gamma/(\xi w_0))^4 B_T\)，没有半径层数或额外对数。

在未删除的区间上，对全部 \(s\in[t-\tau_r,t]\)，由四次方之差和 Hölder 得
\[
 \int_I |B_s-W(t)^2|dz\le C\xi e_r m_U,\qquad
 \int_I B_s dz\le 2m_U.
\]
已选 \(\xi\) 足够小，用了 \(e_r\le2/b\)。最后乘 \(V(t)/V(s)\) 才是原四次概率密度。

## 3. 真实速度逐时成立，两个场取小后作时间平均

设 \(A_\beta(s,z)=v_1(s,r,z)/r-\beta/r^2\)。以下两种读数分别成立，不能叠加。
* 所有保留区间都可以取 \(\beta=1/2\)。
* 若 \(r\ge2R/\sqrt\sigma\)，可以取 \(\beta=1\)。

由[主稿 (13)](proof.md) 和 \(v_1\ge v\)，在 \(t\) 时刻，
\(\int_I A_\beta(t)W(t)^2 dz\ge 7\Delta_I/8\)。
在整个回看期，由 (2)、\(v_1\) 的变化及 \(1/r\le 2M_i\)（该半径有正功点），有
\[
 |A_\beta(t)|\le C/(e_r R^2),\qquad
 |A_\beta(s)-A_\beta(t)|\le C\gamma/(w_0 R^2).
\]
故
\[
 \left|\int_I A_\beta(s)B_s\,dz-\int_I A_\beta(t)W(t)^2dz\right|
 \le C(\xi+\gamma/w_0)m_U/R^2 .
\]
先取 \(\xi\) 小，再取 \(\gamma\) 小，令右边至多 \(\sigma m_U/(8R^2)\le\Delta_I/8\)。由 \(e^{-\eta/8}> 8/9\)，得到真实读数的逐时下界
\[
 \int_I (v_1(s)/r-\beta/r^2)W(s)^2dz\ge\tfrac23\Delta_I
 \qquad (t-\tau_r\le s\le t).
 \tag{17}
\]
这里向较早时刻传递的是有符号读数。梯度仍在主稿 (4)、(7) 的终端分账内，未声称较早时刻再减一份梯度后还有同样下界。

对 \(v=\min(v_1,v_2)\)，有 \(0\le(v_1-v)/r\le d_g(s)=\|U(s)-U_g(s)\|_\infty\)。按 [#414 §3](../paired-production-review-20261214/renewal.md) 的逐块差场估计，\(\int_a^T d_g ds=o(S)\)。给定 \(J\)，去掉在本段内有某个向后区间平均 \(d_g\) 超过 \(\zeta/R^2\) 的终端时刻。由一维极大函数弱型界，其长度至多 \(C R^2\zeta^{-1}\int_J d_g\)。也可将 \(d_g\mathbf1_J\) 零延拓，先对坏集的紧子集取有限区间覆盖，保留不交长区间使三倍扩张仍覆盖，以这些不交区间内的积分估计总长。严格超阈时可略作开区间扩张。低层余额每刻至多 \(K/R^2\)，总损失 \(C K\zeta^{-1}o(S)=o(S)\)，\(\zeta\) 先固定。

在所余区间上，\(\int_I W(s)^2 dz\le 3m_U\)。较早半窗的平均 \(d_g\le2\zeta/R^2\)。取 \(6\zeta\le\sigma/6\)，(17) 给
\[
 \boxed{\quad
 \frac{2}{\tau_r}\int_{t-\tau_r}^{t-\tau_r/2}
       \int_I (v(s)/r-\beta/r^2)W(s)^2dz\,ds
 \ \ge\ \tfrac12\Delta_I .
 \quad}\tag{18}
\]
没有把场的两个轴向积分分别取小来代替逐点取小。

## 4. 传递权重

对固定的读数类别，令
\[
 \omega(s,r,z)=\int_{t\in J}\frac{2}{\tau_r}
  \mathbf1_{\{s\in[t-\tau_r,t-\tau_r/2]\}}
  \sum_{I\ {\rm 属于该类且在}\ (t,r)\ {\rm 保留}}\mathbf1_I(z)\,dt
 \quad(s\in J).
\]
每个 \(t,r\) 上区间互不重叠，\(\tau_r\) 仅随 \(J,r,T\) 变化，且回看不跨 \(J\)，故 \(0\le\omega\le1\) 几乎处处。对 (18) 换序可得
\[
 \int_a^T\int\omega(s,r,z)(v(s)/r-\beta/r^2)d\pi_s\,ds
 \ge\tfrac12\int_a^T\int\sum_{I\ {\rm 属于该类}}\Delta_I\,r\,dr\,dt.
 \tag{19}
\]
特别是只取足够大的半径时可用完整的 \(\beta=1\)。左边是由同一批较晚区间确定的**带权有符号读数**。权重落在零与一之间也不能把它直接换成全场无权净功。若还要把早晚读数分开，可按每个 \(J,r\) 把 \(t-b_J\) 以 \(\tau_r/2\) 为单位取整后模三，选三类中总余额至少占三分之一的一类。对应早半窗的格号比终端少一或二，故其时空读数与所选晚点不交。两边都在同一条物理历史内，不能作为新增耗散相加。

## 5. 如果这一层确实承担固定份额，接收概率能否在每个小段里换掉

记 \(D_J\) 为主稿 (3) 的低层余额在子段 \(J\) 上的贡献。也可只取其中 \(r\ge 2R/\sqrt\sigma\) 的贡献。若沿某列报告
\(\sum_J D_J\ge c_* B_T\)，则有至少 \(c' Z_T\) 个不交子段满足
\[
 D_J\ge c'\kappa,\qquad
 |J|\ge c'/M_i^2,\qquad \int_J X^2dt\le C_*\kappa .
 \tag{20}
\]
而且在每个这样的子段上，对全部 \(s,t\in J\) 且
\(\min(s,t)-b_J\ge w_0/(2M_i^2)\)，有
\[
 \|\pi_t-\pi_s\|_{L^1(d\mu)}+
 |\mathcal N(t)-\mathcal N(s)|\le C_*\sqrt\kappa .
 \tag{21}
\]
这里概率差指两密度之差，常数可依 \(c_*,K,\eta\) 和固定历史。所有用于 (18) 的早晚时刻均在此范围。若 \(\kappa\to0\)，在这样的小段内部，不能靠把固定份额的原四次概率搬到另一组位置来解释每次读数。速度或供给源和接收概率仍可有不同的变化。

为证此点，先由 \(0\le D_J\le K\kappa M_i^2|J|\le c_0 K\kappa\) 和主稿 (1)，删去 \(D_J<c_1\kappa\) 的小段。取足够小的固定 \(c_1\)，损失至多 \(c_* B_T/4\)。在整个前缀上，由四次恒等式及 \(\int r^{-1}d\pi_t\le2X\)，
\[
 \int_a^T\!\left(\int r^{-2}d\pi_t+\tfrac34 X^2\right)dt
 \le 2\sqrt{Z_T\mathcal G}-\mathcal N(T).
\]
因此 \(\mathcal G\le C Z_T\)，又 \(S\le Z_T\)，故
\(B_T\le C\kappa Z_T\)。记 \(\Pi=W^2\)，按[密度方程 (15)](../joint-chord-duration-20261225/proof.md) 有
\[
 (\partial_t-\Delta_3)\Pi
 =-\mathbf u_m\cdot\nabla\Pi+4(-u^r/r-r^{-2}-\mathcal N')\Pi-3|\nabla W|^2 .
\]
这里 \(\mathbf u_m\) 为真实子午速度。对流项的 \(L^1\) 范数按 \(2M(t)X(t)\) 估计。令
\(D(t)=|\mathcal N'|+\|(\partial_t-\Delta_3)\Pi\|_1\)
（此处只指密度变差），由上式、四次恒等式和晚报告 \(\mathcal N(T)>0\)，有
\[
 \int_a^T Ddt\le C\sqrt{Z_T\mathcal G}\le C\sqrt\kappa\, Z_T .
\]
再删去 \(\int_J X^2>C_2\kappa\) 或 \(\int_J D>C_2\sqrt\kappa\) 的小段，数目至多 \(C Z_T/C_2\)。取 \(C_2\) 足够大，这部分的余额至多 \(c_*B_T/4\)。其余小段数至少 \(c_* B_T/(2c_0K\kappa)\)，且由 \(D_J\le K\kappa M_i^2|J|\) 得时长下界。

每个入选小段中有通过 \(w\ge w_0\) 的终端，故可在开头 \(w_0/(2M_i^2)\) 长度内取 \(s_0\) 使 \(X(s_0)^2\le C_* \kappa M_i^2\)。对之后的 \(s\in J\)，三维热半群的 \(L^1\) 收缩和密度方程给
\(\|\Pi(s)-e^{(s-s_0)\Delta_3}\Pi(s_0)\|_1\le C_*\sqrt\kappa\)。
热项与 \(\Pi(s_0)\) 的差至多 \(C\sqrt{|J|}\|\nabla\Pi(s_0)\|_1\le C_*\sqrt\kappa\)，来自热核平移，三维角因子在两侧约去。两次三角不等式得到 (21)，\(\mathcal N\) 由 \(D\) 直接控制。

这个结论只限制段内读数。误差 \(O(\sqrt\kappa)\) 可以比单段余额 \(c'\kappa\) 更大，直接对所有段累加不能关闭净功问题。若只取足够大半径的贡献，则每个 (20) 的入选段还由 (19) 给出至少 \(c'\kappa/2\) 的较早带权有符号功。不能将早晚两份相加。
