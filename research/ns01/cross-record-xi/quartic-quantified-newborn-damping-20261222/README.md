# 匹配高旋流的新生抑制时长与共同接收

2026-12-22（Asia/Shanghai），NS-01。推导基准 main 310ba7979865535f86c293d4a04d6f40628219cf（#424）。本稿接续 [匹配密度与有限滞后反号](../quartic-matched-density-and-delayed-sign-20261218/README.md)，量化其中 §3 的短时抑制，并先合计共同出生的实际接收权。连续命题为会话内解析推导，有限符号复算见 [check.py](check.py) 和 [check.json](check.json)；尚待独立数学复核，无新增 Lean 或 BRK 验收。

## 1. 固定同一父解、层和物理测度

保持 #424 的全空间、无外力、黏性一、有限能量、轴对称强 NS 父解，初值属 \(H^m,\ m\ge3\)。\(a\) 为原正规截点，\(T<T_*\) 为完整报告；涉及首次奇异的推论均以 \(T_*<\infty\) 是该父解的首次奇异时刻为前件。保留 [#421 (14)](../quartic-outward-off-ring-signed-work-20261217/README.md) 的实际时序门、\(R_v\ge2\rho\) 分支及上界余项 \(R_\lambda\)。本稿不更换原四次消费者。

写 \(d\mu=r\,dr\,dz,\ F=u^\theta/r,\ G=\omega^\theta/r,\ b=(u^r,u^z)\)，
\[
 A=-(\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}),\qquad
 U[g]=-\partial_z A^{-1}g,\qquad {\cal E}_s=e^{-sA}.
\]
\(U[G]=u^r/r\)。逆算子取轴正则、衰减的 Hodge 分支。固定较晚接收所在的一层 \(n\)，在整个比较窗中保持 \(k=k_n>0\) 不变，令
\[
 Q(t)=(F(t)^2-k^2)_+,\quad f=\partial_zQ(t),\quad
 Z_Q=\|f\|_{2,\mu}^2,\quad u_Q=A^{-1}f=-U[Q(t)],\quad
 I_Q=\langle u_Q,f\rangle_\mu .
 \tag{1}
\]
这里的 \(u_Q\) 是标量势，不是 NS 速度向量。所有范数默认物理测度 \(\mu\)，没有额外的 \(2\pi\)。

在正规紧前缀，\(Q\in H^1_\mu\cap L^1_\mu\cap L^2_\mu\)，所以 \(Q\in L^{6/5}_\mu\)。物理 Hodge 核受三维一阶 Riesz 势控制，故
\(\|u_Q\|_2\le C\|Q\|_{6/5}\)。这一核界同时给出后文的 \(\|U[g]\|_6\le C_H\|g\|_2\)，见 [物理核的推导](../xi-joint-shear-and-quartic-origin-cut-20261209/README.md)。先对光滑轴正则紧支撑 \(Q\) 的衰减逆势作空间截断；其逆势和 \(A\) 作用都在物理 \(L^2\) 中收敛，故逆势属于热生成元的定义域。再在 \(H^1_\mu\cap L^{6/5}_\mu\) 中逼近一般 \(Q\)。逆势在 \(L^2_\mu\) 收敛，\(Au_Q=f\) 在 \(L^2_\mu\) 收敛；生成元的闭性给 \(u_Q\in D(A)\)。对差势使用光滑数据的分部积分等式，以 \(|\langle A\delta u,\delta u\rangle|\le\|A\delta u\|_2\|\delta u\|_2\) 证明梯度和轴迹同时 Cauchy，再取图范数极限得到
\[
 I_Q=\|\nabla u_Q\|_2^2+\|u_Q(0,\cdot)\|_{L^2(dz)}^2\ge0 .
 \tag{2}
\]
轴端的系数为一，不能略去；轴迹按上述图范数极限读取，不假定这个非自伴算子的二次型存在自伴闭包。若 \(f\ne0\)，则 \(I_Q>0\)。这里不要求阈值面光滑，也不对真实 NS 切片附加 Schwartz 或有限矩假设。

