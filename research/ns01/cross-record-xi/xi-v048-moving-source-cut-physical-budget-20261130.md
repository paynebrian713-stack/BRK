# Ξ v0.48 移动出生截点的物理预算与近轴远源吸收

2026-11-30（Asia/Shanghai）。NS-01，推导基准 main 2258d6a27971dc5bf977349ad5984bd1915a60a3。直接输入为 [Ξ v0.45 的原全空间功查询](xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md)、[Ξ v0.47 的速度加权物理预算](xi-v047-axial-exterior-physical-budget-and-separated-records-20261130.md)、[NS-144](../radial-stretch/NS-144-conservative-vorticity-hardy-20261128.md)、[NS-152](../radial-stretch/NS-152-high-amplitude-source-20261129.md)、[NS-154](../radial-stretch/NS-154-matched-threshold-memory-20261129.md) 与 [NS-155](../radial-stretch/NS-155-two-clock-memory-20261129.md)。

继续检验 v0.45 保留的全空间有符号功。远出生阈值给出的时间区间可以化为一张真实涡量切片的齐次传播，加一个统一有限的工作量。本轮用截点附近实际物理耗散控制这张切片。所得估计在整条轴的近轴接收区吸收一部分幅值充分分离的来源。固定倍增差下的全空间 \(P_c/12+C_J\) 是继续待证的门槛。

## 1. 固定原历史与移动截点

取黏性一、三维全空间、无外力、有限能量的严格轴对称强解，环量有界，在有限上端 \(T_*\) 以前正规，并保持 v0.45 及 NS-154／155 的正规前缀假设。写 \(F=u^\theta/r,\ \Omega=\omega^\theta/r,\ H_j=(F^2-j^2)_+\)。物理测度 \(d\bar x=dx/(2\pi)\)，截面 \(dA=dr\,dz\)。固定正规 \(a>0\)、\(\ell\ge k>0\)、\(\eta,\theta,\tau_0>0\)。沿用真实子午漂移的齐次传播 \(S_b(t,s)\) 和实际 Hodge 恢复 \(U[G]=-\partial_z(-L_5)^{-1}G\)。设
\[
m(t)=\max\{a^{-1/2},\sup_{0\le v\le t}\|u(v)\|_\infty\},
\quad
\mathcal T(s,t)=\int_s^t m(v)^2\,dv,\quad
\operatorname{age}_k(s,t)=P_{k/2}(a,t)-P_{k/2}(a,s).
\]
给任意可测接收时刻阈值 \(K(t)>0\)，在 \(\mathcal E_*\) 上附加 \(m(s)\le K(t)\)。其中 \(\mathcal E_*\) 继续要求 \(a\le s<t\)、\(\operatorname{age}_k(s,t)>\eta\)、\(\mathcal T(s,t)>\theta\) 及 \(t-s<\tau_0\)。记所得出生时间集合为 \(E_K(t)\)。

