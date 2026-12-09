# Ξ 中频环量切向约消与四次旋流延拓判据的出生半径约化

2026-12-09（Asia/Shanghai），NS-01。基准 main dab1ec6bca1b06fc36ce244a464db4ac4aaaa252。采用三维全空间、无力、黏性一、有限能量的同一严格轴对称强解，记 $T_*$ 为待延拓的有限终点。沿用原假设 $\Gamma_*\ge\sup_{a\le t<T_*}\|\Gamma(t)\|_\infty<\infty$，$a$ 为固定正规截点。记 $d\mu=r\,dr\,dz$、$f=u^\theta$、$F=f/r$、$\Gamma=rf=r^2F$、$b=(u^r,u^z)$、$U=b^r/r$、$A=-L_5$、$L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}$。下文的四次旋流判据使用文献中的强 Sobolev 类。

## 1. Ξ 中频的真实剪切只读取环量切向变化

取 [#380 (10)–(11)](../xi-signed-axial-frequency-band-20261209/README.md) 的同一个实际窗 \(W=[b_0,T]\)、原接收、出生权和中频过滤。以 \(p(v)\) 表示按 \(t\) 聚合后的物理伴随，
\[
p(v)=\int_v^T T_{v,t}\mathscr P\!\left[\int_{b_0}^{v}
               w_t(s)m_s(D_z)G_k(t)\,ds\right]dt .
\]
沿用 #380 的 \(\Sigma=D_b\partial_z(F^2)\)，其中 \(D_b=\partial_v+b\cdot\nabla-L_5\)。式 (10) 的中频余额精确是
\[
 \int_{b_0}^T\langle \Sigma(v),p(v)\rangle_\mu\,dv
          -\frac34\int_W\|Q_t\|_{\mathscr H}^2\,dt .
\tag{1}
\]
负自能按原中频加权一次。实际旋流演化给
\[
 \Sigma=-2\partial_z|\nabla F|^2-4\partial_z(UF^2)
                          -(\partial_z b)\cdot\nabla F^2 .
\]
对原物理伴随，输运项合计可写为
\[
 \boxed{\;
 \langle\Sigma,p\rangle_\mu
 =2\int|\nabla F|^2 p_z\,d\mu
 -2\int \frac{U\Gamma}{r^2}
       (\Gamma_z p_r-\Gamma_r p_z)\,dr\,dz .
 \;}
\tag{2}
\]
证明由物理无散 \(\partial_r(rb^r)+\partial_z(rb^z)=0\) 得
\(\partial_z b=(rU_z,-2U-rU_r)\)。将源的导数移到 \(p\)，在 \(dr\,dz\) 中，压缩与剪切的被积函数成为
\[
 \frac{\Gamma^2}{r^2}(U_zp_r-U_rp_z)+\frac{2U\Gamma^2}{r^3}p_z .
\]
将 \(U_z,U_r\) 分部积分，\(p_{rz}\) 两项相消，导数落在 \(r^{-2}\) 上的项抵掉第二项。也可将 (2) 中的 \(p=r^2\psi\) 展开，逐项还原 [#204 (6)](../true-terminal-drift-and-circulation-defect-20261204.md) 的整体反号。此处沿用其轴端与远端截断，以及 #380 (11) 的正规前缀聚合。这一步的增量是以聚合后的**物理伴随**直接读出切向作用。

在 \(|\nabla\Gamma|>0\) 的区域，定义沿环量等值线的单位切向量 \(\tau_\Gamma=(\Gamma_z,-\Gamma_r)/|\nabla\Gamma|\)。局部余面积公式把第二项写成
\[
 -2\int \gamma\int_{\Gamma=\gamma}
      (U/r^2)\,\partial_{\tau_\Gamma}p\,d\mathcal H^1\,d\gamma .
\]
在任一光滑闭合分支上，可以从 \(U/r^2\) 中减去该分支上的任意常数。若 \(p\) 局部是 \(\Gamma\) 的函数，压缩与剪切在该区域的合计为零。真实扩散项 \(2\int|\nabla F|^2p_z\,d\mu\) 仍有符号，(1) 仍需合计检验。已知实际光滑切片上的耗散投影可以取两种符号，完整原门的跨时累计需要额外估计。[#364 符号检验](../xi-source-defect-sign-audit-20261209/README.md)

同一原窗的 \(P_c\) 余额仍待决。依照 [#375 复盘约定](../../ns-breakthrough-direction-audit-20261209.md)，以下检验直接通往延拓的四次旋流判据。

## 2. 在四次旋流的原读数中切分源的产生半径

沿用 [Shahmurov, arXiv:2610.24142v1](https://arxiv.org/html/2610.24142v1) 定理 1.1 的非零旋流分支。设 \(V_4=\int f^4d\mu\)，\(\pi_4=f^4d\mu/V_4\) 是实际接收概率测度，且
\[
 D_4=3\int f^2|\nabla f|^2d\mu+\int f^4/r^2\,d\mu .
\]
令 \(G_{\rm src}\) 是从 \(a\) 的零初值在全段真实 \(b\) 下由 \(\partial_z F^2\) 生成的 \(G=\omega^\theta/r\) 分量，\(U_{\rm src}=-\partial_z A^{-1}G_{\rm src}\)。原判据使用
\[
 N_a(t)=\int_a^t[-\langle U_{\rm src}(v),\pi_4(v)\rangle-D_4(v)/V_4(v)]\,dv .
\]
在 \(\tau=\log((T_*-a)/(T_*-t))\) 时钟下，\(dt=(T_*-a)e^{-\tau}d\tau\)，所以定理 1.1 的续解条件是
\[
 \lim_{S\to\infty}\frac1S\int_0^S\exp\{8N_a(t(\sigma))-\sigma\}\,d\sigma=0 .
\tag{3}
\]
文献已分开 \(a\) 时刻的继承项，并给出生成源与实际接收的精确伴随式。以下切分针对 \(a\) 之后实际生成的源，所有接收仍使用同一个 \(\pi_4\)。

取 \(L=\sqrt{T_*-a}\)、\(\ell_n=L2^{-n}\)、\(t_n=T_*-\ell_n^2\)、\(I_n=[t_n,t_{n+1})\)。设 \(c_m\ge1\)，且 \(R_m=L2^{-3m/4}c_m\) 严格减至零。半径壳为 \(\mathcal A_0=[R_0,\infty)\) 和 \(\mathcal A_m=[R_m,R_{m-1})\)（\(m\ge1\)）。只量产生源时所在半径，定义
\[
 E_m=\int_a^{T_*}\int_{r\in\mathcal A_m}F^2\,d\mu\,ds,\qquad
 \sum_m E_m=D_\angle:=\int_a^{T_*}\int F^2\,d\mu\,ds<\infty .
\]
\(D_\angle\) 是实际角向梯度耗散，属于物理能量等式。令
\[
 D_b g_m=\partial_z(\mathbf1_{\mathcal A_m}(r)F^2),\qquad
 g_m(a)=0,\qquad U_m=-\partial_z A^{-1}g_m.
\]
所有标签从同一 \(a\) 积分，在切换接收块时继续用此前产生并传播的全部源。在 \(I_n\) 上定义 \(U_{\rm ext}=\sum_{m\le n}U_m\) 与 \(U_{\rm in}=U_{\rm src}-U_{\rm ext}\)。因此每次接收时的内侧项是从 \(a\) 到该时刻、在 \(r<R_n\) 产生并经真实漂移到达接收的源。以 \(N_{\rm in}\) 表示将原 \(N_a\) 中的 \(U_{\rm src}\) 换成 \(U_{\rm in}\) 的积分，原 \(D_4/V_4\) 全额保留一次。

## 3. 外侧源的全前缀估计

用物理 \(d\mu\) 对 \(g_m\) 作 \(L^2\) 能量估计。漂移积分因为物理无散而消失，\(L_5\) 给通常梯度耗散和有利的轴端项 \(\int |g_m(0,z)|^2dz\)。源配对是 \(-\int \mathbf1_{\mathcal A_m}F^2\partial_z g_m\,d\mu\)。先作光滑径向逼近，用能量稳定性还原径向切分。于是
\[
 \sup_{a\le v<T_*}\|g_m(v)\|_{2,\mu}^2+
    \int_a^{T_*}\|\nabla g_m\|_{2,\mu}^2\,dv
 \ \le C\Gamma_*^2R_m^{-4}E_m,
\tag{4}
\]
其中 \(|F|\le\Gamma_*/r^2\) 用在产生源的位置。

Hodge 插值 \(\|U_g\|_\infty\le C\|g\|_{2,\mu}^{1/2}\|\nabla g\|_{2,\mu}^{1/2}\) 也可直接由核验证。五维一阶势核至多 \(CD^{-4}\)，其中 \(D^2=(r-\rho)^2+(z-w)^2+2r\rho(1-\cos\vartheta)\)。四维横向角积分的权是 \(\rho^3\sin^2\vartheta\)。当 \(\rho\le2r\) 时由角向项、当 \(\rho>2r\) 时由径向差得 \(\rho^2\sin^2\vartheta\le4D^2\)。因此核作用被三维物理空间的 \(|x-y|^{-2}\) 作用于 \(|g|\) 控制。以距离 \(h\) 分近远两部分，三维 Hölder 给 \(C(h^{1/2}\|g\|_6+h^{-1/2}\|g\|_2)\)。用物理 Sobolev 并对 \(h\) 优化即可。此证明先适用于紧支撑光滑径向数据，再由物理 \(H^1\) 稠密性延拓至 (4) 的标签。

由 (4)、实际接收质量为一和 Hölder 时间积分，对于 \(J\subset I_n\)，
\[
 \int_J\!|\langle U_m,\pi_4\rangle|\,dv
 \le C\Gamma_* |I_n|^{3/4}R_m^{-2}\sqrt{E_m}.
\]
更精确的右端可取 \(|J|^{3/4}\)。令 \(e_n=\int_{I_n}|\langle U_{\rm ext},\pi_4\rangle|\,dv\)，代入 \(|I_n|=3\ell_n^2/4\) 得
\[
 e_n\le C\Gamma_* L^{-1/2}\sum_{m\le n}
       2^{-3(n-m)/2}c_m^{-2}\sqrt{E_m}.
\tag{5}
\]
几何核来自同一实际出生壳在不同接收尺度上的读数，求和先对每个壳累加其全部接收系数，再使用那一份 \(E_m\)。任何停在 \(I_N\) 内的前缀都满足
\[
 |N_a(t)-N_{\rm in}(t)|
 \le\sum_{n\le N}e_n
 \le C\Gamma_*L^{-1/2}\sum_{m\le N}c_m^{-2}\sqrt{E_m}.
\tag{6}
\]

- **临界幂次。** \(c_m=1\) 给 \(R_n=L^{1/4}\ell_n^{3/4}\)。由 \(\sum_m E_m<\infty\)，将 (6) 的求和拆为固定有限段和任意小的尾能量，得到 \(|N_a-N_{\rm in}|=o(\sqrt{\tau})\) 对所有前缀成立，因为 \(\tau(t_n)=n\log4\)。所以 \(N_{\rm in}\le(1/8-\delta)\tau+C\)（\(\delta>0\)）足以续解，\(N_{\rm in}\le\tau/8-d\sqrt{\tau}+C\)（\(d>0\)）也足以续解。
- **有界误差与精确等价。** 若 \(\sum_m c_m^{-4}<\infty\)，Cauchy–Schwarz 给
\[
 \sup_{a\le t<T_*}|N_a(t)-N_{\rm in}(t)|
 \le C\Gamma_*L^{-1/2}\sqrt{D_\angle}
          \big(\sum_m c_m^{-4}\big)^{1/2}.
\tag{7}
\]
例如取 \(c_m=(1+m)^\gamma\) 且 \(1/4<\gamma<3/4\)，故 \(R_n=L^{1/4}\ell_n^{3/4}(1+n)^\gamma\)。式 (3) 里用原 \(N_a\) 或内侧 \(N_{\rm in}\)，两个正被积函数的比值上下都有固定正常数界，零 Cesàro 平均完全等价。因此，若原解不能续解，就存在有限 \(C\) 和趋近 \(T_*\) 的时刻使 \(N_{\rm in}\ge\tau/8-C\)。
- **对数的临界指数。** \(c_m=(1+m)^{1/4}\) 给 \(|N_a-N_{\rm in}|=o(\sqrt{\log(2+\tau)})\)，仍由固定有限段及尾能量得出。由总角向能量推得 (7) 的论证要求 \(c_m^{-2}\in\ell^2\)，因为在有限壳上可取 \(\sqrt{E_m}\) 与 \(c_m^{-2}\) 成正比。该算术边界只约束 (6) 的上界方法。

## 4. 实质进展与下一项

式 (7) 把一个**等价**的现有延拓判据约化到收缩的近轴出生区域。这里的外侧源包括在更早时刻产生、后来仍进入实际接收的部分，实际传播全段保留。整个外侧历史的有限累计来自物理能量，原四次负项保持原样。切分半径在晚期仍大于抛物半径 \(\ell_n\)，而 (7) 中的结论针对四次旋流的原消费者。

下一项在同一个固定截点和 \(\pi_4\) 下，使用文献命题 6.5–6.7 的有符号伴随，将 \(r<R_{n(v)}\) 权放在每个接收 \(v\) 的实际产生端上。检验内侧的压缩与原四次耗散合计是否有全前缀 \(1/8\) 严格斜率缺口，或直接验收 (3)。内侧含固定时刻后产生的早期近轴源，接收换档不重置源。Ξ 的中频余额、\(P_c/256+C\)、原续解桥和同族 Hall 保持开放。

证据范围为内部连续解析推导与外部预印本定理。有限复算检验 10,935 组物理输运恒等式的整数系数和 13,122 组几何卷积的有理前缀。连续部分待独立复核，本轮未新增 Lean 验收。BRK 在线读取返回 429，本轮无法刷新可信验收状态。