## 2. 自由比较的显式二阶误差

物理 \(L^2_\mu\) 中 \(A\) 不是自伴算子。所用性质只有强连续和收缩：
\[
 \tfrac12\partial_s\|{\cal E}_sh\|_2^2+
 \|\nabla{\cal E}_sh\|_2^2+
 \|({\cal E}_sh)(0,\cdot)\|_{L^2(dz)}^2=0 .
\]
沿用 #424 的持续定形比较
\[
 T_dQ=-\partial_{zz}A^{-2}(1-{\cal E}_d)Q,\qquad
 B_d(Q)=\langle T_dQ,Q\rangle_\mu .
\]
也可将第一式理解为其热积分表示，避免单独要求 \(A^{-2}Q\) 属于 \(L^2_\mu\)。轴向分部积分、对易及 \(u_Q\in D(A)\) 给出精确式
\[
 \begin{split}
 B_d&=\int_0^d\langle{\cal E}_su_Q,f\rangle_\mu ds\\
 &=dI_Q-\int_0^d(d-s)\langle{\cal E}_sf,f\rangle_\mu ds .
 \end{split}
 \tag{3}
\]
第二行由 \({\cal E}_su_Q=u_Q-\int_0^s{\cal E}_\tau f\,d\tau\) 得到。收缩和 Cauchy 不等式于是给
\[
 |B_d-dI_Q|\le\tfrac12d^2Z_Q,\qquad
 -2B_d\le-2dI_Q+d^2Z_Q .
 \tag{4}
\]
未假定 \(\langle{\cal E}_sf,f\rangle_\mu\) 对每个 \(s\) 非负。若 \(f\ne0\)，强连续还给
\[
 \lim_{d\downarrow0}\frac{dI_Q-B_d}{d^2Z_Q}=\tfrac12 .
 \tag{5}
\]
因此 (4) 第一式的二阶系数 \(1/2\) 在这个半群余项意义下是锐的；这不是最优真实 NS 抑制时长的断言。有限 \(d\) 的自由比较仍可以反号，不与 #424 的见证冲突。

## 3. 真实最近源及共同演化通量

取 \(t>q_n,\ s_0=t-d\in[q_n,t)\)。\(g_n\) 仍是 #423–424 中在 \(q_n\) 后由源 \(\partial_zQ\)、零初值及真实漂移生成的原标签。\(S_b\) 是同一漂移下的传播。严格分开
\[
 w(t)=g_n(t)-S_b(t,s_0)g_n(s_0),\qquad
 g_{\rm rest}(t)=G(t)-g_n(t)+S_b(t,s_0)g_n(s_0).
 \tag{6}
\]
所以 \(G=g_{\rm rest}+w\)。改变 \(s_0\) 只改变这份精确分解，不重置实际源。

任选有界可测轴向速度 \(c(s)\)，\(c=0\) 总可行。按 #424 (7) 令
\[
 \begin{split}
 {\cal T}_sh(r,z)&=h(r,z+\int_s^tc(\tau)d\tau),\qquad
 Q_s^c={\cal T}_sQ(t),\\
 y_s&={\cal T}_s\int_0^{s-s_0}{\cal E}_\tau f\,d\tau,\\
 V_s&=(Q(s)-Q_s^c)e_z-(b(s)-c(s)e_z)y_s,\qquad
 {\cal R}=\left(\int_{s_0}^t\|V_s\|_2^2ds\right)^{1/2}.
 \end{split}
 \tag{7}
\]
误差 \(e_t=w(t)-y_t\) 满足 \(\|e_t\|_2\le{\cal R}\)。这是零初值散度强迫的物理能量估计；真实漂移对物理测度无散，轴端损失有利。特别地，(7) 在一个向量中保留形变与相对漂移的交叉。

