# 移动质量门的占用守恒与真实涡量边界迹

2026-12-09（Asia/Shanghai），NS-01 / Ξ。推导基准 main 77d062953434e60ffe5249c773c20cb49f703293；整合基准 d755ac1973694744b2f038a22b3434c75f8dce54。接 [#373 的真实源 Abel 分解](../xi-dynamic-abel-gate-edges-20261209/README.md)、[#372 的实际伴随](../xi-renewal-cut-hilbert-tail-20261209/README.md)和[原接收质量门](../hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md)，合并前回读并保留 [#375 的主线审查](../../ns-breakthrough-direction-audit-20261209.md)。

**本轮完成。** 对原质量门的移动出生边界，证明一个允许停滞、折返和重复穿越的精确占用恒等式。对早于接收档的出生区间，读取时长由门的累计滞后增量控制。结合真实 NS 的局部平滑与全涡量能量，得到该边界上的实际涡量平方迹上界，再将原有符号边界功压到一个明确的出生耗散—接收伴随乘积。这个乘积尚未由原临界预算支付。

另构造满足质量钟全部自洽定义的正 C¹ 标量质量曲线，其边界在一个旧时刻停留正时长。它检查“直接除以边界速度”的错误路径，不是真实 NS 历史或原门反例。本轮没有证明晚行小于 \(\kappa\)，没有结清 \(P_c/256+C\)。

## 1. 同一父解、原门和量词

保留三维全空间、无外力、黏性一、有限能量、环量有界的严格轴对称光滑强父解，以及所有正规终点 \(a\le T<T_*<\infty\)。所有传播由同一实际子午速度 \(b\) 生成。记
\[
 F=u^\theta/r,\quad G_0=\partial_zF^2,\quad
 G_k=\partial_z(F^2-k^2)_+,\quad \Omega=\omega_b^\theta/r,
\]
\[
 d\mu=r\,dr\,dz,\quad dm_5=r^3dr\,dz,\quad A=-\Delta_5,\quad
 \mathscr P h=r^2A^{-1}(h/r),\quad U=b^r/r.
\]
原固定 \(J\ge1,\ell\ge k>0\)、接收集合 \(B\)、出生门 \(\eta_t(s)\)、晚截点 \(b_0<\tau_\nu\) 及峰值记录全部保留：
\[
 m(t)=\max\{a^{-1/2},\sup_{0\le v\le t}\|u(v)\|_\infty\},\quad
 M_j=2^jm(a),\quad \tau_0=a,\quad
 \tau_j=\inf\{t\ge a:m(t)\ge M_j\}\ (j\ge1),
\]
\[
 \mathcal I_j=[\tau_j,\tau_{j+1}),\qquad n(t)=j\quad(t\in\mathcal I_j).
\]
未达到的端点取 \(T_*\)。原幅值门保证实际活跃对的 \(g=n-j\ge J\)。原临界量与物理耗散分开记：
\[
 D_c(t)=\int(r^2|\nabla F|^2+F^2/2)\,dr\,dz,\quad
 P_c(W)=\int_WD_c(t)dt,\quad
 \mathcal D(t)=\|\nabla u(t)\|_{2,\mu}^2.
 \tag{1}
\]
\(\int_0^{T_*}\mathcal D<\infty\) 不等于原临界支付。这里直接处理 #373 的原整时间组 \(\theta=1\)，不声称任意无界变差可测时间权也有有限门边界表示。

沿用原全空间接收质量，注意下式中额外的径向因子：
\[
 H_k(t)=(F^2-k^2)_+,\quad
 N(t)=\int rH_k(t)\,d\mu,\quad
 B_n=\int_{\mathcal I_n}N(t)dt,\quad
 Q_n(t)=\int_{\mathcal I_n\cap[a,t]}N(v)dv,\quad
 V_n(t)=\sqrt{B_nQ_n(t)}.
 \tag{2}
\]
这些 \(B_n\) 是同一父历史原完整接收档的质量；不随正规前缀 \(T\) 重算，不等同于 \(\int H_k\,d\mu\)。已有 \(\sum_n B_n<\infty\)，没有已知的 \(M_n^2B_n\) 一致小性。使用完整 \(B_n\) 仍是原来的事后分析，不宣称切换前可在线获得。

固定正规前缀中已达到的接收档 \(\tau_n\le T\) 和 \(j<n\)，令
\[
 K_{jn}=A_{\rm rec}2^{n-j},\quad
 d_{jn}(t)=K_{jn}V_n(t),\quad
 \sigma_{jn}(t)=t-d_{jn}(t),\quad t\in\mathcal I_n.
 \tag{3}
\]
原剩余质量门正是 \(s>\sigma_{jn}(t)\)，即
\(t-s<A_{\rm rec}2^{n-j}V_n(t)\)。其余原门继续保留；\(\sigma_{jn}\) 只是候选边界，只有实际决定活跃区间左端时才计入边界功。

## 2. 质量钟的正则性与不能除掉的速度

若 \(B_n=0\)，原接收查询几乎处处为零，该档不需使用下列商。设 \(B_n>0\)。因为 \(Q_n\) 非负、绝对连续且单调，\(\sqrt{Q_n}\) 也绝对连续。可先用 \(\sqrt{Q_n+\varepsilon}\) 的链式法则，再单调取极限验证。于是 \(d_{jn}\) 非减且绝对连续，\(d_{jn}(\tau_n)=0\)，并且在 \(Q_n>0\) 处
\[
 d_{jn}'(t)=\frac{K_{jn}B_nN(t)}{2V_n(t)}
           =\frac{K_{jn}^2B_nN(t)}{2d_{jn}(t)},\qquad
 \sigma_{jn}'(t)=1-d_{jn}'(t).
 \tag{4}
\]
零质量平台上导数按几乎处处的零值解释。这里没有 \(\sigma'\) 的正下界，也没有单调性。已有质量钟身份
\[
 \int_{\tau_n}^{T_n}\frac{N(t)}{V_n(t)}dt
 =2\sqrt{\frac{Q_n(T_n)}{B_n}}\le2,\qquad
 T_n=\min\{T,\tau_{n+1}\}
 \tag{5}
\]
仍按 \(Q_n>0\) 积分。它是原稿 (R.15)，不是本轮新增的一笔支付。

## 3. 精确占用守恒：旧出生的读取由滞后增量控制

本节对任何非减绝对连续 \(d\)、\(d(\alpha)=0\)、\(\sigma(t)=t-d(t)\) 成立。对任意有界 Borel 函数 \(\Phi\)，有有限测度恒等式
\[
 \boxed{\int_\alpha^\beta\Phi(\sigma(t))dt
 =\int_\alpha^{\sigma(\beta)}\Phi(s)ds
  +\int_\alpha^\beta\Phi(\sigma(t))\,dd(t).}
 \tag{6}
\]
中间项是有向积分。证明先取光滑紧支撑 \(\Phi\)，令 \(\Psi'=\Phi\)。绝对连续链式法则给
\[
 \Psi(\sigma(\beta))-\Psi(\alpha)
 =\int_\alpha^\beta\Phi(\sigma(t))(1-d'(t))dt.
\]
这正是 (6)。两边定义有限有符号 Radon 测度，故由光滑测试函数的唯一性扩展到有界 Borel 函数。没有作逆映射换元，也没有除以 \(\sigma'\)。

特别地，当 \(\Phi\ge0\) 支撑于旧出生区间 \((-\infty,\alpha)\) 时，中间有向积分非正，故
\[
 \int_\alpha^\beta\Phi(\sigma(t))dt
 \le\int_\alpha^\beta\Phi(\sigma(t))\,dd(t).
 \tag{7}
\]
不等式可对非负 Borel 函数单调取极限。对原 \(\alpha=\tau_n,\beta=T_n,d=d_{jn}\)，任何实际接收子集 \(\mathcal A\subset[\tau_n,T_n]\) 及旧出生 Borel 集 \(E\subset\mathcal I_j\) 都有
\[
 \boxed{
 |\{t\in\mathcal A:\sigma_{jn}(t)\in E\}|
 \le\int_{\tau_n}^{T_n}\mathbf1_E(\sigma_{jn}(t))\,dd_{jn}(t)
 \le K_{jn}V_n(T_n)\le K_{jn}B_n.}
 \tag{8}
\]
这覆盖停滞、折返及任意次重复穿越。旧时刻的占用测度可以含原子；(8) 不声称其对出生 Lebesgue 测度有有界密度。即使 \(\mathcal A\) 从晚窗或 \(\tau_\nu\) 才开始，也必须在右边使用原 \(\tau_n,Q_n\)，不能在截点重置质量钟。

式 (7) 是全档占用的比较，不是逐时 \(dt\le dd\)：折返后向前经过旧区间时可以有 \(d'<1\)。先前积累的滞后支付这次占用。另一个等价写法是
\[
 \int\Phi(\sigma)\,dd
 =\frac{K_{jn}^2B_n}{2}\int_{Q_n>0}
                 \Phi(\sigma(t))\frac{N(t)}{d_{jn}(t)}dt.
 \tag{9}
\]
这只是同一质量钟，不将 \(N/d\) 误称为已控制全部端点功的密度。

## 4. 同一 NS 父历史的移动涡量迹

将 #373 的记录迹推到档内任意实际出生时刻。可固定一个足够小的普适 \(\delta>0\)，令 \(\delta_j=\delta M_j^{-2}\)。对 \(s\in\mathcal I_j\)，
\[
 \boxed{\|\Omega(s)\|_{2,5}^2
 \le\mathcal D(s)
 \le C M_j^2\int_{s-\delta_j}^s\mathcal D(v)dv.}
 \tag{10}
\]
证明中的历史不能任意指定：在 \([s-2\delta_j,s]\) 上，实际速度至多 \(2M_j\)。由 \(m(a)\ge a^{-1/2}\)，缓冲起点为正。取 \(2\delta_j\) 小于 \(L^\infty\) mild 存在时间，应用 [Koch–Nadirashvili–Seregin–Šverák，命题 4.1，PDF 第11页](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf#page=11)，得到
\(\|\nabla u(v)\|_\infty\le C_\delta M_j^2\) 于 \([s-\delta_j,s]\)。

对全 NS 涡量而非单独子午分量取能量：
\[
 \mathcal D'(v)\le2\|\nabla u(v)\|_\infty\mathcal D(v),\qquad
 \|\Omega(s)\|_{2,5}^2=\|\omega_b^\theta(s)\|_{2,\mu}^2
 \le\|\nabla u(s)\|_{2,\mu}^2.
\]
先从任意 \(v\in[s-\delta_j,s]\) 向 \(s\) 使用 Gronwall，再在短窗平均，即得 (10)。轴正则以真实光滑 Cartesian 场解释；五维测度恰消去 \(\Omega=\omega_b^\theta/r\) 中的商，不新增轴边界项。忽略旋流对单独子午能量的源则不能证明 (10)。

只对已达到的非空出生档 \(\tau_j<T_*\) 定义
\[
 \widetilde{\mathcal I}_j=
 [\tau_j-\delta_j,\tau_{j+1}]\cap(0,T_*),\qquad
 e_j=\int_{\widetilde{\mathcal I}_j}\mathcal D(v)dv.
 \tag{11}
\]
原峰值倍增寿命下界
\(\tau_j-\tau_{j-1}\ge4c_dM_j^{-2}\)
使 \(\delta<c_d\) 时，\(j\ge1\) 的扩大档只落在
\(\mathcal I_{j-1}\cup\mathcal I_j\)；\(j=0\) 另保留一段真实的 \(a\) 前缓冲。因此
\[
 \sum_j e_j\le2\int_0^{T_*}\mathcal D(v)dv.
 \tag{12}
\]
式 (12) 也只对这些已达到的档求和；不能给未达到、按约定记作 \(T_*\) 的空档再加一个人工缓冲窗。这个有限重叠结论属于实际父历史。缓冲可能越过 \(b_0\)，不得将 (11) 改写成只在 \(W_T\) 内支付的 \(P_c(W_T)\)。

现在令 \(\mathcal A_{\nu jn}(T)\) 是该原质量边界实际成为活跃左端的接收时刻集：要求
\[
 t\in B\cap\mathcal I_n\cap[\tau_\nu,T],\quad
 \sigma_{jn}(t)\in\mathcal I_j\cap[b_0,\tau_\nu),\quad
 j<\nu\le n,\quad n-j\ge J,
 \tag{13}
\]
并保留全部其他原门。与其他边界相等时约定只归属一次；没有活跃区间的候选边界不计入。原门在每档至多一个区间，故每个 \(j,n,t\) 至多有一个这种左端。

由 (10) 和 Tonelli，对固定 \(v\) 要计数的旧出生集只是
\([v,v+\delta_j]\cap\mathcal I_j\)。应用 (8)，得到实际移动迹界
\[
 \boxed{\int_{\mathcal A_{\nu jn}(T)}
       \|\Omega(\sigma_{jn}(t))\|_{2,5}^2dt
 \le C K_{jn}M_j^2B_n e_j.}
 \tag{14}
\]
可用 \(V_n(T_n)\) 代替 \(B_n\) 加强。这里不需要边界速度非零或穿越次数有限。用于证明 (14) 的 \(v\) 全部属于 (11)；先保留双积分，再逐个 \(v\) 使用 (8)，没有用任意点采样去替代一个已知时间积分。

## 5. 原有符号质量边界功及尚欠接收费用

按 #373 保留实际读数
\[
 \mathcal J_t(s)=-\langle\Omega(s),
                     T_{s,t}\mathscr P G_k(t)\rangle_\mu
 =-\langle\Omega(s),\mathsf H_t(s)\rangle_5,
\]
\[
 \mathsf H_t(s)=S_b(t,s)^{\dagger_5}A^{-1}(G_k(t)/r)
              =r^{-2}T_{s,t}\mathscr P G_k(t),\quad
 k_g(c)=\frac{1-c^g}{g},\quad 0\le c<1.
 \tag{15}
\]
伴随仍是同一实际传播；五维伴随生成元中的 \(2U\) 不可漏去。它不是自由热伴随。对 (13) 的实际左边界，其有符号贡献精确为
\[
 \mathcal E_{\nu,\mathrm{mass}}^c(T)=
 -\sum_{j<\nu\le n}\int_{\mathcal A_{\nu jn}(T)}
          k_{n-j}(c)\mathcal J_t(\sigma_{jn}(t))dt.
 \tag{16}
\]
若边界恰在记录，使用活跃出生一侧的档权；只有 #373 的两侧共同活跃记录才能领取 \(\Delta k\) 增益。质量左端使用 \(k_g\)，不能全改成 \(1/[g(g+1)]\)。

定义一个未付的实际接收诊断量，不重命名原 \(B_n\)：
\[
 \mathcal H_{\nu jn}(T)=
 \int_{\mathcal A_{\nu jn}(T)}
            \|\mathsf H_t(\sigma_{jn}(t))\|_{2,5}^2dt.
 \tag{17}
\]
固定正规前缀上这些范数按 #372 的势空间和伴随定义有意义。仅在估计绝对值时用 Cauchy–Schwarz 和 (14)，有
\[
 \boxed{|\mathcal E_{\nu,\mathrm{mass}}^c(T)|
 \le C\sum_{j<\nu\le n} k_{n-j}(c)
       \sqrt{K_{jn}M_j^2B_n\,e_j\,\mathcal H_{\nu jn}(T)}.}
 \tag{18}
\]
(16) 保留符号，(18) 是一个可选的放松上界，会丢失跨对抵消。没有把带接收依赖的 \(\mathcal J_t(s)\) 当成只依赖 \(s\) 的 \(\Phi(s)\) 代入 (6)；也没有对 \(\mathcal J_t(\sigma(t))\) 求导后漏掉其接收时间导数。

源侧系数可以精确改写为
\[
 K_{jn}M_j^2B_n
 =A_{\rm rec}2^{-(n-j)}M_n^2B_n.
 \tag{19}
\]
这给出同父质量门的实在约束，但没有证明它小。原有效滞后只给
\[
 c_bM_j^{-2}\le t-s<K_{jn}B_n
 \ \Longrightarrow\
 2^{n-j}<(A_{\rm rec}/c_b)M_n^2B_n,
 \tag{20}
\]
是临界接收质量的必要下界，不能反过来当上界。

按 NS 缩放并同步缩放 \(k,\ell,a\)，\(B_n\) 的次数为 \(-2\)，\(M_j\) 为 \(1\)，\(e_j\) 为 \(-1\)，移动源迹平方积分为 \(-1\)，\(\mathcal H\) 为 \(1\)。所以 (18)、原边界净功和 \(P_c\) 均尺度不变。仅用 \(B_n\to0\) 或 \(\sum e_j<\infty\)，不能消去 \(M_n^2\)、实际伴随增长及跨 \(j,n\) 的累计。

## 6. 自洽质量钟能够停滞：一个范围明确的标量检查

取任意 \(K>0\)，在归一化接收区间 \(x\in[0,1]\) 置 \(B=3/(2K)\)，并定义
\[
 N(x)=\begin{cases}
 (8-44x+96x^2)/(3K),&0\le x\le1/4,\\
 (4x+2)/(3K),&1/4\le x\le1,
 \end{cases}
\quad
 Q(x)=\begin{cases}
 (8x-22x^2+32x^3)/(3K),&0\le x\le1/4,\\
 2(x+1/2)^2/(3K),&1/4\le x\le1.
 \end{cases} \tag{21}
\]
\(N\) 严格正且在接缝 C¹，\(Q'=N,Q(0)=0,Q(1)=B=\int_0^1N\)。因此确实使用 \(d=K\sqrt{BQ}\)，没有分别指定 \(B,Q,d\)。在 \(1/4\le x\le1\)，
\[
 d(x)=x+1/2,\qquad \sigma(x)=x-d(x)=-1/2.
 \tag{22}
\]
出生占用测度有质量 \(3/4\) 的原子；滞后增量推前测度在此也有相同原子。用接收质量 \(N(x)dx\) 加权仍保留正原子。前段令 \(P(x)=d(x)^2=4x-11x^2+16x^3\)，则
\[
 (x+1/2)^2-P(x)=(1-4x)^3/4,\quad
 (P')^2-4P=16(1-4x)^2(9x^2-4x+1).
 \tag{23}
\]
\(P'>0\) 且末尾二次式为正，所以 \(d'>1,\sigma'<0\) 于前段内部。边界先退入旧时刻，再在那里停留。

平移缩放到 \([\tau,\tau+h]\)、\(\tau>h\)，取
\(x=(t-\tau)/h\)、\(N_h(t)=N(x)\)、\(Q_h(t)=hQ(x)\)、
\(B_h=hB\)。于是 \(d_h=hd(x)\)，边界在
\(\tau-h/2\) 停留 \(3h/4\)。令 \(h=C_0M_j^{-2}\)，可使 \(B_h\) 随峰值变小，而归一化读取时长 \(M_j^2(3h/4)=3C_0/4\) 不小。

这只证明原质量钟定义本身不保证无停滞、可逆换元或临界占用趋零。没有构造产生 (21) 的真实 \(F,b\)，没有实现全部其他原门、峰值换档或首次奇异历史，也不否定可能来自完整 NS 动力学的更强约束。

## 7. 自审、文献对照和后续义务

| 审查点 | 结论与范围 |
| --- | --- |
| 起点与零质量 | (6) 依赖原接收档起点 \(d(\tau_n)=0\)。晚窗只是子集；零 \(Q\) 平台和 \(B_n=0\) 分开处理。 |
| 原子与重访 | (8) 比较完整推前测度，允许原子和任意重访；不假设边界单调、速度下界或有限穿越次数。 |
| 正负与依赖 | 有向积分的负号是旧出生占用比较的关键。(16) 的左端符号保持；实际读数依赖 \(s,t\)，不可用单变量恒等式直接搬运。 |
| 真实涡量迹 | (10) 用全 NS 涡量能量和正时间 mild 缓冲，(12) 保留邻档及 \(b_0\) 前的真实历史。自审将求和范围明确限为已达到的非空档，避免给未达到的 \(T_*\) 占位端点添加缓冲。 |
| 范数与尺度 | 使用 \(\Omega\) 的五维平方范数；伴随包含 \(2U\)。(18) 两种迹的缩放相反，乘积临界；物理耗散有限不支付接收临界质量。 |
| 单次费用 | #373 的全部端点与内部项仍合成同一净作用。各边界不分别领取接收负自能、阈值修正、#359 核恢复或一整份 \(P_c\)。 |
| 辅助模型 | (21) 只验证质量钟几何，不是真实 NS 或全部原门的实现，也不是原任务反例。 |

定向对照：[Kuwert 的几何测度论讲义，定理8.6／8.9](https://home.mathematik.uni-freiburg.de/analysis/GeometrischeMTheorie_SoSe23/skript.pdf#page=60)中的面积／余面积公式保留 Jacobian 和多重性，并不直接允许在停滞点除以速度。本稿用绝对连续链式法则直接证明 (6)，无需在 \(Q_n=0\) 附近假设全局 Lipschitz。mild 平滑采用上述 KNSS 命题4.1；原质量钟已有 (R.15)，真实涡量迹来自 #373 的同一能量链。通用链式法则、能量与面积公式不作原创主张；没有完成此组合的新颖性确认。

[辅助脚本](check.py)与[复算输出](check.json)完成30项命名检查，含60组精确多项式占用身份、72组旧区间／原子比较，以及 (21)–(23) 的自洽、接缝、左端功符号和尺度。算例是 retrospective 代数检查，不认证连续 NS 平滑、Tonelli 估计或原门可实现性。没有 NS 模拟、独立同行评议、完整 Lean 认证或新增形式验收。

与并发 #375 衔接：(18) 是新得到的真实移动迹所给的辅助正包络，没有给可单独认领的原预算份额。不能因这个包络仍大，就把原问题替换为“所有分组的平方都小”；同接收的正负抵消可能恰是需要保留的量。也不把已知 #204 的漂移／缺陷身份再记成新增动力学。

下一有限任务：固定同一晚截点和同一批实际接收，以 #204 (6)／#375 (A) 的完整原门净额为验收对象，实际检验质量边界项与其余原端点、内部项合计后的沿接收投影及反对称贡献是否能支付小量。若使用 (18)，须另外支付 (17)、(19) 的临界累计，并明确全部互补项如何承担剩余额；不继续只增加一个未付正包络。不能再把“移动采样占用未写明”当成唯一阻塞。其他固定／移动门边界、#373 的传播后内部范数、原 \(P_c/256+C\)、晚行 \(\le\kappa\)、对角／相邻项、全部前缀、首次奇异排除、续解及同族 Hall 均仍开放。

BRK state／contract／frontier 本轮会话终止，无法刷新；未把历史快照写成当前验收，未恢复节点或新建形式任务。静态三个 minimax 消费者、NS-127 形式证书、Gaussian 历史修复与未完成形式组合维持既有范围。
