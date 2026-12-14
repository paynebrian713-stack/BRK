# 四次旋流跨窗欠额的近轴物理耗散

2026-12-14（Asia/Shanghai），NS-01。推导基准 5f5b1bab8099b481fe687992c95f474feaf94131。承接 [#403 的稀疏前缀判据](../quartic-sparse-prefix-continuation-20261209/README.md) 与 [#399 的同一接收](../quartic-terminal-ring-short-age-20261209/README.md)。取同一个无外力、全空间三维轴对称强解、原正规截点 \(a\) 和有限候选首次奇异时刻 \(T_*\)。物理测度 \(d\mu=r\,dr\,dz\)，黏性 \(\nu>0\)。用 Shahmurov v1 §2 的原常数 \(C_4\) 与配对涡量估计。[公开预印本](https://arxiv.org/html/2610.24142v1#S2)

## 1. 实际耗散控制完整跨窗尾

令 \(h(t)=T_*-t\)、\(\tau=\log((T_*-a)/h)\)、\(\tau_m=m\log4\)、\(t_m=t(\tau_m)\)、\(\ell_m=\sqrt{\nu h(t_m)}\)。沿用 \(I_m=[t_m,t_{m+1})\)、\(B_m=\int_{I_m} V_4^2dt\)、\(H(\tau)=C_4\nu^{-7}\int_a^{t(\tau)}V_4^2dt\)、\(p=H-\frac32\tau\)。记
\[
 D_m(E)=\int_{I_m}\int_E\bigl(|\omega^r|^2+|\omega^\theta|^2\bigr)\,d\mu\,dt,\qquad
 b_m=H(\tau_{m+1})-H(\tau_m).
\]
给每个入口块任取 \(R_m>0\)，用实际测量量
\[
 d_m(R_m)=\frac{D_m(r<2R_m)}{\nu\ell_m}
            +\frac{\ell_m D_m(r>R_m)}{\nu R_m^2}.
\]
若 \(T_*\) 是首次奇异时刻，则在**每个**原入口块上
\[
 \boxed{\quad
 \sum_{N>m} e^{2[p(\tau_m)-p(\tau_N)]}
       \le C\bigl(1+d_m(R_m)^2\bigr).
 \quad} \tag{1}
\]
\(C\) 独立于解、\(m,N\) 和所取半径。它依赖 #403 的 Hodge 常数、固定径向截断及块宽 \(\log4\)。

设 \(\mathfrak d_m=\sup_{N>m}[p(\tau_m)-p(\tau_N)]_+\)，即从该入口到任何后继块端的最大临界累计亏空。用一个固定长度 \(L_0>0\) 取 \(R_m^2=L_0\ell_m\)。从 (1) 取单项并收集不同入口，
\[
 \sum_{m\ge0}\nu\ell_m
      \left[\frac{e^{\mathfrak d_m}}{C_0}-1
           -\frac{D_m(r>R_m)}{\nu L_0}\right]_+
 \le \sum_m D_m(r<2R_m)
 \le \nu^{-1}E_{\rm kin}(a),
 \qquad E_{\rm kin}(a)=\tfrac12\|u(a)\|_{2,\mu}^2.
 \tag{2}
\]
这里 \(C_0\ge1\) 为固定常数。外侧修正随 \(m\) 趋零，因 \(D_m(r>R_m)\le D_m(\mathbb R_+\times\mathbb R)\) 且总和有限。同一入口只取一次最大亏空，互不相交的入口块才能合计这笔物理费用。覆盖范围是径向收缩 \(r<2\sqrt{L_0\ell_m}\)，轴向仍为整条轴。

因此，若发现一列不同入口 \(m_j\to\infty\)，实际累计亏空满足 \(\mathfrak d_{m_j}\ge\tau_{m_j}/2-O(1)\)，(2) 即排除首次奇异。更一般地，若左边对实际历史发散，也可排除首次奇异。较短的低累计窗仍可能只需几何小的物理耗散。

### 证明

记 \(J=\omega^r/r,\ G=\omega^\theta/r,\ Y=\int(J^2+G^2)d\mu\)。原耗散 \(Z\) 含 \(\|\nabla J\|_2^2+\|\nabla G\|_2^2\)，原式为 \(Y_t+\nu Z\le H_tY\)，此处 \(H_t=d(H\circ \tau)/dt\)。记 \(X_E(t)=\int_E r^2(J^2+G^2)d\mu\)。取径向截断 \(\chi=1\) 于 \(r<R\)，\(\chi=0\) 于 \(r>2R\)，\(0\le\chi\le1\)，\(|r\chi_r|\le C\)。对 \(g=J,G\)，
\[
 \int \chi g^2\,d\mu
 =-\int \chi r g g_r\,d\mu-\tfrac12\int r\chi_r g^2\,d\mu.
\]
轴上 \(g\) 有界，径向边界项为零。可先用空间紧支撑逼近，再以 \(X,Z,Y\) 有限取极限。合计两分量，余下的 \((1-\chi)g^2\) 连同环带导数用外侧支付，
\[
 Y\le \sqrt{X_{r<2R} Z}+C_\chi R^{-2}X_{r>R}. \tag{3}
\]

在一个原入口块令 \(F(t)=H(\tau(t))-H(\tau_m)\)、\(Q(t)=e^{-F(t)}Y(t)\)、\(Q_1=Q(t_{m+1})\)、\(T_m=t_{m+1}-t_m\)。\(Q'\le-\nu e^{-F}Z\)。若 \(Q_1=0\)，入口上界直接成立。否则 \(Q\ge Q_1>0\)。将 (3) 除以 \(Y\) 后积分，使用
\(\int_{I_m} e^{-F}Z/Q^2\,dt\le 1/(\nu Q_1)\)。以 \(\widetilde D_m(E)=\int_{I_m}e^{-F}X_E\,dt\) 记带权实耗，得到
\[
 Q_1 T_m\le \sqrt{Q_1\widetilde D_m(r<2R)/\nu}
                     +C_\chi R^{-2}\widetilde D_m(r>R),
\quad
 Q_1\le\frac{\widetilde D_m(r<2R)}{\nu T_m^2}
                  +\frac{2C_\chi\widetilde D_m(r>R)}{R^2T_m}.
\]
\(T_m=3h(t_m)/4\)，\(h(t_{m+1})=h(t_m)/4\)。因 \(\widetilde D_m\le D_m\)，尺度化入口 \(y(\tau_{m+1})=\nu^{-1/2}h(t_{m+1})^{3/2}Y(t_{m+1})\) 满足
\[
 y(\tau_{m+1})\le C_1 e^{b_m} d_m(R).
 \tag{4}
\]
近区的 \(C_1\) 可取 \(2/9\)，外区系数为 \(C_\chi/3\)。两块时间段依次使用同一配对涡量耗散不等式。

以 \(L=\log4\)，\(\mathcal I_m=\int_{\tau_m}^\infty e^{-2(p(q)-p(\tau_m))}dq\)。首块贡献至多 \((e^{3L}-1)/3\)。其余乘上 \(e^{3L-2b_m}\)，用 #403 从 \(\tau_{m+1}\) 起的尾估计 \(4(1+K y(\tau_{m+1})^2)\)。代入 (4)，平方中的 \(e^{2b_m}\) 与拼接因子精确消去，得 \(\mathcal I_m\le C_2(1+d_m^2)\)。完全沿用同一个 \(H,p\)。由于 \(H\) 非降，每个终点 \(N>m\) 的前一块贡献至少 \((1-e^{-3L})/3\) 乘 \(e^{2(p(\tau_m)-p(\tau_N))}\)，即得 (1)。物理预算来自 \(\int|\omega|^2d\mu=\int|\nabla u|^2d\mu\) 与同父动能恒等式，仅以每个入口内的近轴支出支付 (2)。

## 2. 接回 #399 的完整有符号净功

置 \(A=\nu^{-7/2}\sqrt h\,V_4,\ A_*=\sqrt{3/(2C_4)},\ \Phi=\log(A/A_*),\ E=e^{-2p}\)。非零旋流的真实四次恒等式给
\[
 \Phi'=-\tfrac12+4(c_4-d_4),\qquad
 c_4=-h\langle U,\pi_4\rangle,\qquad d_4=h\nu D_4/V_4,\qquad
 \mathcal N'=c_4-d_4 ,
\]
其中 \(\mathcal N(\tau)=\tfrac14\log(V_4(t(\tau))/V_4(a))\)，导数对 \(\tau\)。首次奇异分支上 \(V_4>0\)，因为任一正规切片的 \(V_4=0\) 由四次 Gronwall 使后续 \(V_4\) 恒零，从而通过原延拓判据。

取 #403 的 \(Q_*=e^{-p}y,\ w_*=e^{-p}\nu^{1/2}h^{5/2}Z\)，此基点始终为原 \(a\)。\(p'\Phi\ge0\)，且 \(|c_4|\le C_{\rm H}e^{p/2}(Q_*w_*)^{1/4}\)。Young 给某个固定 \(K>0\)
\[
 (E\Phi+KQ_*^2)'+\tfrac14E+2E p'\Phi+4E d_4+Q_*w_*\le0. \tag{5}
\]
首次奇异时 \(E\Phi+KQ_*^2>0\)。否则该量此后恒负，故 \(\Phi<0\)，于是 \(H'\le3/2\) 于整个后缀，与 #403 的 \(p\to+\infty\) 矛盾。在首次奇异分支，(5) 因而给 \(\int E d_4<\infty\)、\(\int E p'\Phi<\infty\)。\(\int E|c_4|<\infty\) 由 \(\int E<\infty\)、\(\int Q_*w_*<\infty\) 和 Hölder 得到。\(E\Phi\) 有极限，因为 (5) 的势与 \(Q_*^2\) 均非负、非增。若极限正，则 \(\Phi\gtrsim e^{2p}\) 在尾段由 \(p\to+\infty\) 生效，\(p'=\frac32(e^{2\Phi}-1)\) 迫使 \(p\) 在有限对数时刻发散。若极限负，则 \(\Phi\to-\infty\)，\(p'\to-3/2\)，也与 \(p\to+\infty\) 矛盾。于是
\[
 \boxed{\quad
 4\int_s^\infty E\,d\mathcal N
    =-E(s)\Phi(s)+\tfrac12\int_s^\infty E\,dq
                    +2\int_s^\infty E p'\Phi\,dq .
 \quad} \tag{6}
\]
当 \(A(s)\le A_*\) 时，整个尾段必须留下正的加权实际净功。

原 \(\mathcal N=N_{\rm joint}+R_*\) 的尾校准 \(R_*\) 有有限极限，见 [#389](../quartic-high-amplitude-birth-20261209/README.md) 及 #403。取 \(o_s=\sup_{q\ge s}|R_*(q)-R_*(\infty)|\)。因为 \((E')_+\le3E\)、\(E\to0\)，分部积分给
\[
 \left|\int_s^\infty E\,dR_*\right|
 \le o_s\left(2E(s)+6\int_s^\infty E\,dq\right).
 \tag{7}
\]
因此在 \(A(s)\le A_*\)、\(o_s<1/96\) 时，除实际入口项以外，(6) 对原联合净功至少给 \(\frac1{16}\int_s^\infty E\) 减 \(2o_s E(s)\) 的下界（保守系数）。这仍读取真实合计的旧源、近期源与原负相位。末段接收的出生时刻允许早于末段起点，那份旧出生贡献要保留。

## 3. 用物理伴随统一支付一层实际剩余源

本节按 #399 取 \(\nu=1\)，保留同一共享长区间的连续余量 \(a_{s,v}\)、出生及接收标记和先前已付部分。只对可用 [#398 的精确分部积分](../quartic-long-angular-debit-20261209/README.md) 的未付配对作下述分层。系数 \(q(s,v,r)\) 与 \(z\) 无关，且不超过原未付比例。

写 \(\varphi_v(s)=r^2p_v(s)\)，则在反向时间 \(\theta=v-s\) 精确满足
\[
 \partial_\theta\varphi_v
 =(\partial_r^2-r^{-1}\partial_r+\partial_z^2+b\cdot\nabla)\varphi_v,
 \qquad \varphi_v|_{r=0}=0 .
\]
原因是 #399 的五维势项 \(2U\) 被 \(b\cdot\nabla(r^{-2})\) 抵消。物理 \(d\mu\) 下漂移无散，且径向修正 \(-2r^{-1}\partial_r\) 对 \(L^1,L^2\) 能量只给轴端项，该项由零迹消失。因此有 \(L^1,L^2\) 收缩，及 \(L^2\) 梯度能量不等式。

终端的物理弱范数满足 \(\|\varphi_v(v)\|_{L^{3/2,\infty}(d\mu)}\le C\)，与 \(J_\theta(v)=\int r^{-2}d\pi_4(v)\) 无关。验证时对 #399 的单位环取 \(r^2 k_{1,0}\)。环附近按两变量的距离倒数，有局部 \(L^{3/2}\)；远场由三维物理半径的倒平方控制，有弱 \(L^{3/2}\)。半径 \(\rho\) 的变换为 \(\rho^{-2}\) 乘缩放后的核，在弱 \(L^{3/2}(d\mu)\) 下不改变界。用等价凸范数 \(\sup_{E_0}\mu(E_0)^{-1/3}\int_{E_0}|\varphi|\,d\mu\) 对真实概率接收 \(\pi_4(v)\) 平均。

物理三维 Nash 与能量给 \(L^1\to L^2\) 的 \(\theta^{-3/4}\) 上界。把真实弱终端数据在幅值 \(\theta^{-1}\) 截为高、低两部，高部的 \(L^1\) 范数至多 \(C\theta^{1/2}\)，低部的 \(L^2\) 范数至多 \(C\theta^{-1/4}\)。两部分用同一条带零迹的真实线性传播，得 \(\|\varphi_v(v-\theta)\|_{2,\mu}\le C\theta^{-1/4}\)，继而
\[
 \int_{\theta\in[d/2,2d]}\|\partial_z\varphi_v(v-\theta)\|_{2,\mu}^2d\theta
 \le C d^{-1/2}. \tag{8}
\]
如果年龄壳触到原截点，仅积分已有部分。可先取正规前缀上光滑终端、截断空间、逼近高低分层，再由收缩与能量通过极限。本估计对全段真实漂移成立。

令 \(s\in I_n\)，平方幅值阈值 \(L_n(s)=\Lambda(1+n)^{-2}h_s^{-3/2}\)，其中 \(\Lambda>0\) 固定。把未付的连续余量 \(a_{s,v}/r^2\) 分成 \(\min(a_{s,v}/r^2,L_n)\) 与其剩余超额。轴向导数精确分割，原共同区间的零端点保留，旧源和近期源均可用。新支付层的原有符号配对等于与 \(\partial_z\varphi_v\) 的相应物理配对。以 \(F=f/r\) 记真实旋流比，定义
\[
 \mathcal E_n=\int_{I_n}h_s^{3/2}\|\min(F(s)^2,L_n(s))\|_{2,\mu}^2ds
      \le \Lambda(1+n)^{-2}\int_{I_n}\|F(s)\|_{2,\mu}^2ds.
 \tag{9}
\]
\(\int\|F\|_{2,\mu}^2ds<\infty\) 来自真实物理角向梯度能量，故 \(\sum_n\sqrt{\mathcal E_n}<\infty\)。

为得到全滞后上界，换到出生 \(x=\tau(s)\)、接收 \(y=\tau(v)\)。出生标量 \(h_s^{5/4}\|\min(F(s)^2,L_n(s))\|_2\) 在出生块的 \(L^2(dx)\) 范数为 \(\sqrt{\mathcal E_n}\)。固定 \(y\)，剩余核为 \(h_s^{-1/4}h_v\|\partial_z\varphi_v(s)\|_2\)。用 (8) 及 \(dx=ds/h_s\)，在 \(\lambda=y-x\) 的短二进壳 \([\delta,2\delta]\subset(0,\log2]\) 上，此核的 \(L^2(dx)\) 范数至多 \(C\delta^{-1/4}\)。先对 \(x\) 用 Cauchy–Schwarz，再对 \(y\) 用 Cauchy–Schwarz 与 Fubini，每个出生 \(x\) 只被长度 \(\delta\) 的接收区间读取，总壳费用至多 \(C\delta^{1/4}\sqrt{\mathcal E_n}\)。对远壳 \([k\log4,(k+1)\log4]\)，\(k\ge1\)，有 \(v-s\asymp h_s\)，核的 \(L^2(dx)\) 范数至多 \(C4^{-k}\)。出生块对应的接收长度有统一上界，远壳费用至多 \(C4^{-k}\sqrt{\mathcal E_n}\)。中间的固定紧年龄带 \([\log2,\log4]\) 用 (8) 直接处理。缩放比较中出现固定倍数的年龄壳时，可用固定有限个 (8) 覆盖。

合计所有正规前缀后，该**实际低余量层**的绝对累计至多 \(C\sum_n\sqrt{\mathcal E_n}\)。它可并入 (7) 的有限极限误差，使用原四次消费者和实际出生历史。此处费用来自物理角向梯度的既有可积性，原有符号式中的 \(D_4\) 仍按原定义扣一次。若原初始环量上界 \(\Gamma_*\) 有限，未付的该帽超额还满足 \(F^2>L_n(s)\)，因此 \(r<(\Gamma_*^2/L_n(s))^{1/4}\)。高余量层和未作这次分部积分的原分支仍进入 (6) 的实际净功。此前固定出生裁剪可用正向能量控制，本节扩展到随实际接收变化的连续余量，并直接控制其逐对绝对累计。

## 4. 证据与接续

(1)–(7) 是同一强解上的手工连续推导，采用原论文配对能量与 #403 的解析结论。(8)–(9) 是同一真实伴随在物理测度下的连续估计，适用于已证明连续帽分部积分的选中部分。下一阶段的对象为实际累计亏空的发生、其近轴物理支出的规模，以及原未付高余量的带符号贡献。现有 Leray 界容许尺度化支出以幂次增长，因为 \(\ell_m\) 几何衰减。例如标量日程 \(p(\tau)=\alpha\log(1+\tau)\)、\(\alpha>1/2\) 的 (1) 左边为 \(O(1+m)\)，取 \(D_m\) 与 \(\nu\ell_m\sqrt{1+m}\) 同阶可使该预算有限。此处仅检验不等式，尚无 NS 历史实现或排除这样的日程。

连续推导经会话内交叉复核，尚无新 Lean 或外部独立复核。在线 BRK 的状态、契约和前沿读取均返回 429，本次证据以已合并的公开数学原稿为基准。下一项检验原有符号余量能否给出足以触发 (2) 的同父窗口，或给 (6)–(7) 一个小于必要净功的实际全尾上界。原 Ξ 的 \(P_c/256+C\)、续解桥与同族 Hall 开放。