令 \(p_{\rm new}=-2\langle U[w],Q\rangle_\mu\)，
\(p_{\rm rest}=-2\langle U[g_{\rm rest}],Q\rangle_\mu\)。由 (4) 及物理 Hodge 界，
\[
 \boxed{\quad
 p_{\rm new}\le-2dI_Q+d^2Z_Q+
                    2C_H\|Q\|_{6/5}{\cal R},\qquad
 p_n=p_{\rm rest}+p_{\rm new}.
 \quad}
 \tag{8}
\]
同样的绝对值估计与 #424 (11) 的
\(p_{\rm new}=-2dI_Q+2{\cal J}(s_0,t)\) 结合，给出
\[
 |{\cal J}(s_0,t)|
 \le\tfrac12d^2Z_Q+C_H\|Q\|_{6/5}{\cal R}.
 \tag{9}
\]
这控制的是剪切、应变和两类截断耗散的实际有符号合计，不分别控制阈值面的单项通量；也不需要取伴随梯度在阈值面上的点值。

给定 \(0<\theta<2\)，若同一窗满足
\[
 d^2Z_Q+2C_H\|Q\|_{6/5}{\cal R}\le(2-\theta)dI_Q,
 \tag{10}
\]
则最近生成的部分满足 \(p_{\rm new}\le-\theta dI_Q<0\)（\(f\ne0\)）。当 \(s_0=q_n\)，最近部分就是整个 \(g_n(t)\)；当 \(s_0>q_n\)，此前生成的 \(S_bg_n(s_0)\) 必须留在 \(p_{\rm rest}\) 中。即使 (10) 成立，完整 \(p_n\) 仍可为正。

## 4. 从实际窗内模量直接给出时长

先选定 \(0<D\le t-q_n\)，再读取整个 \([t-D,t]\)；不能先用依赖未知 \(d\) 的模量解时长。置
\[
 L_D=\mathop{\rm ess\,sup}_{s\in[t-D,t]}
              \|\partial_sQ(s)+c(s)\partial_zQ(s)\|_2,\qquad
 B_D=\mathop{\rm ess\,sup}_{s\in[t-D,t]}
              \|b(s)-c(s)e_z\|_\infty,\quad N_Q=\sqrt{Z_Q}.
\]
在这些量有限时，平移后的时间微积分及热收缩给
\(\|Q(s)-Q_s^c\|_2\le L_D(t-s)\)，
\(\|y_s\|_2\le(s-s_0)N_Q\)。因此，对 \(0<d\le D\)，
\[
 {\cal R}^2\le\frac{d^3}{3}
        (L_D^2+L_DB_DN_Q+B_D^2N_Q^2)=:\frac{d^3}{3}W_D^2 .
 \tag{11}
\]
这里使用三角不等式给保守的可算包络；优先使用 (7) 的实际 \({\cal R}\) 可保留其抵消。正部链式法则只需 \(Q\) 的弱时间导数。选 \(D<t-q_n\)，使窗处于正时间的正规紧区间时，父解的平滑性保证这些模量有限。

若 \(f\ne0\)，令
\[
 a_D=\frac{2C_H\|Q(t)\|_{6/5}}{\sqrt3}W_D,\quad
 C_\theta=(2-\theta)I_Q,\quad
 x_*=\frac{2C_\theta}
 {a_D+\sqrt{a_D^2+4Z_QC_\theta}} .
 \tag{12}
\]
则所有
\[
 0<d\le\min(D,x_*^2)
 \tag{13}
\]
满足 (10)。证明是把 (11) 代入并除以 \(d>0\)，只需
\(Z_Qd+a_D\sqrt d\le C_\theta\)。式 (12) 是其正根的有理化写法，对 \(a_D=0\) 也有效。若 \(f=0\)，\(Q\in L^1_\mu\) 与轴向独立性给 \(Q=0\)，该时刻匹配生产为零；不使用 (12) 除以零。

在固定父解和正规 \(t>q_n\)，这给可明确核算的正抑制时长。例如先取 \(D=(t-q_n)/2,c=0,\theta=1\)，再用 (12)–(13)。它没有给趋近 \(T_*\) 时与块长 \(h_n\) 相比的一致下界；把可选的越来越短窗口当成已控制整个新生标签，会遗漏 (6) 中的继承项。

