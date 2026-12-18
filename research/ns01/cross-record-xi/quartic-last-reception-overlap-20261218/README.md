# 最后接收时刻、共同出生区间与高旋流的补给

2026-12-18，NS-01。基准 5bd9a44c760a08fd516fe37d65b9c02ee2d4e3dd。取同一条全空间、无外力、黏性一、有限能量的光滑轴对称强解，初值属 \(H^k,\ k\ge3\)。沿用固定正规截点 \(a\)、非零旋流、候选有限首次奇异时刻 \(T_*\) 和完整正规前缀 \(a<T<T_*\)。只处理上一轮时序检验后、扩散终点半径 \(R_v\ge2\rho\) 的正功上界中，预留原角向耗散仍留下的余项。这里的前缀选择允许使用截至 \(T\) 的完整历史。[原余项，#421 式 (12)–(15)](../quartic-outward-off-ring-signed-work-20261217/README.md) · [原四次恒等式与接收公式，Shahmurov v1 §6](https://arxiv.org/html/2610.24142v1#S6)

对第 \(m\) 块的一个出生，接收块序号至少为 \(\lceil3m/2\rceil\) 的所有剩余接收，其合计读权随 \(m\) 增大一致趋零。如果全体剩余接收的上界余项仍随对数时钟线性增长，就只取上界超额的接收，两两相配。按每对接收的权重，在它们共同能读到的出生上积分轴向梯度平方，式 (9) 给出的归一化结果必须趋于无穷。旋流方程把这个条件落实到入口已有的高旋流、此后新发生的向内压缩，以及同一段的损失。

## 1. 每个出生能被读到什么时候

写 \(f=u^\theta,\ F=f/r,\ J=\omega^r/r=-F_z,\ U=u^r/r,\ \Gamma=rf,\ w=f^2,\ d\mu=r\,dr\,dz\)。取 \(\ell_0=\sqrt{T_*-a},\ h_m=\ell_0^2 4^{-m},\ t_m=T_*-h_m,\ I_m=[t_m,t_{m+1})\)，\(S(T)=\log((T_*-a)/(T_*-T))\)。由物理动能等式，
\[
 E_F(b)=\int_b^{T_*}\|F(t)\|_{2,\mu}^2dt\longrightarrow0,\qquad
 \int_a^{T_*}\|U(t)\|_{2,\mu}^2dt<\infty .
\]
从 #416 的 \(7m/4+3\) 时间约化接续。接收块 \(n\ge n_0\) 的原开门时间 \(l_n=\bar q_n\) 非降，原门槛 \(L_n=\epsilon_n^{-1/2}h_n^{-3/2}\) 满足 \(L_{n+1}\ge8L_n\)。这些量全部来自原父解。[#414 的层高与旋流尾](../../paired-production-review-20261214/renewal.md) · [#416 的出生分组](../quartic-chronological-reuse-20261216/README.md)

对出生时刻 \(s\)、幅度 \(y=F(s,r,z)^2\) 定义
\[
 j_*=\max\{n\ge n_0:t_n<T,\ l_n\le s,\ L_n<y\},\qquad
 e_*=\min(T,t_{j_*+1}).                                             \tag{1}
\]
空集或 \(e_*\le s\) 时，后续积分取零。严格的振幅门及 \(t_n<T\) 约定包括了层高等号与报告恰落块边界的情况。允许的序号是初段，故 \(e_*\) 是时间和振幅给出的最后可能终点。还有 \(T_*-e_*\ge h_{j_*}/4>\epsilon_{j_*}^{-1/3}y^{-2/3}/4\)。取任意可测接收子集 \(B\)，写 \(\alpha(v)=\mathbf1_B(v)\beta_v j_A(v)\)，在 \(v<t_{n_0}\) 处置零。这里 \(j_A=\int\rho^{-2}d\pi_A\) 为原接收，\(0\le\beta_v\le c_0=4/(25\sqrt5)\) 为原 Hodge 终端的两侧振幅系数。留下的实际时间壳 \(K_b(v)\subset[l_{n(v)},v]\) 由 #421 决定。累计读权精确等于
\[
 H_B(s,y)=\int_s^{e_*}\alpha(v)\mathbf1_{\{s\in K_b(v)\}}\,dv .     \tag{2}
\]
若要找实际最后一次有权接收，可对 (2) 的有质量集合取关于 \(\alpha(v)dv\) 的本质上确界。壳内空档或零振幅能让它严格早于 \(e_*\)。

固定 #421 的 \(0<\eta<1\)，记 \(e_\eta(t)=\|(U(t)-\eta/r^2)_+\|_{2,\mu}^2\)。对 \(s\in I_m\cap K_b(v)\)，取 \(D/2<v-s\le D\)，由该稿 (8)、(10) 有
\[
 j_A(v)\le C e^{-2\kappa_m}D^{-3/2}
               \int_{\max(a,v-D)}^v e_\eta(t)\,dt .                  \tag{3}
\]
常数可依赖固定的 \(\eta\)。令 \(\delta=(e_*-s)_+\)。因为 \(v-D\ge s-(v-s)\)，以 \(h=v-s\) 换序可得
\[
 H_B(s,y)\le C e^{-2\kappa_m}
 \int_a^T e_\eta(t)\big(|t-s|^{-1/2}-\delta^{-1/2}\big)_+dt .       \tag{4}
\]
当 \(\delta=0\) 时右侧取零。核来自对 \(|t-s|\le h\le\delta\) 积分 \(h^{-3/2}\)，对角单点对时间积分无影响。

记 \(H_B^{\ge p}\) 为 (2) 只读 \(n(v)\ge p\) 的部分。若 \(p\ge m+2\)，则 \(v-s\ge 3h_m/16\)，区间 \([v-D,v]\cap[a,T]\) 包含于 \([\max(a,t_m-h_m),T_*]\)，而所有后续接收时段的总长至多 \(h_p\)。故
\[
 H_B^{\ge p}(s,y)
 \le C e^{-2\kappa_m}\frac{4^{-(p-m)}}{\sqrt{h_m}}
               \int_{\max(a,t_m-h_m)}^{T_*}e_\eta(t)\,dt .            \tag{5}
\]
当 \(p\ge\max(m+2,\lceil3m/2\rceil)\)，几何因子至多 \(\ell_0^{-1}\)。右侧随 \(m\to\infty\) 一致趋零，对振幅、接收子集、报告终点及 #418 的原参数族均适用。式 (5) 估计的是每个出生的接收权重。实际正功还要与该出生的 \(2|FJ|\) 相乘，原能量只给 \(\int F^2<\infty\)。#416 关于早段有符号总功的估计对应其自身的截断与消费者。

## 2. 线性超额要求共同出生上的梯度集中

固定 \(0<\lambda<1\)。保留 #421 的实际未付出生集 \(\mathcal U_T(v)\)，其轴向变差为 \(\mathsf V_*(v;T)=2\int_{\mathcal U_T(v)}|FJ|\,ds\,d\mu\)。以下直接选择吃完该角向份额的接收，
\[
 B_T=\{v:\beta_v\mathsf V_*(v;T)>\lambda\},\quad
 P_T=\int_{B_T}j_A(v)\,dv,\quad
 R_\lambda(T)=\int_a^T j_A(v)[\beta_v\mathsf V_*(v;T)-\lambda]_+dv .
\]
早接收照旧置零。\(R_\lambda\) 是 (14) 的上界余项。其增长是实际同号功超预算的必要条件。记 \(\alpha=\mathbf1_{B_T}\beta_v j_A(v)\)，\(V(s)=\int f^4d\mu\)。对 \(s\in I_m\) 令
\[
 H_*=\mathbf1_{\{w\le W_m,\ \ell_0 V(s)L_T(s,r,z)^2>(1+m)\Gamma^2\}}
                         H_{B_T}(s,F^2).
\]
此处用于决定出生资格的 \(L_T\) 仍按 #421 用**全部原接收**计算。只有其后的积分按 \(B_T\) 选取。换序给出精确式
\[
 R_\lambda+\lambda P_T=2\int_a^T\!\int |FJ|H_*\,d\mu ds .           \tag{6}
\]

将 \(H_{B_T}^2\) 展开，按两次接收中较晚的 \(u\) 决定块 \(n=n(u)\)，定义
\[
 \mathfrak M_{\rm pair}(T)=
 2\int_{a<v<u<T}\!\alpha(v)\alpha(u)
   \int_{K_b(v)\cap K_b(u)}\!\int_{\{|F|>\sqrt{L_n}\}}
                 |J|^2\,d\mu ds\,dv\,du .                           \tag{7}
\]
这是 \(\int |J|^2H_{B_T}^2\,d\mu ds\) 的等式，对 \(\int |J|^2H_*^2\) 给上界。由 Tonelli 可换序。接收权重在正规前缀有时间密度，对角质量为零。由于 \(l_n,L_n\) 非降，共同出生只可能在 \([l_n,v)\) 且过较高的门槛。若较早接收在 \(l_n\) 以前，即使两次接收各自读到很大的梯度，它们的交叉项也为零。

对固定 \(a<b<T_*\)，早出生 \(s\le b\) 的 \(\|F(s)\|_\infty\) 一致有界，(1) 将其所有接收都截在某个固定正规时刻以前。该段 \(j_A\) 具有对 #418 参数一致的局部界 \(C E\|F\|_\infty^2/V\)。当 \(EA\le1\)，#418 (2) 给 \(1/(KB)\le3/V\)（这里 \(B\) 为该稿的归一化因子），且 \(\int w^2/r^2\le E\|F\|_\infty^2\)。当 \(EA\ge1\)，接收支撑上 \(w>k\ge c(1)V/E\) 和 \(w\le r^2\|F\|_\infty^2\)，再用次概率。\(V\) 在固定正规前缀有正下界，\(\int_a^b\int|FJ|<\infty\)。所以早段对 (6) 的贡献至多 \(C_b\)，与报告 \(T\) 无关。其余时段用 Cauchy–Schwarz 得
\[
 R_\lambda(T)+\lambda P_T\le C_b+2\sqrt{E_F(b)\,\mathfrak M_{\rm pair}(T)} .  \tag{8}
\]
若沿 \(T_i\uparrow T_*\) 有 \(R_\lambda(T_i)\ge d S(T_i)\)，其中 \(d>0\) 固定，则 (8) 的左侧最终至少为 \(c(d,\lambda)(1+S+P_T)\)。先固定 \(b\) 令 \(i\to\infty\)，再令 \(b\uparrow T_*\)，得到
\[
 \boxed{\displaystyle
 \frac{\ell_0\,\mathfrak M_{\rm pair}(T_i)}
      {(1+S(T_i)+P_{T_i})^2}\longrightarrow\infty .}               \tag{9}
\]
反过来，若该比值沿指定报告列有界，则 (8) 给 \((R_\lambda+\lambda P_T)/(1+S+P_T)\to0\)，先得 \(P_T=o(S)\)，继而 \(R_\lambda=o(S)\)。这也适用于各报告使用 #418 允许的不同参数，前提是原接收与同份报告的所有门一致。[实际接收密度及其门槛](../quartic-high-swirl-receiver-20261217/README.md)

## 3. 共同区间的梯度从哪里来

令 \(e_n=\min(t_{n+1},T)\)，只对 \(n\ge n_0,\ t_n<T,\ l_n<e_n\) 求和。在 \(l_n\le s\le e_n\) 取 \(u_0=\max(s,t_n)\)，定义
\[
 p_n(s)=\int_{u_0}^{e_n}\alpha,\quad c_n(s)=\int_s^{u_0}\alpha,\qquad
 A_n(s)=p_n(s)^2+2p_n(s)c_n(s)
       =2\int_{u_0}^{e_n}\alpha(u)\int_s^u\alpha(v)\,dv\,du .       \tag{10}
\]
这里没有将各次接收的梯度估计逐项相加。较晚接收在块 \(n\) 的所有有序对共给一个系数 \(A_n\)，同块接收也包含在内。它绝对连续，\(A_n(e_n)=0,\ A_n'=-2\alpha(s)p_n(s)\) 几乎处处成立，跨越 \(s=t_n\) 时公式连续。放宽 (7) 中的两次坏壳至共同可读区间，并保留 \(l_n,\sqrt{L_n},B_T\)，得到
\[
 \mathfrak M_{\rm pair}\le\mathfrak M_{\rm win}:=
 \sum_n\int_{l_n}^{e_n} A_n(s)
            \int_{\{|F|>\sqrt{L_n}\}} |J|^2d\mu\,ds .              \tag{11}
\]

令 \(k_n=\sqrt{L_n},\ \psi_n=(|F|-k_n)_+,\ X_n=\frac12\int\psi_n^2d\mu\)，并令
\[
 D_n^r=\int|\partial_r\psi_n|^2d\mu+\int\psi_n(t,0,z)^2dz,\qquad
 I_n^\pm=\int U_\pm |F|\psi_n\,d\mu,\quad U_\pm=\max(\pm U,0).
\]
真实旋流满足 \((\partial_t+b\cdot\nabla-L_5)F=-2UF\)，其中 \(b=(u^r,u^z)\) 对 \(d\mu\) 无散，\(L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)。这是将物理旋流方程代入 \(f=rF\) 得到的。以 \({\rm sign}(F)\psi_n\) 测试，导数平方由正部链式法则给出，\(L_5-\Delta_3=2r^{-1}\partial_r\) 在轴上给出上述正耗散。等高集的弱梯度为零。正规紧前缀可用光滑凸逼近及空间截断积分，再取极限。于是
\[
 X_n'+D_n^r+\int_{\{|F|>k_n\}}|J|^2d\mu=2(I_n^--I_n^+).
\]
在各自的共同区间乘 (10) 分部积分，得到
\[
 \boxed{\begin{aligned}
 \mathfrak M_{\rm win}
  ={}&\sum_n A_n(l_n)X_n(l_n)
     +2\sum_n\int_{l_n}^{e_n} A_n(I_n^- - I_n^+)\,ds\\
    &-\sum_n\int_{l_n}^{e_n} A_n D_n^r\,ds
     -2\sum_n\int_{l_n}^{e_n}\alpha(s)p_n(s)X_n(s)\,ds .
 \end{aligned}}                                                     \tag{12}
\]
入口尚存的高旋流与区间内新增的向内压缩有不同来源。后者还要扣除同段向外应变、径向及轴端黏性损失。最后一项是先前接收机会随时间消失造成的权重下降。所有量都是同一父解的可定义读数。式 (12) 用来核算 (7) 的上界，原四次耗散的负项仍只在 #421 (14) 扣一次。

当 \(k_n>\|F(a)\|_\infty\)，\(X_n(a)=0\)。将上面的真实平衡自 \(a\) 积到 \(l_n\)，可得 \(X_n(l_n)\le2\int_a^{l_n}I_n^-ds\)。因此线性超额还要求 (12) 的入口项与新向内压缩项之和，除以 \((1+S+P_T)^2/\ell_0\) 后趋于无穷。二者不能仅凭这一必要条件分别判定。向内压缩发生在源场的时空中。#421 的外向条件测量向外应变与接收反传在时间壳内的重叠。这里没有把二者认作同一粒子的连续转向。

还有一个可以直接对入口使用的时间估计。取 #414 中 \(W_G\) 首次达到 \(4\epsilon_n h_n^{-3/2}\) 的时刻 \(q_n\le l_n\)。对充分晚的块，任取 \(0<d\le h_n,\ q_n-d\ge a\)，令 \(\sigma_n(d)=\int_{q_n-d}^{q_n}\|U_-\|_\infty\,dt\)。由首次到达前的 \(\sup\|G\|_2^2\)、\(\int Z_G\) 均受 \(4\epsilon_n h_n^{-3/2}\) 控制，以及物理 Hodge 界 \(\|U\|_\infty\le C(\|G\|_2^2 Z_G)^{1/4}\)，有
\[
 \sigma_n(d)\le C\sqrt{\epsilon_n}(d/h_n)^{3/4}.
\]
从任意 \(s\in[q_n-d,q_n]\) 将 \(F(t)\) 乘以 \(\exp(-2\int_s^t\|U_-\|_\infty)\)。所得方程的零阶反应非正，对任何固定高度，平方超额的物理积分都非增。应用于折算回 \(q_n\) 高度 \(k_n\) 的门，再对 \(s\) 平均得
\[
 X_n(q_n)\le\frac{e^{4\sigma_n(d)}}{2d}
  \int_{q_n-d}^{q_n}\!\int
       (|F|-e^{-2\sigma_n(d)}k_n)_+^2\,d\mu ds .                   \tag{13}
\]
例如取 \(d=\min(h_n,q_n-\hat s_n)>0\)，#414 的物理尾给出 \(d X_n(q_n)\le e^{4\sigma_n(d)}\ell_0\epsilon_n^2/2\)。取 \(d=h_n\) 则无需关于两次首次到达间距的下界，右侧用实际时段上的高旋流。截止 \(q_n\) 尚存的超额，在前一段长度 \(h_n\) 的时间内必须已在相对高度 \(1-O(\sqrt{\epsilon_n})\) 以上留有质量。再从 \(q_n\) 到 \(l_n\) 积分真实平衡即得 \(X_n(l_n)=X_n(q_n)+2\int_{q_n}^{l_n}(I_n^- -I_n^+)ds-\int_{q_n}^{l_n}(D_n^r+\int_{\{|F|>k_n\}}|J|^2d\mu)ds\)。这一步允许两时刻重合，并把其间新生产与既有旋流分开。[首次到达定义及 Hodge 估计](../../paired-production-review-20261214/proof.md)

## 4. 实质进展和当前缺口

式 (5) 排除了极晚接收次数本身把单个出生的累计读权维持在正量级的机制。式 (9) 给线性余项一个可否证的同父必要条件。任一报告列上若 (12) 的右侧至多 \(C(1+S+P_T)^2/\ell_0\)，则该列的外侧余项为 \(o(S)\)。用 (7) 直接证界也足够，能保留更多坏壳间的空档。

只有最后期限与有限旋流尾时，可以检验界的极限。取标量时间记录，第 \(n\) 块的出生都先于同块接收，并在块末失效。取接收质量 \(\int j_A=1\)、常数 \(\beta=1/16\)、\(\lambda=1/2\)。在该出生时段安排两项平方积分分别为 \(\ell_0/(n+1)^2\) 和 \((n+1)^2/(\ell_0\beta^2)\)，取二者成比例使 Cauchy 取等。则每块的旋流质量可和，每块超额为 \(3/2\)，而 \(\ell_0\mathfrak M_{\rm pair}\) 到第 \(N\) 块按 \(N^3\) 增长。这个标量例只检验最后期限和两项积分的推断，未实现 NS、真实外向时序或 Hodge 接收。

当前还缺同父解上对 (7) 或 (12) 的统一上界。下一步应在接收块质量大的那些块，用实际 \(K_b(v)\cap K_b(u)\) 替回 (11) 放宽的时段，分别核算同一批接收能重读多少 (13) 中的既有高旋流，能从 \(q_n\) 之后的净生产读取多少，再检验两项之和。特别要控制 \(A_n(l_n)/d\) 与入口高旋流尾的乘积。\(d X_n(q_n)\to0\) 本身没有给出该乘积的总和。即使本余项全付，原报告上还要处理 \(R_v<2\rho\)、出生振幅门外的压缩及完整有符号净额。严格低于 \(1/8\)、原 Ξ 支付、续解桥和同族 Hall 继续开放。[核验范围与复算](verification.md)
