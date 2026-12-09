# 高阈值接收演化、界面净读数与真实 NS 的双符号检验

2026-12-09（Asia/Shanghai），NS-01 / Ξ。推导基准 main 1c927fc8a54f4b99e84e98f1e30d73e00ece2029；整合基准 631508c33e697a1f8bdf56bed637ebd33564be7d。接 [#375 的整门净额审查](../../ns-breakthrough-direction-audit-20261209.md)、[#376 的移动质量门](../xi-mass-boundary-occupation-20261209/README.md)、[#373 的完整 Abel 分解](../xi-dynamic-abel-gate-edges-20261209/README.md)，逐式回读 [#204 (3)–(8)](../true-terminal-drift-and-circulation-defect-20261204.md) 与 [#359](../xi-signed-sector-and-swirl-transport-defect-20261209/README.md)。整合前回读并保留 [#380 的原整窗频带](../xi-signed-axial-frequency-band-20261209/README.md)、[#382 的四次读数近轴约化](../xi-joint-shear-and-quartic-origin-cut-20261209/README.md)与 BRK #378 的恢复记录。

**本轮是接收演化路线的有界审查。** 证明原高阈值接收场的真实方程含一个非负截断界面测度。它在原有符号读数的接收时间导数中，配对的是同父出生标签的径向速度，因而不具有自动有利的符号。给出固定同一 \(k>0\) 的两条真实无外力、有限能量轴对称 NS 短历史，分别实现严格正、严格负的界面读数；两条历史各自的完整未加门两时净功都严格为负。

这检验了“非负界面耗散可以直接删除”和“一个界面项为正就说明完整净功为正”两种推断。它没有支付新的原 \(P_c\) 份额，也没有给原门失败历史。原接收演化若用于后续估计，必须保留这些界面读数、全部其他项及时间门变化。

## 1. 原消费者和本轮增加的导数

保留三维全空间、黏性一、无外力、有限能量、环量有界的光滑严格轴对称强父解及全部正规前缀。记
\[
 F=u^\theta/r,\quad Q=F^2,\quad H_k=(Q-k^2)_+,\quad
 G_0=\partial_zQ,\quad G_k=\partial_zH_k,\quad
 \Omega=\omega_b^\theta/r,\quad U=b^r/r,
\]
\[
 D_b=\partial_t+b\cdot\nabla-\Delta_5,\quad
 \Delta_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz},\quad
 A=-\Delta_5,\quad d\mu=r\,dr\,dz,\quad dm_5=r^3dr\,dz.
\]
原 \(a,b_0,J,\ell,k,m,M_j,\tau_j,\eta,B,B_n,Q_n,P_c\) 不重置。实际传播 \(S_b(t,s)\) 仍由 \(D_b\) 生成，五维伴随中的 \(2U\) 保留。原整门 \(\theta=1\) 的未切空间读数为
\[
 \mathcal W^0(W)=
 -\int_{b_0<s<t<T}\mathbf1_B(t)\eta_t(s)
   \langle S_b(t,s)G_0(s),A^{-1}(G_k(t)/r)\rangle_5\,ds\,dt .
 \tag{1}
\]
它与原 \(\mathcal R_0\) 之间的 #359 同窗恢复费用仍只用一次。#375 的
\(\mathfrak a(d_t,q_t)-\tfrac34\|q_t\|_{\mathscr H}^2\)
是完整净额的充分检验，不能分别给各边界一份负自能。

本稿考察接收时间导数，属于对 (1) 的辅助分析。**该导数不是 (1) 本身。** 不把导数的大小、符号或单位直接当成 \(P_c/256+C\) 的结算。

## 2. 真正的截断方程与界面测度

