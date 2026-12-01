# 径向加权热投影的端点障碍与固定早期源支付

2026-12-02（Asia/Shanghai），NS-01。解析基准 main：83fc472fe255a008cf703277d0fe4a4bfb2f5799；整合基准：3d7ed11feb609cca66f4283faf1c180e18206e49。接续 [v0.54 的原端点与输运](xi-v054-long-lag-signed-endpoints-transport-20261201.md)及[同父输运薄层稿](long-lag-terminal-transport-reduction-20261201.md)。已读取并保留并发 [v0.56](xi-v056-outward-radial-cancellation-20261202.md)、[v0.57](xi-v057-comparable-radial-shell-survival-20261202.md) 的径向配对主轨；本稿不占 Ξ 新版本。

本轮证明原轴对称径向终端上的单项加权热界，给出其 \(L^1\) 端点的真实对数远场障碍，并分别支付固定早期出生子查询的热端点和全部输运。由此，原长滞后功可在有界误差内只保留固定截点之后的出生与近接收终点输运。完整父漂移及一次实际当前涡量扣除继续保留，原 \(P_c/48+C_J\) 上界仍未证明。

证据为内部解析、自审、另写的符号及有限精确诊断；没有新增 Lean、NS 模拟、独立同行评审或原创性确认。[核算源码](weighted-heat-old-source-20261202/exact-weighted-heat-checks.py)、[结果](weighted-heat-old-source-20261202/exact-weighted-heat-checks.json)、[来源绑定](weighted-heat-old-source-20261202/evidence-binding.json)、[复核范围](weighted-heat-old-source-20261202/review-verification.json)分别保存。

## 1. 原对象与本轮更正的范围

沿用黏性一、三维全空间、无外力、有限能量、严格轴对称强父解，既有轴正则、高阶 Sobolev、衰减及合法积分假设。固定正规 \(a\)、阈值 \(0<k\le\ell\)、原 \(J,K,\gamma\) 与时间筛选，先在 \(a\le T<T_*\) 推导。有限 \(T_*\) 仅作为既有条件首次不可续分析的上端，不宣称存在奇异解。
\[
 d\bar x=dx/(2\pi)=r\,dr\,dz,\quad
 F=u^\theta/r,\quad G_0=\partial_zF^2,\quad
 \Omega_b=\omega_b^\theta/r,\quad
 L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}.
\]
原 \(D(a,T)=\int_a^T\|\nabla u\|_2^2dt\le E_0\)、\(E_0=\|u(0)\|_2^2/2\)，原 \(D_c=\int(r^2|\nabla F|^2+F^2/2)drdz\)、\(P_c=\int D_c\) 均不改变。终端仍为 \(\phi_t=w(t)H_k(t)\)，\(H_k=(F^2-k^2)_+\)、\(0\le w\le1\)，对接收空间轴对称，允许原全空间 \(w=1\)。令
\[
 N_\phi(t)=\int r\phi_t\,d\bar x,\quad
 \mathcal M_0=\int_a^{T_*}\|\phi_t\|_1dt\le D(a,T_*),\quad
 \mathcal M_1=\int_a^{T_*}N_\phi(t)dt
 \le\sqrt{2E_0(T_*-a)D(a,T_*)}.
\tag{L.1}
\]
以下空间范数用 \(d\bar x\)，而标准卷积核用 \(dx\)；归一化只进入通用常数。

**明确更正。** 前稿（合入 f6a26d47c8839ba9088831b5847884d8bbf3e95e）(T.8) 后“第二项不能删除”的表述过强。该项在当时未利用角向零均值的绝对核证明中出现；本稿证明原终端类可借角向抵消获得单项界。旧 (T.8) 数值上界及其固定距离支付仍成立。保留旧稿和核算，不回写历史以掩盖更正。

## 2. 角向零均值给出的单项径向加权界