## 5. 先合计同层共同接收，再使用抑制

保持 #424 (2)、[#423 的全部实际坏壳交集](../quartic-recent-inward-production-20261218/README.md) 及其入口余量。对一份完整报告 \(T\)，设
\[
 d\omega_T=2{\bf1}_{v<u}\alpha(v)\alpha(u)\,dv\,du,\qquad
 \alpha={\bf1}_{B_T}\beta j_A,\qquad
 P_T=\int_{B_T}j_A,\quad 0\le\beta\le c_0=\frac4{25\sqrt5}.
\]
较晚接收 \(u\in I_n\) 决定层 \(n\) 和阈值；\(K=K_b(v)\cap K_b(u)\) 使用原共同出生资格。只对 #424 (2) 适用的晚块定义
\[
 \Omega_{n,T}(t)=
 \int_{\substack{v<u<T\\u\in I_n}}
 {\bf1}_{\{a\le t\le v\}}\,
 H^\Phi_{n,K_b(v)\cap K_b(u)}(t)\,d\omega_T(v,u).
 \tag{14}
\]
\(H^\Phi\in[0,1]\) 仍含 #424 的折线时间权重及匹配能量损失。正规有限报告上只涉及有限多个接收块，故带符号 Fubini 合法，并有
\[
 {\cal N}_\Phi(T)=\sum_n\int_a^T\Omega_{n,T}(t)p_n(t)\,dt,\qquad
 0\le\sum_n\Omega_{n,T}(t)\le(c_0P_T)^2 .
 \tag{15}
\]
这里 \({\cal N}_\Phi\) 正是 #424 (2) 在原实际接收对上的生产合计。单个 \(\Omega_{n,T}\) 可以大于一；不能把它截到一，也不能按接收次数重新领取耗散。

对 \(t>q_n,\ Z_Q>0\)，在同层同一 \(t\) 对全部接收对使用共同的可测比较窗，并令
\[
 C_n^{\rm new}(t)=p_{\rm rest}(t)-2dI_Q+
                           d^2Z_Q+2C_H\|Q\|_{6/5}{\cal R}.
 \tag{16}
\]
对 \(t\le q_n\) 取 \(C_n^{\rm new}=p_n\)，对 \(Z_Q=0\) 取零。以上 (12)–(13) 的 \(c=0\) 规则给一项具体的可测选择。在满足 (10) 的部分，还可使用
\(C_n^{\rm new}=p_{\rm rest}-\theta dI_Q\)。这些值都是原 \(p_n\) 的上界；也可逐点与 #424 (9) 的上界取较小者。因此
\[
 {\cal N}_\Phi(T)\le\sum_n\int_a^T\Omega_{n,T}C_n^{\rm new}\,dt.
 \tag{17}
\]
负抑制在同一实际接收权下合计，旧源及所有早于比较入口的生产保持原样。层间阈值不相同，本稿没有把层 \(n\) 的时间导数替换成随时间跳层的导数。所有报告权重可依赖整份报告，不宣称在线选择。

令 \(\ell_0=\sqrt{T_*-a},\ S=\log((T_*-a)/(T_*-T)),\
D_T=1+S+P_T\)。#424 (10) 及 (17) 给条件检验
\[
 R_\lambda(T_i)\ge\delta S(T_i),\quad
 T_i\uparrow T_*,\ \delta>0
 \quad\Longrightarrow\quad
 \frac{\ell_0}{D_{T_i}^2}
 \sum_n\int_a^{T_i}\Omega_{n,T_i}C_n^{\rm new}\,dt
                  \longrightarrow+\infty .
 \tag{18}
\]
固定早块及原入口余量沿用 #423–424 的处理。若右侧归一化上界在某报告列上一致有界，则该列的 \(R_\lambda=o(S)\)。这是对 #421 所选余项的条件结论，没有证明所需一致上界，也没有自动得到完整四次净功的严格 \(1/8\)。