由实际旋流方程
\[
 D_bF=-2UF,\qquad D_bQ=-2|\nabla F|^2-4UQ.
 \tag{2}
\]
置 \(\chi_k=\mathbf1_{\{Q>k^2\}}\)。凸截断链式法则给分布意义下
\[
 \boxed{D_bH_k
 =-\chi_k(2|\nabla F|^2+4UQ)-\mathfrak m_k,\qquad
 \mathfrak m_k\ge0.}
 \tag{3}
\]
物理空间的界面测度记作 \(d\mathfrak m_k^\mu\)。可用三维径向 Laplacian
\(\Delta_3=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}\) 定义
\[
 \langle\mathfrak m_k^\mu,\varphi\rangle
 =\int H_k\Delta_3\varphi\,d\mu
  -\int\chi_k(\Delta_3Q)\varphi\,d\mu .
 \tag{4}
\]
先取光滑紧支撑的 Cartesian 轴对称测试函数。\(\max(Q-k^2,0)\) 局部半凸；或用光滑凸逼近的
\(\beta''(Q)|\nabla Q|^2\ge0\)，得到 (4) 是非负 Radon 测度。时间与输运的一阶链式法则无额外界面项。由于
\((2/r)(H_k)_r=\chi_k(2/r)Q_r\)，从 \(\Delta_3\) 换成 \(\Delta_5\) 不新增缺陷。实际轴正则 \(Q_r=O(r)\) 保留；轴上没有另加一个点源。

若该时刻的阈值是正规空间水平，则
\[
 d\mathfrak m_k^\mu
 =\delta(Q-k^2)|\nabla Q|^2\,d\mu,\qquad
 \int\varphi\,d\mathfrak m_k^\mu
 =2k\sum_{\pm}\int_{\{F=\pm k\}}
             \varphi|\nabla F|\,r\,d\mathcal H^1 .
 \tag{5}
\]
非正规水平使用 (4)，不凭余面积公式假设所有水平光滑。五维版本用 \(r^3\) 代替 \(r\)；两种测度不能混写。

直接对 \(G_k\) 求真实方程，还得到
\[
 D_bG_k=
 -\partial_z\!\left[\chi_k(2|\nabla F|^2+4UQ)+\mathfrak m_k\right]
 -(\partial_zb)\cdot\nabla H_k .
 \tag{6}
\]
因此它既不是原未截断 \(\Sigma\)，也不能只给 \(\Sigma\) 乘一个 \(\chi_k\) 后略去阈值界面。

## 3. 进入有符号读数以后，测度的正性不再决定功的符号

固定真实出生时刻 \(s\)，令 \(Z(t)=S_b(t,s)h(s)\)，其中 \(h\) 可取原 \(G_0\)，也可取 Abel 端点的 \(\Omega\)。定义同一个涡量到子午速度的 Newton 映射
\[
 P_Z=A^{-1}Z,\qquad
 v_Z^r=-r\partial_zP_Z,\qquad
 v_Z^z=2P_Z+r\partial_rP_Z .
 \tag{7}
\]
它满足物理散度零及 \((\operatorname{curl}v_Z)^\theta/r=Z\)。实际读数精确为
\[
 J_Z(t)=-\langle Z,A^{-1}(G_k/r)\rangle_5
       =-\int v_Z^r(t)H_k(t)\,d\mu .
 \tag{8}
\]
这里没有自由热替身。物理测度下 \(\Delta_5\) 的伴随是
\(L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}\)；
\(\operatorname{div}_\mu b=0\)。由 (3) 得
\[
 \boxed{\begin{split}
 \partial_tJ_Z={}&
 -\int H_k\big[\partial_tv_Z^r+L_{-1}v_Z^r
                                     +b\cdot\nabla v_Z^r\big]\,d\mu\\
 &+\int v_Z^r\chi_k(2|\nabla F|^2+4UQ)\,d\mu
   +\int v_Z^r\,d\mathfrak m_k^\mu .
 \end{split}} \tag{9}
\]
在非正规水平可先在接收时间上测试，按分布理解。轴端用
\(v_Z^r=O(r)\)、\((H_k)_r=O(r)\) 截断后取极限；\(L_{-1}v_Z^r\) 可有 \(O(r^{-1})\) 项，其与 \(H_k\,d\mu\) 的配对仍局部可积，不能擅自删掉。远端先作空间截断，再用正规前缀的 Newton 势和物理能量归属传递。本稿明确的 Gaussian 历史在阈值附近紧支撑，故此处无远端界面问题。

