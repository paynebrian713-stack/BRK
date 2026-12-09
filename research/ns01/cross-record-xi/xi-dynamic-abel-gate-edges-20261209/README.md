# 真实源的 Abel 消去、紧尾核与原门边界

2026-12-09（Asia/Shanghai），NS-01 / Ξ。基准 main 26328e44c708d6307e1c6fa3dd39e49b481e6277。接 [#372 的真实截点与 Hilbert 尾项](../xi-renewal-cut-hilbert-tail-20261209/README.md)、[#370 的晚记录必要条件](../xi-peak-renewal-signed-allocation-20261209/README.md)，回读 [v0.54 的原有符号端点](../xi-v054-long-lag-signed-endpoints-transport-20261201.md) 及 [#204 的实际漂移](../true-terminal-drift-and-circulation-defect-20261204.md)。

**本轮结果。** 同一真实 NS 父解的子午涡量满足 \(D_b\Omega=G_0\)。用它对原 \(1/N\) 尾权作出生时间分部积分后，相邻活跃记录的共同端点系数由 \(1/g\) 改为
\[
 \frac1{g(g+1)},\qquad
 \Delta k_g(c)=\int_c^1(1-x)x^{g-1}dx.
\]
原未付的矩参数尾部，在这部分确实变成紧核，并有
\(\|\Delta k^J(c)\|\le(1-c^J)/J\le1-c\) 的有效界。与此同时，所有实际门的起止边界仍保留 \(k_g(c)=(1-c^g)/g\) 级系数，不能消去。另给真实记录处的一个物理耗散迹估计，明确它仍不足以支付全部传播后费用。

没有证明完整尾项统一小于 \(\kappa\)，没有原门失效历史，也没有结清 \(P_c/256+C\)。本轮的推进是使用真实源生成机制得到严格的内部项增益，并将尚欠的门边界读数写清。

## 1. 原完整时间组和假设范围

保留全空间、无外力、黏性一、有限能量、环量有界的严格轴对称光滑强父解及全部正规终点 \(a\le T<T_*<\infty\)。记
\[
 F=u^\theta/r,\quad G_0=\partial_zF^2,\quad
 G_k=\partial_z(F^2-k^2)_+,\quad
 \Omega=\omega_b^\theta/r,\quad D_b=\partial_t+b\cdot\nabla-\Delta_5,
\]
\[
 d\mu=r\,dr\,dz,\quad dm_5=r^3dr\,dz,\quad
 A=-\Delta_5,\quad \mathscr P h=r^2A^{-1}(h/r).
\]
原 \(J\ge1,\ell\ge k>0,m,M_j,\mathcal I_j,\tau_j,n(t),B,\eta_t(s),P_c\) 不重置，定义沿用 #370／#372。固定已达到的晚记录 \(\tau_\nu>b_0\)，原窗 \(W_T=[b_0,T]\)。

本轮直接处理原整时间组 \(\theta=1\)，不是增加一个新的物理准入假设。原 \(\eta\) 在固定接收 \(t\)、每个出生档内为一个区间或空集，依据[原门几何](../cut-time-reader-and-generated-label-energy-audit-20261202.md#1-保持的对象量词与已有费用)及[接收质量剩余门](../hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md)。因此
\[
 E_{\nu,t}=\{s\in[b_0,\tau_\nu):\eta_t(s)=1\}
\]
在固定记录截点前是有限个区间之并。所有原额外条件都继续含在 \(E_{\nu,t}\) 内，不将它替换为完整出生前缀。

若需有限个滞后区间构成的时间组，直接把其真实起止点也计入下文边界即可。对任意不具有限变差的可测 \(\theta\)，本稿不宣称有限边界表示或同样的边界控制；#372 的原积分表示仍适用。这个限制不改写原整窗的目标，也不升级到“所有可测时间权的门边界均已受控”。

固定 \(0\le c<1\)，置
\[
 k_g(c)=\frac{1-c^g}{g},\quad g\ge1.
\]
原行的矩参数尾项是
\[
 \mathcal V_\nu^{(c,1)}(W_T)=
 -\int_{\tau_\nu}^{T}\mathbf1_B(t)
 \int_{E_{\nu,t}}k_{n(t)-n(s)}(c)
 \langle G_0(s),T_{s,t}\mathscr P G_k(t)\rangle_\mu\,ds\,dt .
 \tag{1}
\]
它仍使用 #372 的原 \(1/N\) 分摊和同一接收时刻。这里的 \(c\) 仅切分辅助矩积分，不更换方程、阈值或物理动力学。

## 2. 真实 NS 源给出的端点导数

由实际子午动量方程，包含平方旋流力 \(rF^2e_r\)，可得
\[
 \boxed{D_b\Omega=\partial_zF^2=G_0.} \tag{2}
\]
本轮从两分量动量方程独立复算：一般符号场的残差恰为
\(-\Omega\,\operatorname{div}_\mu b\)，压力混合导数抵消，物理散度零后即为 (2)。与 [Chen–Fang–Zhang 的涡量方程 (1.3)](https://arxiv.org/html/1505.00905v1#S1) 一致。该文的 \(\Gamma=\omega^\theta/r\) 是这里的 \(\Omega\)，不能混作环量。

对固定接收 \(t\)，定义实际端点读数
\[
 \mathcal J_t(s)=-\langle\Omega(s),
                         T_{s,t}\mathscr P G_k(t)\rangle_\mu .
 \tag{3}
\]
用 (2) 和同一实际传播的 Duhamel，
\[
 \frac d{ds}\big[S_b(t,s)\Omega(s)\big]=S_b(t,s)G_0(s),
\]
\[
 \boxed{\mathcal J_t'(s)=
       -\langle G_0(s),T_{s,t}\mathscr P G_k(t)\rangle_\mu.} \tag{4}
\]
符号与原净功一致；不是把真实源改成无源。

式 (3) 可按 #372 的两测度转换在五维 \(L^2\) 中解释。对
\[
 Y_t=S_b(t,\tau_\nu)^{\dagger_5}A^{-1}(G_k(t)/r)
\]
有
\[
 \mathcal J_t(s)=
 -\langle S_b(\tau_\nu,s)\Omega(s),Y_t\rangle_5
 \qquad(s\le\tau_\nu\le t). \tag{5}
\]
\(\|\Omega(s)\|_{2,5}^2=\|\omega_b^\theta(s)\|_{2,\mu}^2<\infty\)，终端势和伴随在固定正规前缀的 \(L^2(dm_5)\) 有定义。因此可先对光滑空间截断证明 (4)，再按这些范数取极限；无需另假设 \(\Omega\in L^1(d\mu)\)。轴正则和五维伴随中的 \(2b^r/r\) 全部保留。

(4) 的端点思想已有 v0.54 (54.1)。本轮新增的是对当前 \(1/N\) 矩参数尾权的分部积分及共享记录系数；不把已知 NS 源方程或 Abel 求和本身作为首创成果。特别是原先的三个联合源项
\[
 \Sigma=-2\partial_z|\nabla F|^2
 -4\partial_z((b^r/r)F^2)-(\partial_zb)\cdot\nabla F^2
\]
仍由同一个真实 \(F,b\) 决定；本稿没有令它们为零或分别指定符号。

## 3. 按原门连通部分合并，保留所有边界

将 \(E_{\nu,t}\) 中相接的区间合并，忽略不影响积分的单点，得到不交的有限个连通部分
\((a_m(t),b_m(t))\)。它们可以跨过多档，不能在计算时把跨档部分当成一个常权区间。记
\[
 j_m^L(t)=n(a_m(t)+),\quad j_m^R(t)=n(b_m(t)-).
\]
这里均取**从活跃部分内部的迹**。例如右端恰为 \(\tau_\nu\) 时，
\(j_m^R=\nu-1\)，权的档差为 \(n(t)-\nu+1\)，而不是 \(n(t)-\nu\)。

令 \(C_{\nu,t}\) 是严格位于某一连通部分内部的记录索引：
\[
 C_{\nu,t}=\{j:b_0<\tau_j<\tau_\nu,\
                    \eta_t(\tau_j-)=\eta_t(\tau_j+)=1\}.
\]
这些记录两侧都实际活跃，因此其新档仍满足 \(g=n(t)-j\ge J\)。定义
\[
 \Delta k_g(c)=k_g(c)-k_{g+1}(c)
              =\int_c^1(1-x)x^{g-1}dx\ge0. \tag{6}
\]
在每个固定接收时刻，先逐档积分，再只合并共同端点，得到精确恒等式
\[
 \mathcal V_\nu^{(c,1)}(W_T)
 =\mathcal E_\nu^{c}(T)+\mathcal C_\nu^{c}(T), \tag{7}
\]
\[
 \mathcal E_\nu^{c}(T)=\int_{\tau_\nu}^{T}\mathbf1_B(t)
 \sum_m\left[
 k_{n(t)-j_m^R}(c)\mathcal J_t(b_m)
 -k_{n(t)-j_m^L}(c)\mathcal J_t(a_m)\right]dt, \tag{8}
\]
\[
 \mathcal C_\nu^{c}(T)=
 -\int_{\tau_\nu}^{T}\mathbf1_B(t)
            \sum_{j\in C_{\nu,t}}\Delta k_{n(t)-j}(c)
                       \mathcal J_t(\tau_j)dt. \tag{9}
\]
式 (9) 保留符号，不能断言它非正。\(\mathcal J\) 自带负号，见 (3)。

端点在记录时刻开门或关门时，系数仍是活跃一侧的 \(k_g\)，不是自动变成 \(\Delta k_g\)。具体令记录 \(\tau_j\) 两侧的门迹为 \(\eta_-,\eta_+\in\{0,1\}\)，\(g=n(t)-j\)，则
\[
 \eta_+k_g-\eta_-k_{g+1}
 =\eta_-\eta_+(k_g-k_{g+1})
 +(\eta_+-\eta_-\eta_+)k_g
 -(\eta_--\eta_-\eta_+)k_{g+1}. \tag{10}
\]
共同活跃才产生第一项；开门和关门的两项进入 (8)。这也避免把幅值门恰好关闭时的 \(g=J-1\) 误计为活跃新档：关闭边界只使用旧侧 \(k_{g+1}\)，其有效档差仍至少为 \(J\)。

固定接收 \(t\) 后没有对 \(a_m(t),b_m(t)\) 求时间导数；它们是出生积分的上下端，之后才对接收 \(t\) 积分。没有遗漏一个应当出现的 \(a_m'(t)\)，也没有使用它们的未证正则性。门本身随 \(t\) 变化的效果完整保存在 (8) 的取值位置。

## 4. 动力学新增的紧尾核及实际上界

对 \(g=i+h+1\)，定义
\[
 L^{J,c}_{ih}=\mathbf1_{g\ge J}\Delta k_g(c),\qquad i,h\ge0.
\]
与 #372 的 Hilbert 尾核不同，此核满足
\[
 \boxed{\|L^{J,c}\|_{\ell^2\to\ell^2}
        \le k_J(c)=\frac{1-c^J}{J}\le1-c.} \tag{11}
\]
证明只需精确望远镜求和：
\[
 \sum_{h\ge0}L^{J,c}_{ih}
 =k_{\max(i+1,J)}(c)\le k_J(c).
\]
对称列和相同，Schur 检验即得 (11)。全矩参数区间 \(c=0\) 时，
\(\Delta k_g(0)=1/[g(g+1)]\)，界为 \(1/J\)。

不硬截档差的 \(J=1\) 矩阵还有正 Gram 表示及精确迹
\[
 L^{1,c}=\int_c^1(1-x)v(x)\otimes v(x)\,dx,\quad
 v(x)=(1,x,x^2,\ldots),
\]
\[
 \operatorname{tr}L^{1,c}
 =\int_c^1\frac{1-x}{1-x^2}dx
 =\log\frac2{1+c}\longrightarrow0\quad(c\uparrow1). \tag{12}
\]
它是迹类算子。固定 \(J\) 只删去有限项，仍紧；硬截后不必半正定，(11) 不依赖这种错误假设。#372 的未分部积分尾核仍具有范数 \(\pi\)，没有矛盾：使用真实源后，剩余未改善的系数被明确保留在 (8)。

这个核界可用于同一个真实父解。记
\[
 R_{\nu,j}=\|S_b(\tau_\nu,\tau_j)\Omega(\tau_j)\|_{2,5},
 \quad b_0<\tau_j<\tau_\nu,
\]
\[
 Y_{\nu,n}(T)=
 \int_{\mathcal I_n\cap[\tau_\nu,T]}\mathbf1_B(t)
 \|S_b(t,\tau_\nu)^{\dagger_5}A^{-1}(G_k(t)/r)\|_{2,5}dt,
\]
\[
 \mathcal M_\nu(T)=
       \left(\sum_jR_{\nu,j}^2\right)^{1/2}
       \left(\sum_{n\ge\nu}Y_{\nu,n}(T)^2\right)^{1/2}.
\]
它不是原 \(B_n\)、原 \(P_c\) 或已经验收的新预算。由 (5)、(9) 和 (11)，只在绝对上界中丢弃共享门指示，有
\[
 \boxed{|\mathcal C_\nu^{c}(T)|\le
              \frac{1-c^J}{J}\mathcal M_\nu(T).} \tag{13}
\]
这是**实际内部贡献**的有效界；本轮未证明 \(\mathcal M_\nu(T)\) 对晚记录和正规终点一致有界。

原三项联合源并非被一个标量任意表替代。核心新前件 (2) 是实际 NS 源生成律；(7) 的边界读数是同一父解的真实涡量状态。有限代数算例只能检查 (6)–(10) 的身份，不提供任意状态由 NS 同时实现的证据。

## 5. 实际记录迹能够由哪种已有费用支付

这里补一个真实动力学约束，防止把记录时刻的耗散采样当成任意独立数据。存在固定小的普适 \(\delta>0\) 和常数 \(C\)，对所有已达到的 \(j\ge1\)，令
\[
 I_j^*=[\tau_j-\delta M_j^{-2},\tau_j],\qquad
 d_j=\int_{I_j^*}\mathcal D(v)dv,\quad
 \mathcal D=\|\nabla u\|_{2,\mu}^2 .
\]
可以使这些窗落在 \((\tau_{j-1},\tau_j]\) 中，因而互不重叠；\(\tau_0=a\)。并有
\[
 \boxed{M_j^{-2}\|\Omega(\tau_j)\|_{2,5}^2\le C d_j,\qquad
 \sum_jM_j^{-2}\|\Omega(\tau_j)\|_{2,5}^2
                 \le C\int_0^{T_*}\mathcal D(v)dv.} \tag{14}
\]
此处在无穷记录情形的所有有限部分和上先成立，再单调取极限。

证明：原 mild 倍增下界给
\(\tau_j-\tau_{j-1}\ge c_dM_{j-1}^{-2}=4c_dM_j^{-2}\)；
取 \(\delta< c_d\)。在 \(I_j^*\) 前再留一个 \(\delta M_j^{-2}\) 缓冲，整段过去速度不超过 \(M_j\)。原峰值底值保证缓冲起点为正；固定 \(\delta\) 足够小，用 [KNSS 命题 4.1](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf#page=11) 的 mild 平滑，得到本窗上
\(\|\nabla u(v)\|_\infty\le C_\delta M_j^2\)。

对**全涡量**取能量而不是只对子午涡量取能量，有
\[
 \mathcal D'(v)\le2\|\nabla u(v)\|_\infty\mathcal D(v).
\]
因此对任意 \(v\in I_j^*\)，
\(\mathcal D(\tau_j)\le e^{2C_\delta\delta}\mathcal D(v)\)。
在本窗平均，再用
\[
 \|\Omega(\tau_j)\|_{2,5}^2
 =\|\omega_b^\theta(\tau_j)\|_{2,\mu}^2
 =\|\nabla b(\tau_j)\|_{2,\mu}^2\le\mathcal D(\tau_j)
\]
即可得到 (14)。直接对子午能量忽略旋流力则不能证明这一点。

对足够晚的记录，(14) 右端的物理尾量趋零。但它只控制带 \(M_j^{-2}\) 的**未传播**记录迹。实际传播到 \(\tau_\nu\) 仍只有
\[
 R_{\nu,j}\le
 \exp\!\left(\int_{\tau_j}^{\tau_\nu}\|b^r/r\|_\infty dv\right)
                       \|\Omega(\tau_j)\|_{2,5}. \tag{15}
\]
不能省去这个因子或原 \(M_j\) 权。式 (14) 与物理总耗散都按长度缩放，而 \(\mathcal V_\nu,\mathcal M_\nu,P_c\) 尺度不变；(14) 不等于 (13) 的原临界预算上界。这既给真实记录状态一个可复用的约束，也明确剩余的传播和接收费用。

## 6. 尚欠读数、费用边界和下一项

(8) 包含以下实际端点，不可当作零：

- 原左截点 \(b_0\) 和记录截点 \(\tau_\nu\) 上仍活跃的出生部分；
- 原幅值、长滞后、耗散龄等条件造成的实际起止点；
- 接收质量剩余门
  \(s>t-A_{\rm rec}2^{n-j}\sqrt{B_nQ_n(t)}\)
  的实际边界，以及有限滞后组额外产生的边界。

只有右端恰为 \(\tau_\nu\) 的那份边界可直接使用一份与接收时刻无关的真实状态 \(\Omega(\tau_\nu)\)，其未来权仍保留原接收依赖。其余移动端点是在不同的 \(s(t)\) 上读取真实状态，不能免费合并成同一份截点证书。

下一有限任务应直接审查这些端点的累计净读数，尤其是原接收质量门的实际边界。若要把 (14) 用于随 \(t\) 移动的采样，还需证明对应的时间占用／重叠界；不能从一个时间积分有限直接推出所有边界采样之和有限。并需控制 (13) 的实际传播后范数乘积，或改用保留符号的联合估计。新增紧核小系数本身不支付这些义务。

负自能和阈值账保持原范围：先在原非负尾权下使用 #364 的接收负自能身份，再把**同一净作用**按 (7) 作精确改写。(8)、(9) 是带符号的端点组合，不能各自领取一整份负自能、低源修正或核恢复预算。#359 的
\(\epsilon P_c+C_{\epsilon,b_0}\) 仍对原整时间组只支付一次；先按目标系数选择晚 \(b_0\)，再统一全部正规终点。

## 7. 自审、证据和交接

| 风险点 | 本轮核对与限制 |
| --- | --- |
| 源的符号与真实历史 | 从实际动量方程复算 (2)，在同一 \(S_b,T\) 上得到 (4)，没有将 \(\Sigma\) 置零、使用强迫替身或假设初始涡量为零。 |
| 出生权依赖接收 | 每个 \(t\) 先固定其实际集合，再逐档积分、合并共同端点；没有冻结整份出生标签。 |
| 记录处的门开／关 | (10) 只对两侧共同活跃使用差分系数；起止端点用活跃侧系数，不能把 \(1/g\) 全部改成 \(1/[g(g+1)]\)。 |
| 跨档与左右迹 | 辅助复算初版对一个跨两档的区间直接使用中点档权，检查失败。已改为先按真实记录断点切分再直接积分，未删去失败条件。右截点使用 \(n(\tau_\nu-)=\nu-1\)。 |
| 尾部与统一极限 | (13) 的系数随 \(c\uparrow1\) 趋零，但范数乘积可能增长；没有交换 \(c\uparrow1\)、晚记录和 \(T\uparrow T_*\) 的极限。 |
| 记录迹费用 | (14) 使用全 NS 涡量能量和互不重叠的实际窗；只得到物理加权费用，不宣称已控制未加权或传播后迹。 |
| 原消费者 | (7) 是原整窗 \(\theta=1\) 的恒等式。任意可测 \(\theta\) 的一般边界控制、对角／相邻项、全部统一余额、续解与同族 Hall 仍保留。 |

定向文献对照限于实际涡量源方程、mild 平滑和 Abel 分部求和。NS 方程见上述 Chen–Fang–Zhang；标准分部求和结构可参见 [Teitler，Abel Summation](https://zteitler.github.io/analytic-number-theory-notes/sec-abel-summation.html)。本项目原端点身份已有 v0.54；本稿不声称这些通用工具原创，也未完成此具体组合的新颖性调查。

[脚本](check.py)与[输出](check.json)完成 24 项命名辅助检查：真实动量到涡量源的完整符号身份、非交换传播下的端点导数符号、180 组行求和、36 组门跳跃以及 315 组含孔洞／跨档／记录端点的精确有理分部求和。有限标量表不是真实 NS 历史，不认证 (14) 的连续平滑和能量链，也不是原门反例。没有 NS 数值模拟、独立同行评议、原创性确认或新增 Lean 验收。

原 \(P_c/256+C\)、晚行小于 \(\kappa\)、完整首次奇异排除、续解连接及真实 occurrence family／Hall 验收均未完成。BRK state／contract／frontier 本轮会话终止，无法刷新；未恢复节点或新建形式任务。静态三个 minimax 消费者、NS-127、Gaussian 历史修复及未完成形式组合维持原范围。
