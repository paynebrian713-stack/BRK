# 共同接收之前，高旋流需要多近的向内补给

2026-12-18，NS-01，基准 9cc69f5002d48438924fa9b9245ad5e63d1acffb。固定全空间、无外力、黏性一、有限能量的光滑轴对称 NS 强解，初值属 \(H^k,\ k\ge3\)。沿用正规截点 \(a\)、非零旋流、候选有限首次奇异时刻 \(T_*\) 和完整报告 \(a<T<T_*\)。本稿检验 [#421 式 (14)](../quartic-outward-off-ring-signed-work-20261217/README.md) 中已经通过时序门、扩散终点半径至少两倍于实际接收环半径的上界余项 \(R_\lambda\)。所有时间、应变、接收与耗散均属于同一父解。[原四次判据与因果读数，Shahmurov v1 §6](https://arxiv.org/html/2610.24142v1#S6)

对两次超额接收，直接取它们实际坏壳的交集。对第 \(n\) 个接收块，我们给出从真实高旋流质量可算的时间 \(d_n\to0\)。共同出生以前超过 \(2d_n\) 的历史，在式 (6) 的总额中只留下每对接收至多 \(C e^{-n}/\ell_0\) 的入口余量。如果原余项沿报告列线性增长，发生在这些共同出生前 \(2d_n\) 内的净向内生产必须满足式 (8) 的发散条件。短滞后坏壳另外需要首次涡量纪录之后实际新生的涡量。下面分别核算这两个要求。

## 1. 实际接收和入口旋流可以读出多少

记 \(d\mu=r\,dr\,dz,\ F=u^\theta/r,\ J=-F_z,\ G=\omega^\theta/r,\ U=u^r/r\)。令 \(\ell_0=\sqrt{T_*-a},\ h_n=\ell_0^2 4^{-n},\ t_n=T_*-h_n,\ I_n=[t_n,t_{n+1})\)，\(S=\log((T_*-a)/(T_*-T))\)。沿用 [#414](../../paired-production-review-20261214/renewal.md) 的 \(\epsilon_n\ge1/(1+n),\ \epsilon_n\to0,\ L_n=\epsilon_n^{-1/2}h_n^{-3/2},\ k_n=\sqrt{L_n}\)。\(q_n\) 是涡量生产纪录 \(W_G\) 首次达到 \(4\epsilon_n h_n^{-3/2}\) 的时刻，开门时间 \(l_n=\bar q_n\ge q_n\)。充分晚的 \(n\) 有 \(q_n\to T_*\) 及 \(\int_{q_n}^{T_*}\|F\|_2^2dt\le\ell_0\epsilon_n^2\)。

固定 \(0<\eta,\lambda<1\)。按 [#422 式 (6)–(9)](../quartic-last-reception-overlap-20261218/README.md) 取超额接收集 \(B_T=\{v:\beta_v\mathsf V_*(v;T)>\lambda\}\)，\(P_T=\int_{B_T}j_A(v)dv,\ \alpha(v)=\mathbf1_{B_T}\beta_v j_A(v)\)。早接收权为零。出生资格仍由全体原接收计算。对 \(v<u\le T,\ u\in I_n\)，记 \(K=K_b(v)\cap K_b(u)\subset[l_n,v]\)。空集的贡献为零。下文总对全部接收对积分，因而包括少数重块及分散在多块的质量。记
\[
 X_n=\tfrac12\int (|F|-k_n)_+^2d\mu,\quad
 Z_n^z=\int_{\{|F|>k_n\}}|F_z|^2d\mu,\quad
 Z_n^r=\int|\partial_r(|F|-k_n)_+|^2d\mu+
        \int (|F(t,0,z)|-k_n)_+^2dz .
\]
用 \(p_n(t)=-2\int U|F|(|F|-k_n)_+d\mu\) 表示有符号净生产，向内取正。原旋流方程给出 \(X_n'+Z_n^z+Z_n^r=p_n\)。[物理测度下的旋流平衡](../quartic-last-reception-overlap-20261218/README.md)

在 \(X_n>0\) 的各个时间连通分支上令 \(b_z=Z_n^z/X_n,\ b=(Z_n^z+Z_n^r)/X_n\)。若 \(x\le s\) 属于同一正分支，写 \(E_n(x,s)=\exp(-\int_x^s b(t)dt)\)，跨过 \(X_n=0\) 时置零。在零集上两种率均置零。正规紧前缀上 \(X_n\) 绝对连续，\(Z_n^z,Z_n^r,p_n\) 可积。在正分支内部 \(b\) 局部可积，变化常数公式给
\[
 X_n(s)=E_n(x,s)X_n(x)+\int_x^s E_n(t,s)p_n(t)dt .
\]
若中间经过零点，自含 \(s\) 的正分支左端取极限，初值项趋零，积分由 \(|p_n|\) 支配。零切片上正部及其弱梯度为零。这也给跨零点的公式。对任意可测出生时段 \(K\) 定义
\[
 H_{n,K}(x)=\int_{s\in K,\ s\ge x} b_z(s)E_n(x,s)\,ds,\qquad 0\le H_{n,K}(x)\le1.
\]
上界来自 \(-\partial_s E_n=bE_n\) 及 \(b_z\le b\)，跨任意多次开关均只积分同一个率。乘 \(b_z(s)\mathbf1_K(s)\) 并换序得
\[
 \int_K Z_n^z ds
 = X_n(q_n)H_{n,K}(q_n)+\int_{q_n}^{v}p_n(t)H_{n,K}(t)dt.       \tag{1}
\]
这是对每个真实交集的精确分账。\(H_{n,K}\) 同时包含径向梯度与轴端损失对轴向读数的影响。接收间的空档也经历真实扩散。其定义只描述截断旋流的能量平衡。

## 2. 黏性给高旋流的继承时间

记 \(A_n(t)=\mu\{|F(t)|>k_n\}\)，\(M_n(T)=\int_a^T\int_{\{|F|>k_n\}}F^2d\mu dt\)。在 \(X_n>0\) 上，把 \(\psi=(|F|-k_n)_+\) 看成物理三维轴对称函数。由 Hölder 和 \(\|\psi\|_6\le C\|\nabla\psi\|_2\) 得 \(2X_n\le C A_n^{2/3}(Z_n^z+Z_n^r)\)。因此 \(b\ge c A_n^{-2/3}\)。在 \([x,s]\) 上使用 \(\int A_n\le L_n^{-1}\int_x^s\int_{|F|>k_n}F^2\) 和 Hölder，得到
\[
 E_n(x,s)\le
 \exp\!\left[-c\,\frac{(s-x)^{5/3}L_n^{2/3}}
 {(\int_x^s\int_{\{|F|>k_n\}} F^2\,d\mu dt)^{2/3}}\right]
 \le e^{-c((s-x)/\tau_n)^{5/3}},\qquad
 \tau_n=(M_n(T)/L_n)^{2/5}.                                      \tag{2}
\]
具体地，\(\int_x^s A_n^{-2/3}\ge(s-x)^{5/3}/(\int_x^s A_n)^{2/3}\)。跨零时左侧传播因子为零。若 \(M_n(T)=0\)，整块无这种梯度。由 (2) 和积分因子的乘法，\(H_{n,K\cap[x+d,v]}(x)\le e^{-c(d/\tau_n)^{5/3}}\) 对每个 \(d>0\) 成立。[三维 Sobolev 不等式，定理 2.29](https://www.math.ucdavis.edu/~hunter/m218a_09/Lp_and_Sobolev_notes.pdf#page=23)

特别地，令 \(w_K=\operatorname{ess\,inf}K-q_n\)，空集按零贡献。写 \(\sigma_n=\int_{q_n-h_n}^{q_n}\|U_-\|_\infty dt=O(\sqrt{\epsilon_n})\)。将 [#422 式 (13)](../quartic-last-reception-overlap-20261218/README.md) 的入口估计与 (2) 在 \(q_n\) 后的旋流尾相乘，可直接给一次接收对中此前已经存在的那份高旋流定价，
\[
 X_n(q_n)H_{n,K}(q_n)\le
 \frac{e^{4\sigma_n}}{2h_n}
 \int_{q_n-h_n}^{q_n}\!\int (|F|-e^{-2\sigma_n}k_n)_+^2d\mu dt
 \ \exp\!\left[-c\left(\frac{w_K}{(\ell_0\epsilon_n^2/L_n)^{2/5}}\right)^{5/3}\right] .
\]
等待时间为零时，旧入口仍可供给这对接收。所有不相邻的壳共同使用右边的一份入口。

只估 \(X_n(q_n)\) 会漏掉从 \(q_n\) 到共同出生之间可能很大的生产。为包括这段历史，对每个 \(s\in K\) 将变化常数公式的入口 \(x\) 在 \([s-2d,s-d]\) 上作均匀平均。下式先假定 \(s-2d\ge a\)。设 \(\theta_d(y)=1\) 于 \(0\le y\le d\)，在 \([d,2d]\) 从一线性降到零，区间外为零。定义
\[
 H^d_{n,K}(t)=\int_{s\in K,\ s\ge t}\theta_d(s-t)b_z(s)E_n(t,s)ds .
\]
它属于 \([0,1]\)，仅在其后 \(2d\) 内有共同出生时可能为正。再作换序可得
\[
 \begin{split}
 \int_K Z_n^z ds &= B_{n,K,d}+\int_a^v p_n(t) H^d_{n,K}(t)dt,\\
 B_{n,K,d}
 &=\frac1d\int_a^v X_n(x)\!\int_{K\cap[x+d,x+2d]}b_z(s)E_n(x,s)\,ds\,dx,\\
 0\le B_{n,K,d}&\le \frac{M_n(T)}{2d}e^{-c(d/\tau_n)^{5/3}} .       \tag{3}
 \end{split}
\]
最后一步用 \(X_n\le\frac12\int_{|F|>k_n}F^2d\mu\)。式 (3) 对有符号 \(p_n\) 成立，因为两种符号的换序均由 \(H^d\le1\) 和正规前缀的可积性保证。入口时刻 \(x\) 上真实存在的全部高旋流进入第一项。在 \(q_n\) 之后先增强再消退的历史，按切片中已经发生的抵消结算。

取固定充分大的无量纲常数 \(C_*\)，令
\[
 d_n=C_*(1+n)^{3/5}(M_n(T)/L_n)^{2/5}.                            \tag{4}
\]
原物理动能给 \(M_n(T)\le\int_a^{T_*}\|F\|_2^2dt<\infty\)。因此 \(d_n\to0\) 对报告一致，充分晚的块有 \(q_n-2d_n\ge a\)。由 (3) 对每个接收对得到
\[
 \ell_0 B_{n,K,d_n}\le C e^{-n}.                                  \tag{5}
\]
事实上 \(M_n/d_n=C_*^{-1}M_n^{3/5}L_n^{2/5}(1+n)^{-3/5}\)，而 \(L_n^{2/5}\le\ell_0^{-6/5}4^{3n/5}(1+n)^{1/5}\)。选 \(cC_*^{5/3}>1+(3/5)\log4\) 即可。常数 \(C\) 可依固定父解和截点。式 (4) 的物理时间趋零，但原能量估计允许它覆盖很多个接收块长度 \(h_n\)。

若只取 \(K\) 中 \(s\ge q_n+2d_n^+\) 的时刻，可以用
\[
 d_n^+=C_*(1+n)^{3/5}(\ell_0\epsilon_n^2/L_n)^{2/5}
       =C_*(1+n)^{3/5}\ell_0^{2/5}\epsilon_n h_n^{3/5}.
\]
此时平均的入口全部晚于 \(q_n\)，(2)–(5) 只需 \(\int_{q_n}^{T_*}\|F\|_2^2\le\ell_0\epsilon_n^2\)。对这部分，除 (5) 的入口余量外，账上全部净生产发生在 \(q_n\) 之后。对更早的共同出生，(3)–(4) 只允许 \(q_n\) 以前至多 \(2d_n\) 的净生产参与。该分法允许两部分为空。

## 3. 放回全报告的同父上界

用 \(d\omega_T=2\alpha(v)\alpha(u)\mathbf1_{\{a<v<u<T\}}dv\,du\)。其总质量至多 \((c_0P_T)^2\)，\(c_0=4/(25\sqrt5)\)。记 \(\mathfrak M_{\rm pair}=\int d\omega_T\int_K Z_n^z ds\)。原轴向梯度、两次坏壳、高振幅门和报告的选取都与 #422 (7) 相同。对式 (4) 可用的所有晚块定义
\[
 N(T)=\int d\omega_T\int_a^v p_n(t)H^{d_n}_{n,K}(t)\,dt .
\]
令 \(D_T=1+S(T)+P_T\)。对 \(T\uparrow T_*\)，
\[
 0\le \frac{\ell_0(\mathfrak M_{\rm pair}-N(T))}{D_T^2}
        \longrightarrow0.                                         \tag{6}
\]
遗漏的固定早块在正规紧前缀内，其梯度、接收总质量均有界，对 #418 参数的一致性见 #422 (8)。给定任意固定 \(N_0\)，(5) 对其后的块至多贡献 \(C e^{-N_0}P_T^2/\ell_0\)。先令 \(T\uparrow T_*\)，再令 \(N_0\to\infty\) 即得 (6)，无需假设收款集中在某些块。

还可将剩余条件写成只含 \(F,U\) 和实际接收门的上界。令 \(g(t,K)\) 为从 \(t\) 到其后 \(K\) 的本质等待时间，即 \(\operatorname{ess\,inf}(K\cap(t,v))-t\)，空集取无穷。由 (2) 和 \(H\le1\)，
\[
 N(T)\ \le\ N_+(T):=\int d\omega_T\int_a^v
       [p_n(t)]_+\ \theta_{d_n}(g(t,K))e^{-c(g(t,K)/\tau_n)^{5/3}}\,dt . \tag{7}
\]
只在与 \(N(T)\) 相同的晚块求积，空集给零。真实净生产 \(p_n(t)\) 先在空间扣除同高度的向外应变，再对时间取正部。式 (6) 中的 \(N(T)\) 另保有跨时刻的符号抵消。(7) 所需的梯度信息只进入原接收和出生门的既有定义，净生产的被积函数无需另算 \(F_z^2\)。

合并 #422 (8)–(9)，得到对原余项的检验。对固定 \(\delta>0\)，
\[
 \boxed{\quad R_\lambda(T_i)\ge\delta S(T_i),\ T_i\uparrow T_*
 \quad\Longrightarrow\quad
 \ell_0 N(T_i)/D_{T_i}^2\longrightarrow\infty .\quad}              \tag{8}
\]
若 \(\ell_0 N_+(T_i)/D_{T_i}^2=O(1)\)，则同列 \(R_\lambda=o(S)\)。例如，从某块起每对实际接收的 (7) 内层积分都至多 \(C/\ell_0\)，就足以控制这个余项。式 (7) 也允许个别接收对超过此界，由加权平均控制。所估的 \(R_\lambda\) 是原角向份额后的上界余项。式 (6) 中用截断能量方程核算轴向梯度，全式接回 #421 (14) 时仍只扣原来的一份四次耗散。

## 4. 近距离坏壳需要首次纪录之后的新涡量

还有一个直接作用于实际 \(K_b\) 的限制。对任一接收 \(v\)、\(s\in I_m\cap K_b(v)\)，令 \(D/2<v-s\le D\)，\(j=j_A(v)>0\)，\(u_v(t)=T_1(t,v)|\Phi_v|\)。沿用 #421 (7)–(10) 的 \(J'\)，其长至多 \(D\)。当 \(Dj>1\)，其中 \(v-t\ge D/4\)。对任意同父涡量标签 \(g\)，有
\[
 \frac{D^{1/4}}{\sqrt j}\|U[g]\,u_v\|_{L^2(J'\times d\mu)}
 \le C D^{1/4}\min(1,(Dj)^{-1/2})
                      \Big(\int_{J'}\|g(t)\|_2^2 dt\Big)^{1/2}.     \tag{9}
\]
物理 Hodge 核由三维一阶 Riesz 势控制，故 \(\|U[g]\|_6\le C\|g\|_2\)。这也可由 \(\|\nabla(-\Delta)^{-1/2}|g|\|_2\le C\|g\|_2\) 与物理 Sobolev 得到。#421 的弱 \(L^{3/2}\) 终端界和 \(\|\Phi_v\|_\infty\le c_0j\) 给 \(\|\Phi_v\|_3\le C\sqrt j\)，传播在物理 \(L^3\) 收缩。若 \(Dj>1\)，在 \(J'\) 上用同稿的 \(\|u_v\|_2\le C D^{-1/4},\ \|u_v\|_\infty\le C D^{-1}\) 插值得 \(\|u_v\|_3\le C D^{-1/2}\)。空间 Hölder 给出 (9)。[适用于涡量标签的物理核](../xi-joint-shear-and-quartic-origin-cut-20261209/README.md) · [终端范数和传播](../quartic-outward-off-ring-signed-work-20261217/README.md)

坏壳要求 \(D^{1/4}\|(U-\eta/r^2)_+u_v\|_{L^2(J'\times d\mu)}/\sqrt j>e^{\kappa_m}\)。以 \(g=G\) 代入 (9)，得到实际 \(\sup_{J'}\|G\|_2^2\ge c e^{2\kappa_m}D^{-3/2}\max(1,Dj)\)。因 \(D\le2h_m\)，且 \(W_G\) 控制此前的该范数，令 \(k(m)=\lfloor\log_8(e^{\kappa_m}/\sqrt{\epsilon_m})\rfloor\)，则所有充分晚的坏壳都满足 \(v>q_{m+k(m)}\)，其中 \(k(m)\to\infty\)。证明只需比较 \(4\epsilon_{m+k}h_{m+k}^{-3/2}\le4\epsilon_m8^k h_m^{-3/2}\) 与上述下界。这约束接收时刻，对纪录相对出生的先后仍需使用真实历史。

现在固定一对接收，以较晚者决定层 \(n\)。令 \(g_n\) 在 \(q_n\) 前为零，之后以零初值、同一漂移和源 \(\partial_z Q_n\) 演化，其中 \(Q_n=(F^2-L_n)_+\)。[#414 的继承与低帽估计](../../paired-production-review-20261214/renewal.md) 给 \(\sup_t\|G-g_n\|_2^2\le C\epsilon_n h_n^{-3/2}\)。故在这对接收中任一实际坏壳，把
\[
 C\sqrt{\epsilon_n}(D/h_n)^{3/4}\min(1,(Dj)^{-1/2})
                  \le \tfrac12 e^{\kappa_m}                       \tag{10}
\]
作为可检验条件。对 \(D\le M h_n\) 的任意固定 \(M\)，晚块自动满足它。由正部次可加的比较 \((U-\eta/r^2)_+\le |U[G-g_n]|+(U[g_n]-\eta/r^2)_+\)，半数以上的坏壳阈值必须由新生标签的正向漂移达到。再用 (9) 和 \(g_n\) 的真实能量恒等式，存在 \(t\in J'\cap(q_n,v]\)（对较晚接收用其自身时刻替换 \(v\)）使
\[
 -2\int_{q_n}^{t}\int Q_n\,\partial_z g_n\,d\mu ds
 =\|g_n(t)\|_2^2+2\int_{q_n}^{t}
  \big(\|\nabla g_n(s)\|_2^2+\|g_n(s,0,\cdot)\|_{L^2(dz)}^2\big)ds
 \ \ge c e^{2\kappa_m}D^{-3/2}\max(1,Dj).                        \tag{11}
\]
两次接收若都满足 (10)，(11) 对两者使用同一个 \(g_n\)。同一段真实生产可能满足两个下界，其总额仍按实际发生的生产计算。\(g_n\) 是在 \(q_n\) 之后形成的涡量，产生它的旋流可以有更早的起源。

**实质进展。** 式 (3)–(8) 控制了旧高旋流及旧生产对实际共同出生梯度的继承时间。式 (11) 在短坏壳上给出另一项必要的、有符号的物理生产。仍缺 (7) 的同父统一上界，完整净功的严格 \(1/8\) 斜率、\(R_v<2\rho\) 分支、振幅门外、原 Ξ 支付及续解桥等义务继续开放。

下一步可直接检验这两项生产的符号关系。写 \(\psi_n=(|F|-k_n)_+\)，有 \(|F|\psi_n=Q_n-k_n\psi_n\)，且 \(\int_{q_n}^{T_*}\|k_n\psi_n\|_2^2dt\le L_n\ell_0\epsilon_n^2\)。可在原时段内估计 \(U[g_n]\) 与 \(Q_n-k_n\psi_n\) 的配对，同时保留 \(U[G-g_n]\) 的贡献。这个更正项的范数界还要与真实漂移、时间权重相配，才能判断新生涡量向外读取时，同一段高旋流还可保有多少净向内供给。[核验记录](verification.md)