界面项是 **\(+\int v_Z^r\,d\mathfrak m_k^\mu\)**。它的符号由同一标签的真实径向读数决定；把 (3) 的负耗散号直接搬到 (9) 是符号错误。式 (9) 的其他两行也不能因界面项有利而删除。

## 4. 原时间门先合计；Abel 边界不能各自领取符号

固定实际接收 \(t\)，按原门定义
\[
 Z_{\eta,t}=\int_{b_0}^t\mathbf1_B(t)\eta_t(s)
                                 S_b(t,s)G_0(s)\,ds,\qquad
 \Theta_\eta(t)=\int v_{Z_{\eta,t}}^r\,d\mathfrak m_k^\mu(t).
 \tag{10}
\]
这是原实际标签在界面上的累计读数，不是新的预算。对单个出生读数 (9) 的界面系数先按原出生权合计，恰为 (10)，不能先按出生档取正部。

这一合并也适用于 #373 的全部端点。以 \(c=0\)、\(k_g=1/g\) 为例，固定记录截点 \(\tau_\nu\)，对原活跃连通部分 \(E_{\nu,t}=\bigcup_m(a_m,b_m)\) 有实际状态恒等式
\[
 \begin{split}
 Z_\nu(t):={}&\int_{E_{\nu,t}}\frac{S_b(t,s)G_0(s)}{n(t)-n(s)}ds\\
 ={}&\sum_m\left[
  k_{n-j_m^R}S_b(t,b_m)\Omega(b_m)
 -k_{n-j_m^L}S_b(t,a_m)\Omega(a_m)\right]\\
 &-\sum_{\text{两侧共同活跃的 }j}
       (k_{n-j}-k_{n-j+1})S_b(t,\tau_j)\Omega(\tau_j).
 \end{split} \tag{11}
\]
同一 \(t\) 下，将线性泛函
\(Z\mapsto\int v_Z^r\,d\mathfrak m_k^\mu(t)\)
作用于 (11)，质量左边界、其余实际端点和共同记录项就必须完整合计。#370 的原 \(1/N\) 分摊再对记录相加，回到 (10)。活跃侧档权、\(b_0,\tau_\nu\) 和全部其他原门保持。

这是现有 Abel 状态身份在一个新接收泛函上的应用，不重报为新的源动力学。它没有对随 \(t\) 变化的门求导。**若要对整个 \(Z_{\eta,t}\) 或整个原功作时间微分，还需门的变化项；(9)–(11) 不提供省略它们的许可。** 本轮也没有证明这类门具有所需的接收时间有界变差。#376 的单变量占用比较不能直接控制有正负号的 (10)。

并发 #380 已在完整功上支付两侧轴频，本稿不成为这条主轨的前置条件。对其保持出生行依赖的真实乘子 \(m_s(D_z)\)，同一频带读数还可精确写成
\[
 \mathcal W_{\rm band}
 =-\int_W\int V_{\rm band,t}^r H_k(t)\,d\mu\,dt,\qquad
 V_{\rm band,t}^r=
 \int_{b_0}^t w_t(s)m_s(D_z)
                  v_{S_b(t,s)G_0(s)}^r\,ds .
 \tag{11a}
\]
因此若选择继续求接收导数，界面系数必须是
\(\int V_{\rm band,t}^r\,d\mathfrak m_k^\mu(t)\)。
这里只在同一终端把实偶轴向乘子移到读数另一侧；没有将它穿过真实 \(S_b\)。\(m_s\) 对固定出生 \(s\) 不依赖接收 \(t\)，但 \(w_t(s)\) 仍会变化。频率符号非负不保证空间卷积保号，不能自动赋予这个界面系数符号。