对固定 \(t\)，年龄两项随 \(s\) 非增，\(m(s)\) 非减。故 \(E_K(t)\) 是以 \(l(t)=\max(a,t-\tau_0)\) 为下端的区间或空集，端点是否包含不影响时间积分。令 \(\sigma(t)=\sigma_K(t)\) 为非空区间的上端，且只计正长区间。用单调累积量的广义逆可取可测的上端。连续性给 \(m(\sigma(t))\le K(t)\)。以下有空集时相应贡献取零。在 \(a\) 零初值的真实完整高源分量为
\[
Z_\ell(v)=\int_a^v S_b(v,s)\,\partial_z H_\ell(s)\,ds .
\]
半群性质精确给
\[
\Omega_{E_K}(t)=S_b(t,\sigma(t))Z_\ell(\sigma(t))
                 -S_b(t,l(t))Z_\ell(l(t)).
\tag{1.1}
\]
设 \(0\le w(t,r,z)\le1\) 为任意实际接收权，写
\[
W_K^w(a,T)=-\int_a^T\int w H_k(t)r^2\,U[\Omega_{E_K}(t)]\,dA\,dt .
\]
定义 \(Z_\ell=\Omega-E_\ell\)，其中 \(E_\ell\) 包含原 \(a\) 初始旧项以及从 \(a\) 出生的低阈值项。NS-154 §4 给 \(\sup_v\|E_\ell(v)\|_{L^2(d\bar x)}<\infty\)，NS-152 的实际齐次 \(L^2\) 收缩可传播到任意接收时刻，NS-144 的 Hodge 界给 \(L^2(d\bar x)\to L^6(d\bar x)\)。接收密度满足 \(\int_a^{T_*}\|rH_k\|_{6/5}\,dt\le\int_a^{T_*}\|rF^2\|_{6/5}\,dt<\infty\)。于是以总 \(\Omega(\sigma)\) 替换 (1.1) 上端 \(Z_\ell(\sigma)\) 的绝对功误差统一有限。下端若为 \(a\) 则为零，其他情形只含固定物理滞后 \(\ge\tau_0\) 的出生，按 NS-155 (155.2) 绝对可积。两者得到
\[
W_K^w(a,T)=
-\int_{\{t\in[a,T]:\,E_K(t)\ne\varnothing\}}\!
\int w H_k(t)r^2\,U[G_\sigma(t)]\,dA\,dt+O(1),
\quad G_\sigma(t)=S_b(t,\sigma(t))\Omega(\sigma(t)).
\tag{1.2}
\]
余量对 \(T\)、\(w\) 和 \(K\) 一致，允许依赖固定的 \(a,\ell,k,\tau_0\) 与同一父解的物理预算和正规早段。式 (1.2) 保留真实漂移、原高阈值源与有符号消费者。

## 2. 截点物理耗散给真实切片的强度

对任意正规 \(\sigma\ge a\)，设 \(M=m(\sigma)\)，并定义
\[
D_\sigma=\int_{\sigma-1/(2M^2)}^\sigma \|\nabla u(v)\|_{L^2(d\bar x)}^2\,dv .
\]
时间段在实际正规过去。则
\[
\|\Omega(\sigma)\|_\infty\le C M^3,\qquad
\|\Omega(\sigma)\|_{L^2(d\bar x)}\le C M^2 D_\sigma^{1/2}.
\tag{2.1}
\]

在上述半单位区间及其前面保留固定分数的峰值单位平滑时间。因 \(M^2\sigma\ge1\) 且速度过去由 \(M\) 控制，有界 mild 平滑给 \(\|\nabla u\|_\infty\le C M^2\)、\(\|\nabla^2u\|_\infty\le C M^3\)。\(\omega^\theta\) 在轴上为零，沿固定径向射线除以 \(r\) 得第一式。使用 [KNSS 命题 4.1](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)。