令 \(K_d\) 为 \(e^{d\Delta_3}\mathbb P\) 的矩阵核，\(\mathbb P\) 是三维 Leray 投影。自由核满足
\[
 |K_d(x)|\le C(|x|+\sqrt d)^{-3},\qquad
 |\nabla K_d(x)|\le C(|x|+\sqrt d)^{-4}.
\tag{L.2}
\]
直接依据高斯积分公式，亦见 [KNSS §3 (3.7)、(3.9)–(3.10)](https://arxiv.org/html/0709.3599v1)。这是自由热参考，不是实际漂移的新增 Gaussian 空间估计。

对任意轴对称标量 \(\phi\in L^1(d\bar x)\)，另设 \(\int r|\phi|\,d\bar x<\infty\)。先对紧支撑数据证明，再在这两个 \(L^1\) 范数下逼近，输出与通常热投影一致。对于 \(1<p<\infty\)，有
\[
 \boxed{\quad
 \|r e^{d\Delta_3}\mathbb P(\phi e_r)\|_p
 \le C_p d^{-\alpha_p}\int r|\phi|\,d\bar x,
 \qquad \alpha_p=\tfrac32(1-1/p),\quad d>0.
 \quad}
\tag{L.3}
\]
\(p=\infty\) 也成立，取 \(\alpha_\infty=3/2\)。终端无需在轴上组成光滑向量场。

**逐圆周证明。** 固定接收圆周 \(y=(R\cos\theta,R\sin\theta,\zeta)\)，令
\[
 A_{d,R,\zeta}(x)=\frac1{2\pi}\int_0^{2\pi}
 K_d(x-y)e_r(\theta)d\theta,\qquad y_0=(0,0,\zeta).
\]
角平均 \(\int e_r(\theta)d\theta=0\)，所以可减去 \(K_d(x-y_0)\)。记 \(\alpha=\alpha_p\)。由 (L.2) 的缩放和尾部积分，
\[
 \|K_d\|_p\le C_pd^{-\alpha},\quad
 \|\nabla K_d\|_p\le C_pd^{-\alpha-1/2},\quad
 \||x_\perp|\nabla K_d\|_p\le C_pd^{-\alpha}.
\]
当 \(R\le\sqrt d\)，沿圆心到圆周的线段取差，并用
\(r_x\le|x_\perp-\tau R e_r(\theta)|+R\)，得
\[
 \|rA_{d,R,\zeta}\|_p
 \le C_pR(d^{-\alpha}+R d^{-\alpha-1/2})
 \le2C_pR d^{-\alpha}.
\]
当 \(R\ge\sqrt d\)，在 \(|x-y_0|\le2R\) 内直接用 \(r_x\le2R\) 与 \(K_d\) 的 \(L^p\) 界。外区由角均值和梯度界给
\[
 |rA_{d,R,\zeta}(x)|\le C R|x-y_0|^{-3}.
\]
其 \(L^p\) 尾范数至多 \(C_pR^{3/p-2}\)，且
\(R^{3/p-2}\le R d^{-\alpha_p}\)。\(p=\infty\) 用相应上确界。故每个圆周都满足 \(\|rA\|_p\le C_pR d^{-\alpha_p}\)。最后对 \(\phi(R,\zeta)R\,dR\,d\zeta\) 作 Minkowski，正好得到 (L.3) 的原径向一阶矩。

特别是原 \(V_t^0(v)=-e^{(t-v)\Delta_3}\mathbb P(\phi_te_r)\) 满足
\[
 \|rV_t^0(v)\|_{6/5}\le C(t-v)^{-1/4}N_\phi(t),\qquad
 \|rV_t^0(v)\|_2\le C(t-v)^{-3/4}N_\phi(t).
\tag{L.4}
\]
这里没有将径向乘子与投影交换，也没有删除实际所需的权重；新增输入是先做角向抵消。

## 3. \(p=1\) 的对数障碍及实际接收者范围

单项界不延拓为全空间强 \(L^1\) 界。取非零、非负、紧支撑轴对称 \(\phi\)，令 \(h=\phi e_r\)。在标准 \(dx\) 下，
\[
 \int h\,dx=0,\qquad
 \int y_kh_j(y)dy=A\operatorname{diag}(1,1,0)_{jk},\quad
 A=\pi\int r^2\phi(r,z)drdz=\pi N_\phi>0.
\]
对固定 \(d>0\)，热投影核的远场为
\(K_{d,ij}(x)=\partial_i\partial_j(4\pi|x|)^{-1}\) 加指数小项。用一阶矩展开、\(\sum_j\partial_jK_{d,ij}=0\) 及紧支撑二阶矩，得到
\[
 e^{d\Delta_3}\mathbb P h(x)
 =A\nabla\partial_{zz}(4\pi|x|)^{-1}+O(|x|^{-5}).
\tag{L.5}
\]
在赤道方向 \(x=(R,0,0)\)，主项径向分量为 \(3A/(4\pi R^4)\)。因此在一块固定的赤道开锥上，充分大 \(R\) 时
\[
 r_x\left|e^{d\Delta_3}\mathbb P h(x)\right|
 \ge cN_\phi |x|^{-3},\qquad
 \int_{|x|<L}r_x\left|e^{d\Delta_3}\mathbb P h(x)\right|d\bar x
 \ge cN_\phi\log L-C.
\tag{L.6}
\]
故 \(\|r e^{d\Delta_3}\mathbb P h\|_1=\infty\)。热参考 \(V^0\) 多一个负号，不改变绝对值结论。

这也使 (L.3) 的最佳常数在 \(p\downarrow1\) 至少按 \((p-1)^{-1/p}\) 增长。反向，上述核积分与圆周证明中的最坏尾积分是 \(\int_1^\infty R^{2-3p}dR=[3(p-1)]^{-1}\)，所以在任意固定 \(1<p\le3/2\) 区间可取 \(C_p\le C(p-1)^{-1/p}\)。此常数阶只针对本热参考算子，不升级为原静态论文的新 minimax 结论。

端点障碍可以出现在真实 NS 接收者上：取离轴紧支撑光滑 \(F_0\)，某开集上 \(|F_0|>k\)，令实际初值 \(u_0=rF_0e_\theta\)。它光滑、无散、有限能量；局部强解保持轴对称。充分小正终点 \(t\) 上，\(F(t)\) 与 \(F_0\) 一致接近，\(H_k(t)\) 非零且紧支撑。该一致性由高阶强解时间连续性及轴上旋流消失得到，特别是 \(\|F(t)-F_0\|_\infty\le C\|u(t)-u_0\|_{W^{1,\infty}}\)。取 \(0<d<t-a\) 后，(L.6) 适用于这份实际终端。紧支撑与有限矩已足够展开，不要求 \(H_k\) 在阈值面光滑。

因此不能用 \(\|b\|_\infty\|Y/r\|_\infty\|rV^0\|_1\) 作为一般有限的全空间费用。实际 \(b\) 仍有空间可积性；此障碍不否定原有符号累计目标、其它估计或整个输运路线。

## 4. 固定早期出生子查询的热端点与输运支付

固定早期源的原净功有限性已有 v0.51 的核界作为依据。本节补的是两项分解各自的有限界，以及早期源近终点输运绝对趋零的估计；不将已知净功有限性重新计作原 NS 闭合。

保持 v0.54 原时间门 \(\chi_t(s)=\mathbf1_{S(t)}(s)\)。对任意这样的时间门 \(\lambda_t(s)\)，定义同父零初值标签
\[
 \Omega_{\lambda,t}(v)=\int_a^v S_b(v,s)\lambda_t(s)G_0(s)ds,\qquad
 Y[\lambda]_t(v)=r[\Omega_{\lambda,t}(v)-\lambda_t(v)\Omega_b(v)]e_\theta.
\tag{L.7}
\]
\(\mathcal H[\lambda]\) 是该门的原真实切片热端点差，\(\mathcal R[\lambda]=\iint\langle b\times Y[\lambda],V^0\rangle_3\)。它们对时间门线性；这不适用于任意出生空间门。

固定 \(a<\sigma<T_*\)，设 \(\chi_t^-(s)=\chi_t(s)\mathbf1_{s\le\sigma}\)、\(\chi_t^+(s)=\chi_t(s)\mathbf1_{s>\sigma}\)。将 \(q=\chi_t^-(v)\) 冻结，按前稿 (T.3) 的同父方程，用 [NS-152 §3](../radial-stretch/NS-152-high-amplitude-source-20261129.md) 的实际 \(L^\infty\) 收缩得
\[
 \sup_{t,v<T_*}\|Y[\chi^-]_t(v)/r\|_\infty
 \le M_\sigma:=\|\Omega_b(a)\|_\infty+
                \int_a^\sigma\|G_0(s)\|_\infty ds<\infty.
\tag{L.8}
\]
若 \(v\le\sigma\)，冻结后的全部源都在该正规前缀内；若 \(v>\sigma\)，\(q=0\)，只剩已选早期源。系数绝对值至多一，不乘源区间数量。既有高阶正规切片保证 \(M_\sigma\) 有限；没有假定其在 \(\sigma\uparrow T_*\) 时统一有界。

用 (L.4)、物理 Sobolev \(\|b(v)\|_6\le C\|\nabla u(v)\|_2\) 及时间 Cauchy–Schwarz，令 \(\tau_*=T_*-a\)，有
\[
\begin{split}
 \int_a^T\!\int_a^t
 |\langle b(v)\times Y[\chi^-]_t(v),V_t^0(v)\rangle_3|dvdt
 &\le C M_\sigma\tau_*^{1/4}\sqrt{D(a,T_*)}\,\mathcal M_1<\infty.
\end{split}
\tag{L.9}
\]
如果只积分 \(0<t-v<\rho\)，右侧的 \(\tau_*^{1/4}\) 可换成 \(\rho^{1/4}\)，对全部正规终点一致。因此固定早期出生子查询的近终点输运也随 \(\rho\downarrow0\) 绝对趋零。这未删除父漂移中的早期历史。

另令 \(N_\sigma\) 为实际峰值档与 \([a,\sigma]\) 相交的数量，有限。若原峰值起量为零，则从 \(a\) 起父解为零，所有查询平凡。非零情形中，原每档出生门至多一个区间，截于 \(\sigma\) 后仍如此，所有端点不晚于 \(\sigma\)。因实际 \(b(s)\) 无散，投影可在配对中移到它上面，热 \(L^\infty\) 收缩给
\[
 |H_t^0(s)|=|\langle e^{(t-s)\Delta_3}b(s),\phi_te_r\rangle_3|
 \le m(\sigma)\|\phi_t\|_1,
\]
故
\[
 \sup_{T<T_*}|\mathcal H[\chi^-](a,T)|
 \le 2N_\sigma m(\sigma)\mathcal M_0<\infty.
\tag{L.10}
\]
这是同一早期子查询的两项上界，不是两份独立物理容量。共有截点 \(\sigma\) 在完整热端点差里先精确抵消，再按实际子查询使用有限估计。

## 5. 对原合计消费者的精确缩减及读取权

先沿用 v0.54 对完整门的一次固定低源修正，之后只在线性全平方源上切分。由 \(\chi=\chi^-+\chi^+\)，
\[
 \mathcal H[\chi]=\mathcal H[\chi^-]+\mathcal H[\chi^+],\qquad
 Y[\chi]=Y[\chi^-]+Y[\chi^+].
\]
两项的当前涡量系数相加正好为 \(-\chi\Omega_b\)，没有扣两遍。结合 (L.9)–(L.10) 与前稿对任意时间门的固定回溯距离支付，得到
\[
 \boxed{\quad
 W_{\rm long}^{\ell,w}(a,T)
 =\mathcal H[\chi^+](a,T)
   +\mathcal R_{<\rho}[\chi^+](a,T)+O_{\sigma,\rho}(1),
 \quad T<T_* .\quad}
\tag{L.11}
\]
\(\sigma<T_*\)、\(\rho>0\) 均在取终点极限前固定。原全空间 \(w=1\) 的验收式相应仍为右侧两项合计不超过 \(P_c/48+C_{J,\sigma,\rho}\)，与已付短出生滞后相加才回原 \(P_c/24\) 门槛。

“只保留截点后出生”描述的是源查询。\(b\) 与 \(\Omega_b\) 始终为原完整实际父场；不能把 \(Y[\chi^+]\) 的扣除项改成在 \(\sigma\) 清空初值的另一个涡量。这个区分同时保持同父历史与原消费者，未证明自主历史交接。

为指明本估计路线中仍未支付的读取权，记 \(g(v)=\|\nabla u(v)\|_2\)、\(G_\infty(s)=\|G_0(s)\|_\infty\)，定义非负实际权
\[
\begin{split}
 \mathfrak W_{T,\rho}(s)=\int_s^T\!\int_s^t
 \mathbf1_{0<t-v<\rho}N_\phi(t)(t-v)^{-1/4}g(v)
 |\chi_t^+(s)-\chi_t^+(v)|\,dv\,dt.
\end{split}
\tag{L.12}
\]
由冻结当前门值的最大值原理、(L.4) 和 Tonelli，有
\[
 |\mathcal R_{<\rho}[\chi^+](a,T)|
 \le C M_\sigma\rho^{1/4}\sqrt{D(a,T_*)}\,\mathcal M_1
       +C\int_\sigma^T G_\infty(s)\mathfrak W_{T,\rho}(s)ds.
\tag{L.13}
\]
初始涡量和 \(s\le\sigma\) 的项已由其固定正规上界支付。并且
\[
 \mathfrak W_{T,\rho}(s)
 \le \sqrt2\,\rho^{1/4}\sqrt{D(s,T_*)}
             \int_s^{T_*}N_\phi(t)dt.
\tag{L.14}
\]
这一权保留了同一实际源被不同接收及回溯时刻读取的次数。物理尾趋零没有证明 (L.13) 的末段乘积可积或达到原临界小份额。\(G_\infty\) 也不是原源总变差预算；这里只给一条充分诊断，不引入新的准入前件，不把它等同于原有符号目标。热端点仍应与带符号输运合计，不能将两者分别取绝对值的较大上界当作已闭合。

## 6. 自审、边界与下一有限项

- 圆周零均值在取空间绝对值之前使用；小圆周与大圆周的尾积分分别支付。\(p=1\) 的远场下界有实际非负接收者见证，不是失败证明搜索。
- 初始 \(\Omega_b(a)\) 未删除；时间门跳跃遵循前稿 (T.6)，本轮冻结当前值的方程未擅自省略导数。全平方源替换的低阈值修正只用于原完整查询一次。
- (L.9)–(L.11) 的常数可以依赖固定早期截点，不允许选 \(\sigma=\sigma(T)\uparrow T_*\) 后仍当作统一常数。固定出生截点也不等于固定峰值差的短出生滞后。
- NS 缩放下 \(N_\phi\) 不变，\(rV\) 的 \(L^p\) 范数乘 \(\lambda^{3-3/p}\)，与 \(d^{-\alpha_p}\) 一致；\(M_\sigma\) 乘 \(\lambda^3\)，(L.9)–(L.10) 及 (L.13) 的总费用均尺度不变。未增设统一能量族。
- 本文依赖出生时间门及接收权；v0.56/v0.57 的任意出生空间配对仍须按其原接口比较，不能直接塞入 (L.7)。其同阶超长滞后与原全空间外区仍开放，原 \(\mathcal E_*\) 的正份额也未被移到不同幅值查询。

外部对照只核 KNSS 的自由 Stokes 核与局部强解背景；投影多极展开、径向加权界及早期输运支付已在本文给出一般证明。未作穷尽文献检索。BRK 根契约仍为规范化周期光滑瞬时场，完整 NS 历史未导入，五根未单独认证，consumers/payments/verified_results 为空。旧 NS-127 政策、Gaussian 失败与后续局部接受、静态三类 minimax、原量词及能量边界均保持。

下一有限项直接检查 (L.11) 的原热端点与晚出生近终点输运合计；若使用 (L.12)，应控制真实晚时源与该读取权的耦合，而非再从单独尾量趋零推出支付。保留 v0.57 的同阶超长滞后带符号出口及空间接口，原首次奇异共同载体与 Hall／Ξ 根目标继续开放。