## 5. 两条真实 NS 短历史：界面读数双符号，完整净功均负

下面直接使用真实 \(G_0\) 和同父生成的子午速度，不任意指定 \(\Omega\) 或标签。给定同一个固定 \(k>0\)、宽度 \(L>0\)，对 \(R>0\) 取 \(A_R=ke^{R^2}\)，初值为
\[
 u_0^{(R)}(x,y,z)
 =A_Re^{-(x^2+y^2+z^2)/L^2}(-y,x,0).
 \tag{12}
\]
这是实 Cartesian 散度零 Schwartz 纯旋流场：
\[
 F_0=A_Re^{-\rho^2},\quad \rho=\sqrt{r^2+z^2}/L,\quad
 b_0=0,\quad\Omega_0=0,\quad
 \|\Gamma_0\|_\infty=A_RL^2/e.
 \tag{13}
\]
每个初值有一条局部唯一的光滑无外力 NS 历史，轴对称由唯一性保留；物理能量有限。两条历史是**两个父解**，各自的出生、传播、接收均来自自己，绝不将它们拼成同一历史。先固定 \(R,k,L\)，再取短时间；不声称存在参数一致的显式时间长度。

由 \(D_b\Omega=G_0\) 及 \(\Omega_0=0\)，对全部出生不加门时
\[
 \Omega(t)=\int_0^tS_b(t,s)G_0(s)ds,\qquad
 b(t)/t\longrightarrow v_{G_0(0)}
 \quad(t\downarrow0)
 \tag{14}
\]
于阈值紧邻域的 \(C^1\) 中。更直接的合法性核对是：Schwartz 初值的高阶强解满足 \(u\in C^1_tH^{m-2}\)，取固定大 \(m\)，故 \(b(t)/t\to\partial_tb(0)\) 于 \(C^1\)。初始 \(b=0\) 时真实涡量方程给 \(\Omega_t(0)=G_0(0)\)，物理散度零和有限能量唯一确定该加速度的 Newton 速度。实际 \(F\) 的一致连续性还可由轴端 FTC 及速度梯度的一致连续性得到，无需假设演化后全速度有 Schwartz 尾。这不是数值 NS 模拟。令
\[
 C_R(\rho)=A_R^2\,\rho^{-5}
                   \int_0^\rho y^4e^{-2y^2}dy,\qquad
 \rho C_R'=A_R^2e^{-2\rho^2}-5C_R .
 \tag{15}
\]
五维径向 Poisson 解给
\[
 A^{-1}G_0(0)=-z\,C_R(\rho),\qquad
 v_{G_0(0)}^r=r\left[C_R(\rho)+
                       \frac{z^2}{L^2\rho}C_R'(\rho)\right].
 \tag{16}
\]
第一式中的 \(z\) 是物理坐标，不额外除以 \(L\)。(15) 保证 \(-\Delta_5(-zC_R)=G_0\)。初始阈值是正规半圆 \(\rho=R\)，有
\(|\nabla Q_0|=4Rk^2/L\)。局部 \(C^2\) 连续性及隐函数定理给阈值面测度连续性；\(F(t)\to F_0\) 的全局一致连续性排除额外远处阈值分支。因此
\[
 \boxed{\lim_{t\downarrow0}\frac1t
       \int b^r(t)\,d\mathfrak m_k^\mu(t)
 =\beta_R
 =\frac{\pi}{2}L^2R^4k^2\,[k^2-C_R(R)].}
 \tag{17}
\]
系数由
\(\int_0^\pi\sin^2\vartheta\,d\vartheta=\pi/2\)、
\(\int_0^\pi\sin^2\vartheta\cos^2\vartheta\,d\vartheta=\pi/8\)
及 (15) 逐项得到，物理角常数仍按 \(d\mu=dx/(2\pi)\) 省略。

**严格符号不依赖小数积分。** 对 \(R=1/2\)，
\[
 C_R(R)/A_R^2\le1/5,\qquad e^{1/2}<2
 \quad\Longrightarrow\quad
 \beta_{1/2}>\frac{3\pi}{160}L^2k^4>0.
 \tag{18}
\]
对 \(R=2\)，
\[
 C_R(2)/A_R^2\ge e^{-2}/160,\qquad
 e^6>\sum_{j=0}^{5}\frac{6^j}{j!}=\frac{899}{5}>160
 \quad\Longrightarrow\quad
 \beta_2<-\frac{99\pi}{100}L^2k^4<0.
 \tag{19}
\]
两条历史在各自充分短的正时间内保留这些界面读数符号，\(k\) 完全相同。

现在核对完整净功，防止从 (18) 单独推出正功。令
\[
 c_R(t)=-\int b^r(t)H_k(t)d\mu,\qquad
 W_R(0,t)=\int_0^t c_R(v)dv .
 \tag{20}
\]
这是该父解中全部出生的真实两时读数。写 \(Q_0(\rho)=A_R^2e^{-2\rho^2}\)、\(H_0=(Q_0-k^2)_+\)。由 (16) 先做角积分，再用
\((\rho^4C_R)'=\rho^3(Q_0-C_R)\) 分部积分：
\[
 \begin{split}
 S_R:=\int v_{G_0(0)}^r H_0\,d\mu
 &=\frac{\pi L^4}{8}\int_0^R
       \rho^3H_0(\rho)[Q_0(\rho)-C_R(\rho)]d\rho\\
 &=\frac{\pi L^4}{2}\int_0^R
       \rho^5Q_0(\rho)C_R(\rho)d\rho>0.
 \end{split} \tag{21}
\]
所以对两个 \(R\)，均有
\[
 c_R(t)=-S_Rt+o(t),\qquad
 W_R(0,t)=-\tfrac12S_Rt^2+o(t^2)<0
 \tag{22}
\]
于充分短正时间。界面项可正可负，而同一历史的完整未加门净功都负，正说明需要合计。

这些历史没有实现原深开门。取足够短区间及原 \(a>0\)，可以让底值 \(a^{-1/2}\) 高于整个短历史速度，原 \(m\) 恒定，\(J\ge1\) 的幅值门为空。没有同父晚记录串、原质量门实例、首次奇异史或 Hall 族，也未实现 #380 的实际自适应中频读数；(17)–(22) 不否定原估计。本稿只对真实局部 NS 的接收界面机制给严格校准。

## 6. 自审、文献和交接

| 检查点 | 结果与限制 |
| --- | --- |
| 截断与测度 | (3) 保留非负界面测度，(6) 还保留其轴向导数；只有正规水平使用 (5)。不把测度非负当作有符号功非正。 |
| 接收符号 | (8) 的负号使 (9) 的界面项为正配对；两类 Laplacian 伴随及 \(r\) 因子逐式复算。 |
| 同父与真实源 | (14) 用纯旋流初值的 \(\Omega_0=0\) 和实际 \(G_0\)，不是自由指定标签。不同 \(R\) 是两条历史，不合并证据。 |
| 全部项与原门 | (10)–(11) 在同一接收时刻先合计全部标签。若微分完整门，接收时间门变化仍欠；不冻结成新消费者。 |
| 轴端与远端 | (12) 是真实 Cartesian 光滑场；(15) 在轴与中心光滑，子午响应有衰减 Newton 尾，不声称演化后全速度仍为 Schwartz。 |
| 尺度 | 原功密度 \(c\) 按 \(\lambda^2\) 缩放，界面导数项按 \(\lambda^4\)，\(\beta_R\) 按 \(\lambda^6\)，\(S_R\) 按 \(\lambda^4\)。\(W\) 与 \(P_c\) 尺度不变。导数费用不能直接接到原预算。 |
| 自能与低阈值 | (21)–(22) 保留整个实际配对。负自能、固定阈值及 #359 恢复费用没有分给每个界面或 Abel 项重复使用。 |

**与并发四次读数的具体区别。** #382 的独立延拓出口使用
\(f=u^\theta,\ V_4=\int f^4d\mu,\ \pi_4=f^4/V_4\)，没有硬阈值。
在非零旋流分支，直接由真实 \(f\) 方程复算
\[
 \boxed{V_4'=-4D_4-4\int Uf^4d\mu,\qquad
 D_4=\int d_4d\mu,\quad
 d_4=3f^2|\nabla f|^2+f^4/r^2.} \tag{23}
\]
归一化接收的完整方程为
\[
 (\partial_t+b\cdot\nabla-\Delta_3)\pi_4
 =-4\left(\frac{d_4}{V_4}-\frac{D_4}{V_4}\pi_4\right)
  -4\big(U-\langle U,\pi_4\rangle\big)\pi_4 .
 \tag{24}
\]
\(f^4=O(r^4)\) 处理轴端，右边的两组各有零空间积分。这里没有 (3) 的截断界面测度，却保留归一化补偿和真实压缩；\(U\) 是完整实际应变，不能自动换成 \(U_{\rm src}\) 而省去文献中另付的继承项。(23) 是标准四次矩能量，(24) 只作接收者对照，不报为新的延拓定理。采用这个已另立消费者的出口，不等于完成原 \(\Xi\) 预算。

定向文献对照：[Chen–Fang–Zhang 的原轴对称方程](https://arxiv.org/html/1505.00905v1#S1)与 (2)、\(D_b\Omega=G_0\) 对照；[KNSS §4 的局部 mild 理论](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf#page=10)支持实际短时历史。对光滑初值的强连续性还需保留相应高阶／衰减数据归属，(14) 不由一个有限标量表认证。凸截断身份由本稿直接推导，正规水平的表示对照 [Kuwert，定理8.9](https://home.mathematik.uni-freiburg.de/analysis/GeometrischeMTheorie_SoSe23/skript.pdf#page=62)。这些通用理论不作原创主张；本轮没有完成新颖性确认。

[辅助复算](check.py)及[输出](check.json)完成38项命名检查，覆盖实际旋流链式法则、伴随与 Newton 速度、阈值系数、严格有理符号余量、完整角向／径向积分、四次归一化接收方程和尺度。小数积分只作交叉诊断，严格符号依赖 (18)–(19)。局部 NS 存在、连续性和阈值面的短时稳定是解析依赖，没有 NS 数值模拟、独立同行评议或新增 Lean 验收。

本轮新增原 \(P_c\) 支付系数为零。接收端再求导会增加一个实际界面读数和更高尺度费用；不将它包装成已闭合的演化估计。下一有限任务优先接最新 #382 已写清终点的独立出口：固定同一 \(a,\pi_4\)，对全部接收前缀检验近轴出生的净压缩与原 \(D_4/V_4\) 能否给 \(1/8\) 斜率缺口，或直接验收其零 Cesàro 条件。源从原 \(a\) 累计，不在接收换档时重置。#380 的中频联合源与负自配对仍可直接研究；本稿不要求这条主轨先绕行界面。若选择硬截断接收求导路线，须先对 (10) 或 (11a) 的界面系数及全部时间门变化取得独立原预算界，不能只增加另一个正包络。原 \(P_c/256+C\)、晚行 \(\le\kappa\)、#376 的临界质量／伴随累计、其他边界、对角／相邻项、首次奇异排除、续解及同族 Hall 仍开放。

BRK state／contract／frontier 本轮均返回连接 429，无法刷新；没有把历史证书冒充当前状态，没有恢复节点或新建形式任务。静态三类 minimax、NS-127、Gaussian 历史修复与未完成形式组合均维持既有范围。
