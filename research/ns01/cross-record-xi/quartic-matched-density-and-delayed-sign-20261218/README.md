# 新生涡量对产生它的高旋流做什么功

2026-12-18，NS-01。基准 a9687cb58ee901210565ab8ffc90792ef478341b。沿用 [#423](../quartic-recent-inward-production-20261218/README.md) 的全空间、无外力、黏性一、有限能量、光滑轴对称 NS 父解，初值属 \(H^m,\ m\ge3\)。在非零旋流分支上固定正规截点 \(a\)，考察至 \(T<T_*\) 的完整报告。仍检验 [#421 式 (14)](../quartic-outward-off-ring-signed-work-20261217/README.md) 中通过原时序门且 \(R_v\ge2\rho\) 的上界余项 \(R_\lambda\)。\(\ell_0=\sqrt{T_*-a},\ S=\log((T_*-a)/(T_*-T))\)。关于首次奇异的结论都以 \(T_*\) 是有限首次奇异时刻为前件。[原四次净功判据](https://arxiv.org/html/2610.24142v1#S6)

在物理测度中选取一个截断能量，可以使涡量的源密度和它所作用的高旋流密度完全相同，同时精确读回两次接收共同见到的轴向梯度。匹配后的源在零滞后处抑制向内功。经过有限时长，符号可以反转。式 (4)–(6) 给出固定剖面比较中反转所需的轴向相位关系。沿真实旋流方程同时推进源与接收，式 (11) 则指出同一条解上必须有哪些项合起来压过初生的抑制作用。另有有限正规 NS 解，使同一新生标签在一处产生向外漂移，同时对当时的高旋流做净向内功。[两个符号见证及其适用范围](sign-examples.md)

## 1. 使源密度匹配，保留实际接收的梯度

取 \(d\mu=r\,dr\,dz,\ F=u^\theta/r,\ U=u^r/r,\ G=\omega^\theta/r\)，\(b=(u^r,u^z)\) 对 \(d\mu\) 无散。令 \(A=-(\partial_{rr}+3r^{-1}\partial_r+\partial_{zz})\)，\(U[g]=-\partial_z A^{-1}g\) 用轴正则的衰减 Hodge 分支。对较晚接收所在的第 \(n\) 块，记 \(k=\sqrt{L_n}>0,\ Q=(F^2-k^2)_+,\ \psi=(|F|-k)_+\)。\(q_n\) 是原涡量纪录的首次到达时刻，\(g_n\) 是 \(q_n\) 后以零初值、同一 \(b\) 和源 \(\partial_z Q\) 生成的标签，此前置零。[源标签与其余场的估计](../../paired-production-review-20261214/renewal.md)

对 \(x=|F|\)，取
\[
 \Phi_k(x)=
 \begin{cases}
 0,&x\le k,\\
 (x^2-k^2)/2-k^2\log(x/k),&x>k .
 \end{cases}
\]
它在阈值处一阶连续。\(x\Phi'_k(x)=Q\)，高于阈值时 \(\Phi''_k=1+k^2/x^2\in[1,2]\)，故 \(\psi^2/2\le\Phi_k(x)\le\psi^2\)。写 \(Y=\int\Phi_k(|F|)d\mu\) 和
\[
 D_\Phi=\int_{|F|>k}(1+k^2/F^2)|\nabla F|^2d\mu
             +2\int\Phi_k(|F(t,0,z)|)dz,\qquad
 Z^z=\int_{|F|>k}|F_z|^2d\mu.
\]
用原旋流方程 \((\partial_t+b\cdot\nabla+A)F=-2UF\) 得
\[
 Y'+D_\Phi=p,\qquad p(t)=-2\langle U(t),Q(t)\rangle_\mu,\qquad
 0\le Z^z\le D_\Phi .                                                \tag{1}
\]
轴端系数来自物理拉普拉斯以外的 \(2r^{-1}\partial_r\)。在正规紧前缀可作凸逼近和空间截断，等高集的弱梯度为零。径向 NS-154 的匹配能量用于 \(r^2dr\,dz\)。这里使用 \(r\,dr\,dz\) 的反应项和轴端迹，并将原来的 \(Z^z\) 单独保留。[原有匹配能量及测度](../../radial-stretch/NS-154-matched-threshold-memory-20261129.md)

令 \(K=K_b(v)\cap K_b(u),\ v<u,\ u\in I_n\) 为原实际共同出生时段。对 (1) 在 \(Y>0\) 的分支上取总率 \(D_\Phi/Y\) 及标记率 \(Z^z/Y\)，跨零传播置零。按照 #423 式 (2)–(5) 用这两个率重新计算 \(H^\Phi_{n,K}\)，包含同一折线时间权重 \(\theta_{d_n}\)。读回的是原来完整的 \(\int_K Z^zdt\)。这里 \(Y\le\int_{|F|>k}F^2d\mu\)，且 \(D_\Phi/Y\ge c\,\mu(|F|>k)^{-2/3}\) 仍由物理三维 Sobolev 给出。沿用 \(M_n(T)=\int_a^T\int_{|F|>k}F^2\)，取 \(d_n=C_*(1+n)^{3/5}(M_n(T)/L_n)^{2/5}\)，将固定 \(C_*\) 取到适合上述常数。晚块逐对有精确式
\[
 \int_K Z^zdt=E_{n,K}+\int_a^v H^\Phi_{n,K}(t)p(t)dt,\quad
 0\le\ell_0 E_{n,K}\le C e^{-n},\quad 0\le H^\Phi_{n,K}\le1 .      \tag{2}
\]
入口在每个出生前的 \([s-2d_n,s-d_n]\) 平均。\(M_n=0\) 时该项为零。这里更换了计算梯度的能量恒等式及相应的时间权重。原接收 \(B_T\)、其余出生资格、\(j_A,\beta\) 和原四次负项均按既定定义使用。式 (2) 消去了此前需要单独估计的 \(U k\psi\) 修正项。[原接收与完整前缀判据](../quartic-last-reception-overlap-20261218/README.md)

## 2. 固定当前剖面持续一段时间时的精确符号

在正规时刻 \(t\) 取 \(Q=Q(t)\)。用同一个剖面在自由黏性传播中持续供给时长 \(d>0\)，零初始标签的径向 Hodge 读数为
\[
 T_d Q=-\partial_{zz} A^{-2}(1-e^{-dA})Q .
\]
这是稍后从真实解中加减的显式比较量。取轴向单位化 Fourier 变换，频率为 \(\xi\)。在四维径向自然测度 \(r^3dr\) 下写 \(B=-\partial_{rr}-3r^{-1}\partial_r\)。每个频率的径向算子为
\[
 T_{\xi,d}=\xi^2\int_0^\infty \min(s,d)e^{-s\xi^2}e^{-sB}ds,\qquad
 m_d(\xi)=(1-e^{-d\xi^2})/\xi^2 .                                  \tag{3}
\]
在 \(\xi=0\) 取算子为零、范数包络 \(m_d(0)=d\)。由谱演算，\(T_{\xi,d}\) 自伴非负，且其相对于 \(\rho^3d\rho\) 的径向积分核 \(K_{\xi,d}(r,\rho)\) 对称非负。此核对应四维热核的球面积分，归一化为热传播保持常数。

设 \(f_\xi(r)=\widehat Q(r,\xi)\)。仍按原物理测度配对，得到
\[
 \begin{split}
 \langle T_dQ,Q\rangle_\mu &= P_d(Q)+G_d(Q),\\
 P_d &=\int \langle f_\xi/r,T_{\xi,d}(f_\xi/r)\rangle_{r^3 dr}d\xi\ge0,\\
 G_d &=\tfrac12\int K_{\xi,d}(r,\rho)(r-\rho)^2
             \operatorname{Re}(\overline{f_\xi(r)}f_\xi(\rho))
                         \,rdr\,\rho d\rho\,d\xi .                    \tag{4}
 \end{split}
\]
事实上，交换 \(r,\rho\) 后，原配对在 \(rdr\,\rho d\rho\) 上的系数为 \((r^2+\rho^2)/2\)。扣去 \(P_d\) 的 \(r\rho\) 正好留下平方差的一半。此法允许 \(Q\) 在轴上取非零值，只需 \(Q/r\in L^2(r^3dr\,dz)\)。各项可先对截断函数计算，再由下式和 \(\|T_{\xi,d}\|_{L^2(rdr)\to L^2(rdr)}\le m_d(\xi)\) 取极限。后一界由 (3) 和四维径向热在 \(rdr\) 中的收缩给出，其能量损失为 \(\int|u_r|^2rdr+|u(0)|^2\)。

令 \(O_d\) 为 (4) 最后一行将实部换成其负部后的非负积分，\(G_d\ge-O_d\)。因此只有不同半径在同一轴向频率上的相位差使实部为负时，才会抵消 \(P_d\)。有如下无需相位输入的另一上界，
\[
 O_d\le\frac{16}{e}\int m_d(\xi)
       \min\left(\tfrac18,\frac{2}{r^2\xi^2}\right)|f_\xi(r)|^2 r\,dr\,d\xi
 \le C\int_0^\infty \min(\sqrt d,d/r)
                  \left(\int_{\mathbb R} Q(r,z)dz\right)^2 r\,dr . \tag{5}
\]
证明使用 \(2|f_\xi(r)f_\xi(\rho)|\le |f_\xi(r)|^2+|f_\xi(\rho)|^2\)。若 \(p_s(x-y)\) 为四维热核，则 \((r-\rho)^2p_s(x-y)\le(32/e)s\,p_{2s}(x-y)\)。对 \(|y|^{-2}\) 积分后右端为 \((32/e)s(1-e^{-r^2/(8s)})/r^2\)，因为四维 Newton 核是热核从零到无穷的积分。此式至多为 \((32/e)\min(s/r^2,1/8)\)。在 (3) 的时间权下，\(s\) 的平均为 \(2/\xi^2-d/(e^{d\xi^2}-1)\le2/\xi^2\)。这些估计给第一个不等式。由 \(|f_\xi(r)|\le(2\pi)^{-1/2}\int Q(r,z)dz\) 和 \(m_d\le\min(d,\xi^{-2})\)，对 \(\xi\) 积分得第二个。若半径切片的相位处处相容，即实部均非负，则所有时长 \(d\) 有
\[
 -2\langle T_d Q,Q\rangle_\mu\le0 .
 \qquad\text{一般情形至多为 }\,2O_d-2P_d .                           \tag{6}
\]
式 (5) 对 \(r|\xi|\gg1\) 的部分给平方衰减。\(O_d\) 是绝对上界，只有它与 \(P_d\) 在同一读数中的差才决定可剩的向内功。

## 3. 在同一父解上补回真实输运和旋流变化

固定 \(t>q_n\)，任选 \(s_0=t-d\in[q_n,t)\)。\(S_b\) 表示真实漂移下 \(A\) 方程的传播。可选有界可测轴向速度 \(c(s)\) 来跟随剖面平移，取 \(c=0\) 总可行。令 \(\mathcal T_s h(r,z)=h(r,z+\int_s^t c(\tau)d\tau)\)，并置
\[
 Q^c_s=\mathcal T_s Q(t),\qquad
 y_s=\mathcal T_s\int_0^{s-s_0}e^{-\tau A}\partial_z Q(t)d\tau,\qquad
 V_s=(Q(s)-Q_s^c)e_z-(b(s)-c(s)e_z)y_s .
\]
在 \([s_0,t]\) 上定义 \(e_s=g_n(s)-S_b(s,s_0)g_n(s_0)-y_s\)。它零初生，满足
\[
 (\partial_s+b\cdot\nabla+A)e_s=\operatorname{div}_\mu V_s,\qquad
 \|e_t\|_{2,\mu}\le\left(\int_{s_0}^t\|V_s\|_{2,\mu}^2ds\right)^{1/2}
 =:\mathcal R(t,d,c).                                                \tag{7}
\]
这里 \(\operatorname{div}_\mu(v_r,v_z)=r^{-1}\partial_r(rv_r)+\partial_z v_z\)。物理无散保证右端保持真实输运的符号。以 \(e_s\) 测试，用 Young 吸收一半梯度即得上界。它保留源形变化与相对漂移在同一向量中的交叉，整段刚性轴向平移可由 \(c\) 吸收。[物理空间 Hodge 估计](../xi-joint-shear-and-quartic-origin-cut-20261209/README.md)

令 \(g_{\rm rest}=G(t)-g_n(t)+S_b(t,s_0)g_n(s_0)\)，\(p_{\rm rest}=-2\langle U[g_{\rm rest}],Q(t)\rangle_\mu\)。\(U[y_t]=T_d Q(t)\)，故 (1) 的完整净生产精确等于
\[
 p(t)=p_{\rm rest}-2P_d-2G_d-2\langle U[e_t],Q(t)\rangle_\mu .     \tag{8}
\]
物理 Hodge 界 \(\|U[e_t]\|_6\le C_H\|e_t\|_2\) 与 (6) 给
\[
 p(t)\le p_{\rm rest}+2\{O_d+C_H\|Q(t)\|_{6/5}\mathcal R(t,d,c)-P_d\}. \tag{9}
\]
特别地，若大括号非正，最近这段真实高幅源对匹配密度的净向内功至多为零。取 \(s_0=q_n\) 时这直接检验整个新生标签。取更晚入口时，其前已形成的涡量按真实漂移接续在 \(p_{\rm rest}\) 中。\(G-g_n\) 的 \(L^2_\mu\) 由 #414 控制到 \(C\sqrt{\epsilon_n}h_n^{-3/4}\)，其有符号作用继续保留。

出生瞬间可直接检验符号。固定正规 \(t\) 与 \(k\)，令 \(d\downarrow0\) 且 \(c=0\)。时间上 \(Q\) 在该紧前缀是 \(L^2_\mu\) Lipschitz 的，\(\|y_s\|_2\le (s-s_0)\|\partial_z Q(t)\|_2\)，因此 \(\mathcal R=O_t(d^{3/2})\)。物理 \(L^2\) 中自由热强连续，最近 \(d\) 内新生标签的向内功除以 \(d\) 收敛到
\[
 -2\langle A^{-1}\partial_z Q,\partial_z Q\rangle_\mu
 =-2\left(\|\nabla A^{-1}\partial_z Q\|_2^2+
                 \|(A^{-1}\partial_z Q)(0,\cdot)\|_{L^2(dz)}^2\right).
\]
轴端来自对 \(A\) 的物理测度分部积分。阈值截断可用强 \(L^2\) 逼近，衰减 Hodge 势可从紧支撑光滑数据取极限。只要 \(\partial_z Q\ne0\)，在该固定时刻已有一段短时长使最近新生部分严格抑制向内功。这个时长可依父解和时刻。已有文献讨论不同旋流消费者的瞬时符号。[临界压缩与源响应](https://arxiv.org/html/2604.21213v3#S6) · [四次读数的正出生斜率](https://arxiv.org/html/2610.24142v1#A1)

## 4. 原前缀的检验与实质进展

沿用 #423 的 \(d\omega_T=2\mathbf1_{v<u}\alpha(v)\alpha(u)dv\,du,\ \alpha=\mathbf1_{B_T}\beta_vj_A(v),\ P_T=\int_{B_T}j_A,\ D_T=1+S+P_T\)。在 (2) 的晚块，对 \(t>q_n\) 取任意可测的上述比较时长及轴向平移，也可全取 \(d=t-q_n,c=0\)。写 \(C_n(t)\) 为 (9) 的右端，\(t\le q_n\) 时直接取 (1) 的 \(p(t)\)。对 (2) 适用的晚块接收对积分，有
\[
 R_\lambda(T_i)\ge\delta S(T_i),\quad T_i\uparrow T_*,\quad\delta>0
 \quad\Longrightarrow\quad
 \frac{\ell_0}{D_{T_i}^2}\int d\omega_{T_i}\int_a^v H^\Phi_{n,K}(t)C_n(t)dt
                  \longrightarrow+\infty .                         \tag{10}
\]
若右侧归一化量有统一上界，该列上 \(R_\lambda=o(S)\)。证明是将 (2) 在所有实际接收对上合计，固定早块给有界项，\(E_{n,K}\) 按 #423 (6) 处理，再用 #422 (8) 对原余项的 Cauchy 界。没有根据一处向外读数给整个高旋流预设符号。式 (2) 的时间权重允许依赖这份完整报告。

## 5. 真实旋流共同演化时，反号要压过多大的抑制量

还有一种直接利用 \(F\) 方程的比较。仍取 \(q_n\le s_0<t\)，\(d=t-s_0\)，记 \(w(t)=g_n(t)-S_b(t,s_0)g_n(s_0)\) 为仅在 \([s_0,t]\) 内出生的那部分。用物理内积取伴随，
\[
 \chi(s)=S_b(t,s)^* U^*Q(t),\qquad
 I(Q)=\langle A^{-1}\partial_zQ,\partial_z Q\rangle_\mu\ge0 .
\]
其中 \(U^*\) 是映射 \(g\mapsto U[g]\) 的伴随，已知 \(U^*Q(t)\in L^2_\mu\)。有一条对每个时长都精确的同父恒等式
\[
 -2\langle U[w(t)],Q(t)\rangle_\mu=-2d I(Q(t))+2\mathcal J(s_0,t).
                                                                    \tag{11}
\]
为定义 \(\mathcal J\)，置 \(x=F^2\)，用光滑凸函数 \(\beta_\varepsilon(x)\) 从下方逼近 \((x-k^2)_+\)。可令其导数在 \(x\le k^2\) 为零，单调升至一，在 \(x\ge k^2+\varepsilon\) 等于一。写 \(Q_\varepsilon=\beta_\varepsilon(x)\)，令
\[
 \begin{split}
 H_\varepsilon={}&Q_\varepsilon\,\partial_z b
   +\left[4U F^2\beta_\varepsilon'(x)
       +2\beta_\varepsilon'(x)|\nabla F|^2
       +\beta_\varepsilon''(x)|\nabla(F^2)|^2\right]e_z,\\
 \mathcal J(s_0,t)={}&
 \lim_{\varepsilon\downarrow0}\int_{s_0}^t(s-s_0)
                      \langle H_\varepsilon(s),\nabla\chi(s)\rangle_\mu\,ds .
 \end{split}
\]
这笔有符号的数包括漂移沿轴向的变化、应变对高旋流的作用、高于阈值的梯度耗散，以及截断在阈值处产生的耗散。后两项在源方程中的耗散密度非负，与 \(\partial_z\chi\) 配对时仍要保留其符号。

证明写 \(L_b=\partial_s+b\cdot\nabla+A,\ W_\varepsilon=L_b Q_\varepsilon\)。由 \(L_bF=-2UF\) 及扩散链式法则，\(W_\varepsilon\) 是 \(H_\varepsilon\) 中方括号的负值。设 \(L_bw_\varepsilon=\partial_z Q_\varepsilon,\ w_\varepsilon(s_0)=0\)。因 \(A\) 与 \(\partial_z\) 对易，\(\operatorname{div}_\mu(\partial_z b)=0\)，有
\[
 L_b\{w_\varepsilon-(s-s_0)\partial_z Q_\varepsilon\}
   =(s-s_0)[(\partial_z b)\cdot\nabla Q_\varepsilon-\partial_z W_\varepsilon]
   =(s-s_0)\operatorname{div}_\mu H_\varepsilon.
\]
初值为零。向 \(t\) 传播，以 \(U^*Q(t)\) 测试，散度分部积分给上式中 \(\mathcal J\) 的正号。\(\nabla\chi\in L^2(ds\,d\mu)\) 亦可由 (7) 的零初值散度强迫估计对偶定义。正规紧前缀上固定 \(\varepsilon>0\) 的各通量属 \(L^2(ds\,d\mu)\)。\(w_\varepsilon(t)\to w(t)\) 由同一估计和 \(Q_\varepsilon\to Q\) 给出，\(\partial_zQ_\varepsilon(t)\to\partial_zQ(t)\) 由阈值链式法则与支配收敛给出。这就证明 (11)、极限存在及它与逼近方式无关。前三项的通量有强 \(L^2\) 极限。第四项按上述极限读取，无须假设阈值面光滑或取伴随梯度在该面上的点值。

式 (11) 给出可由有限真实例子检验的门槛。最近源对它自己的高旋流有严格向内功，当且仅当 \(\mathcal J(s_0,t)>d I(Q(t))\)。若某段比较中密度随相同线性扩散与漂移演化，且漂移与 \(\partial_z\) 对易，则两项偏差 \(L_bQ\) 与 \((\partial_z b)\cdot\nabla Q\) 都为零，任意时长均只有 \(-2dI(Q(t))\)。§2 的持续定形供给一般有 \(L_bQ\ne0\)。在真实解上，式 (10) 的 \(C_n\) 还可直接取 \(p_{\rm rest}+2(\mathcal J-dI)\)。这种读法保留剪切、应变和两类耗散之间的抵消。重叠时间窗可以共用同一段历史。

**实质进展。** 消除了阈值密度不匹配，排除了一种过强的普适阻尼假设，并把真实反号的门槛 (11) 写成同一父解上可追踪的量。严格低于 \(1/8\) 仍缺 (10) 的全前缀上界及其余分支的原有符号界。\(R_v<2\rho\)、原振幅门外、Ξ 支付、续解桥和同族 Hall 继续开放。下一步在满足 #423 (11) 的实际短坏壳上，对共同出生的接收先合计伴随权重，再估本稿 (11) 中高旋流及阈值耗散与轴向伴随梯度的配对，同时带回剪切、应变、旧源和 \(-dI\)。要检验的是重复反号能否在原耗散扣除后留下正线性净功。[两个符号见证](sign-examples.md) · [核验记录](verification.md)