为第二式，写 \(A=\|\nabla u\|_2^2,\ B=\|\nabla^2 u\|_2^2\)。压力项由无散度消失，对原方程测试 \(-\Delta u\) 给
\[
A'+B\le C M^2 A.
\]
对原方程求二阶空间导数再测试同一导数，主输运项积分为零，余项由 \(\|\nabla u\|_\infty B\) 控制，故 \(B'\le C M^2 B\)。令 \(h=(8M^2)^{-1}\)。从 \([\sigma-4h,\sigma-3h]\) 平均选一点使 \(A\le h^{-1}D_\sigma\) 后积分，得 \(\int_{\sigma-3h}^{\sigma} B\,dv\le C M^2D_\sigma\)。在 \([\sigma-2h,\sigma-h]\) 再平均选一点使 \(B\le C M^4D_\sigma\)，用后一个微分式传到 \(\sigma\)。最后，实际三维轴对称 \(\omega\) 的角向梯度中含 \(|\omega^\theta/r|\)，所以 \(\|\Omega\|_2\le\|\nabla\omega\|_2\le C\|\nabla^2u\|_2\)。全空间范数保持物理测度。

## 3. 对实际旧切片的 Hodge 界

\(G_\sigma(t)=S_b(t,\sigma)\Omega(\sigma)\) 具有物理 \(L^2\) 与 \(L^\infty\) 收缩。应用 NS-144 (144.4) 的三维 \(C|x-y|^{-2}\) 核，在半径 \(\rho\) 内用 \(L^\infty\)，外用 \(L^2\)，得
\[
\|U[G_\sigma]\|_\infty
\le C\inf_{\rho>0}\{\rho\|G_\sigma\|_\infty+\rho^{-1/2}\|G_\sigma\|_2\}
\le C\|G_\sigma\|_\infty^{1/3}\|G_\sigma\|_2^{2/3}.
\tag{3.1}
\]
这里 (144.4) 先用于光滑紧支撑近似。实际 \(rG_\sigma\) 的物理 \(L^2\) 在每个正规有限传播区间保持有限，由 \(\eta=rG_\sigma\) 方程的正则区间能量估计。截断后的 Hodge 速度梯度按涡量 \(L^2\) 收敛。近端 \(L^\infty\)、远端 \(L^2\) 使核绝对积分合法并可取极限，因而 (3.1) 也适用于这里的 \(G_\sigma\)。

再用 NS-152 (152.4) 的伴随 Nash \(L^2\to L^\infty\) 界，可以同时使用 \(\|G_\sigma(t)\|_\infty\le C(t-\sigma)^{-3/4}\|\Omega(\sigma)\|_2\)。将两个选择分别代入 (3.1)，得到
\[
\boxed{\quad
\|U[G_\sigma(t)]\|_\infty
\le C \min\{M^{7/3}D_\sigma^{1/3},\ M^2D_\sigma^{1/2}(t-\sigma)^{-1/4}\},
\qquad M=m(\sigma).
\quad}
\tag{3.2}
\]
这是实际齐次传播后的全空间 Hodge 上界。物理量 \(D_\sigma\) 在黏性一 NS 缩放下乘速度缩放的倒数，故 \(M^{7/3}D_\sigma^{1/3}\) 具有 \(U\) 所需的速度二次量纲。既有的跨尺度记忆估计常使用控制形变和空间紧性的前件，可对照 [Shahmurov 命题 5.3](https://arxiv.org/html/2610.24142v1)。

## 4. 整条轴上的近轴吸收与全空间门槛

写
\[
D_c^w(t)=\int w\big(r^2|\nabla F|^2+F^2/2\big)\,dA,\quad
P_c^w(a,T)=\int_a^T D_c^w(t)\,dt,\quad
N_k^w(t)=\int w H_k(t)r^2\,dA .
\]
由 (1.2)、(3.2)，有实际全空间上界
\[
|W_K^w(a,T)|\le C_0+
C\int_{\{t\in[a,T]:\,E_K(t)\ne\varnothing\}}\!
m(\sigma)^{7/3}D_\sigma^{1/3}\, N_k^w(t)\,dt .
\tag{4.1}
\]
在 \(D_c^w(t)>0\) 定义实际平方长度 \(L_w(t)^2=N_k^w(t)/D_c^w(t)\)，否则令其为零。式 (4.1) 的系数是
\[
m(\sigma)^{7/3}D_\sigma^{1/3}L_w(t)^2 .
\tag{4.2}
\]
固定 \(w=1\)、\(K(t)=2^{-J}m(t)\)，如果这个系数在实际 \(D_c(t)\,dt\) 下的晚期累计平均足够小，就能达到原全空间 \(P_c/12+C_J\) 测试。式 (4.2) 直接保留原全空间接收密度。得到它的小性仍需新的估计。

取 \(w\) 支撑于 \(r\le R/m(t)\)，对 \(z\) 任意。则 \(L_w(t)^2\le2R^2/m(t)^2\)。第一项给
\[
|W_K^w(a,T)|\le C_0+
C R^2\int_{\{t\in[a,T]:\,E_K(t)\ne\varnothing\}}
\left(\frac{m(\sigma)}{m(t)}\right)^2
(m(\sigma)D_\sigma)^{1/3}\,D_c^w(t)\,dt .
\tag{4.3}
\]
环量界使这个区域覆盖所有 \(|F|\ge\zeta m(t)^2\) 的实际接收点（取 \(R\ge\sqrt{G_*/\zeta}\)）。沿用原 \(H_k\) 测试，仅对这一批实际接收点取权。

在同一父解假设的首次不可续时刻，取固定速度单位 \(m_\circ=a^{-1/2}\) 和
\[
K_{\mathrm{pow}}(t)=m_\circ\big(m(t)/m_\circ\big)^{6/7}.
\tag{4.4}
\]
则 \(m(\sigma)^{7/3}/m(t)^2\le m_\circ^{1/3}\)。随着 \(t\uparrow T_*\)，(4.3) 中乘 \(D_c^w(t)\) 的系数一致趋零。具体地，若 \(\sigma\le b<T_*\)，则 \(m(\sigma)\) 有上界而 \(m(t)\to\infty\)。若 \(\sigma>b\)，取 \(b\) 充分晚，截点前半个峰值时间也处于任意预设晚段，物理尾 \(D_\sigma\) 统一趋小。有限物理总耗散支付的是后一个极限。于是对每个 \(R,\varepsilon>0\)，在同一父解有
\[
\boxed{\qquad
|W_{K_{\mathrm{pow}}}^{w}(a,T)|\le \varepsilon P_c^w(a,T)+C_{\varepsilon,R},
\quad 0\le w\le1,\quad \operatorname{supp}w\subset\{r\le R/m(t)\}.
\qquad}
\tag{4.5}
\]
常数独立 \(T\) 与同范围的接收权。整个结论允许轴向分布以及 AH 热龄发散。取 \(w\) 为该径向区的指示权，在对应贡献从 v0.45 的全空间查询中扣除后，余下集合保留原 \(1/3\) 的净功相对 \(P_c\) 的下极限。理由是 \(P_c^w\le P_c\)，\(\varepsilon\) 任意，原首次奇异假设下 \(P_c\to\infty\)。

同一个证明允许选 \(R(t)\) 在峰值单位缓慢增大。例如令 \(A(t)=m(\sigma)^{7/3}D_\sigma^{1/3}/m(t)^2\)，在空区间取零，按 (4.4) 有 \(A(t)\to0\)。可取 \(R(t)=\min\{(m(t)/m_\circ)^{1/2}, A(t)^{-1/4}\}\) 于充分晚段，零项的第二因子取无穷。则 \(R(t)\to\infty\)、\(R(t)/m(t)\to0\)，且 \(R(t)^2 A(t)\to0\)。所以可吸收的物理径向宽度超过任一固定峰值单位常数。

## 5. 实质进展评估与下一项

- 原固定倍增差的历史查询现已精确压缩为一张实际移动截点涡量切片的传播。式 (3.2) 把其近场强度联系到截点附近已经发生的真实物理耗散，并给出一个独立物理滞后的可选界。
- 证明针对的是峰值按 \(6/7\) 次幂分离的一部分历史及近轴接收区。它在整条轴和所有实际接收时刻成立，直接从全空间有符号预算中剔除相应子集。\(6/7\) 是本轮绝对 Hodge 估计给出的临界指数，锐性仍开放。
- 原固定 \(J\) 门槛的剩余成本已显示为 (4.2)。在 \(r=O(m(t)^{-1})\) 上，固定倍增差仍乘 \((m(\sigma)D_\sigma)^{1/3}\)，全空间则还取决于实际有效接收长度。v0.47 的正规有限窗族可以使缓冲的缩放物理耗散很大，长期同父情形需另取动力学信息。
- 下一有限项是对 (1.2) 同一经过传播的真实涡量切片，在 (1.2) 的真实伴随接收核上分部转移 \(\Omega(\sigma)=(\partial_z b^r-\partial_r b^z)/r\) 的导数。先核对轴边界、远端和有符号配对能否由实际速度支付，再检验固定幅值比。考核以原 \(H_k,P_c\) 的带符号累计功为准。原全空间 \(W_{\mathrm{远}}^{(J)}\le P_c/12+C_J\) 及首达分支仍开放。
- 手工解析，核对实际传播、卷积量纲、移动截点和物理缓冲。独立复核待做。在线 BRK 未公开 NS-01 同父历史契约，本轮数学输入固定在所列仓库版本。