## 6. 自审、文献对照与证据边界

1. 符号：\(U[y_t]=T_dQ\)，所以新生向内生产是 \(-2B_d\)；(3) 的余项前是负号，(8) 的上界误差前是正号。用 #424 (11) 回读，得到的是 (9) 对整个 \({\cal J}\) 的绝对值界。
2. 轴正则与测度：物理 \(r\,dr\,dz\) 的轴损失系数为一，\(A\) 不自伴。辅助 Gaussian 势的能量复算包含非零轴迹，并显式检出非自伴差额。有限 Gaussian 算例不增加真实父解的衰减假设。
3. 尺度：在 NS 缩放 \(u_\lambda(t,x)=\lambda u(\lambda^2t,\lambda x)\)、\(k_\lambda=\lambda^2k\) 下，\(Q,f,Z_Q,I_Q\) 的次数依次为 \(4,5,7,5\)；\(\|Q\|_{6/5},{\cal R},L_D,B_D,a_D\) 的次数为 \(3/2,3/2,9/2,1,6\)。\(d,D\) 缩放为 \(\lambda^{-2}\)，\(x_*\) 为 \(\lambda^{-1}\)，(8) 每项为 \(\lambda^3\)。
4. 同记录与预算：相同的 \(F,b,G,q_n\)、阈值、原接收门和有符号旧场贯穿 (6)–(18)。空间截断只用于极限证明。匹配能量读取已有的轴向梯度，原四次耗散只扣一次；没有追加黏性或新的 Ξ 支付。
5. 有限检查：[check.json](check.json) 记录九类检查，其中时长根式有 54 组精确代数数据。检查涵盖轴能量、非自伴差额、显式五维热传播、(3) 的相关恒等式、二阶极限、时间三角积分、根式、缩放以及重复接收／旧场分解。它们不证明连续 NS、真实长期覆盖或 (18) 的一致上界。

[Critical Compression in Axisymmetric Swirl v3，定理 6.1、推论 6.2 和注 6.3](https://arxiv.org/html/2604.21213v3#S6) 给物理测度下纯瞬时源腿的非压缩性，并明确保留预存涡量和后续演化的影响。本稿 (2) 与该瞬时符号相符，新增的是对 #424 匹配截断密度的有限时长余项及真实比较窗 (10)–(13)；不把文献的瞬时结论解释为全演化反压缩。

[Axisymmetric Navier–Stokes with Swirl: Regularity and Blow-Up Constraints v1，命题 6.5–6.7](https://arxiv.org/html/2610.24142v1#S6) 保留真实源—终端伴随的有符号合计和单份原四次扣除，未从源范数推出全历史上界。(14)–(18) 仍遵守这一限制；本稿只给选定余项的一项充分上界检验，尚未验收原指数 Cesàro 续解条件。这是有针对性的范围对照，不是完整文献查新或原创性确认。

**未结义务与下一项。** 正规时刻可选的正 \(d\) 不等于覆盖共同出生的生产时间。下一项在 #423 (10)–(11) 的实际短坏壳上，用 (14) 的合计权读取 (16)，同时估 \(p_{\rm rest}\) 和未被有效时长覆盖的净生产；须得到 (18) 所需的前缀一致上界，或明确指出哪个实际源龄／阈值通量使该归一化量增长。若抑制时长相对 \(h_n\) 趋零，也应保留其真实负贡献并精确报告覆盖损失。\(R_v<2\rho\)、原振幅门外、完整 \(1/8\)、原 Ξ 的 \(P_c/256+C\)、续解桥及同族 Hall 继续开放。静态三类 minimax、NS-127 的形式证书范围和 NS-128/129 Gaussian 历史依赖边界均不变。

本轮 BRK state、contract、frontier 均返回 429，当前可信验收无法刷新；没有据此报告根义务结算。未宣称独立同行评审、已确认原创性或完整 Lean 认证。
