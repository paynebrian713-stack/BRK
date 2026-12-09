# 原峰值换档的有符号分摊与持续正作用条件

2026-12-09（Asia/Shanghai），NS-01 / Ξ。初始基准 main d9cf7eef4f71008a01b893423f303ff7a7197315；整合基准 fb678abaef191f8f2ad5b183d658c84750165d99，回读并保留并发 #368 的 BRK 交接。直接接 [#366 的原峰值门审查](../xi-finite-history-positive-work-audit-20261209/README.md)、[#364 的方向性超额](../xi-source-defect-sign-audit-20261209/README.md) 与 [#359 的完整核恢复](../xi-signed-sector-and-swirl-transport-defect-20261209/README.md)，并回读 [v0.50 的峰值计数](../xi-v050-age-cut-removal-and-peak-band-budget-20261130.md)。

**本轮有限结果。** 原门每跨过一个倍增层，都需至少一份临界加权物理耗散。该必要费用与旋流演化使用同一累计出生权，但还不能由原预算支付。进一步，按每个原时间对实际跨过的峰值记录数分摊它的有符号作用，得到不重复领取负自能的精确分解。沿用原完整核恢复与 v0.50 的内部解析计数桥（文献依据见 §3）后，原 \(P_c/256+C\) 若在同一父解上持续失效，则任意晚的记录中，必有一行在某个正规前缀上的净作用超过一个固定正阈值。

这不是已经找到这样的 NS 历史，也没有证明晚行净作用衰减。新的无条件估计是 §2；§4–6 给精确分摊及带明确依赖的必要／充分判据。所有原门、符号、阈值、消费者和剩余分账保留。

## 1. 原对象和不改动的窗口

三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解，在每个正规前缀 \(0<a\le T<T_*<\infty\) 上使用同一个 canonical mild 方程。记
\[
 F=u^\theta/r,\quad G_0=\partial_zF^2,\quad
 G_k=\partial_z(F^2-k^2)_+,\quad
 A=-\Delta_5,\quad \Delta_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}.
\]
\[
 \mathcal D(v)=\|\nabla u(v)\|_{2,\mu}^2,\qquad
 D_c(v)=\int(r^2|\nabla F|^2+F^2/2)\,dr\,dz,\quad
 P_c(W)=\int_WD_c(v)dv,\quad d\mu=r\,dr\,dz.
\]
三维物理积分的角常数按原稿省略；以下普适常数吸收固定的 \(2\pi\)。原运行峰值和记录保持
\[
 m(t)=\max\{a^{-1/2},\sup_{0\le v\le t}\|u(v)\|_\infty\},\quad
 M_\nu=2^\nu m(a),\quad
 \tau_\nu=\inf\{t\ge a:m(t)\ge M_\nu\}\quad(\nu\ge1).
 \tag{1}
\]
未达到的记录不列为已发生；有界正规前缀只包含有限个记录。\(m\) 连续非减。在已达到的 \(\tau_\nu\)，当前速度范数确为 \(M_\nu\)；这是新记录，超过过去的峰值及固定底值。

固定原整数 \(J\ge1\)、\(\ell\ge k>0\)，取原晚窗 \(W_T=[b_0,T]\)。只选时间对的原权是
\[
 w_t(s)=\mathbf1_B(t)\eta_t(s)\theta(s,t),\qquad0\le\theta\le1.
\]
其支撑仍满足
\[
 m(s)\le2^{-J}m(t). \tag{2}
\]
\(B,\eta\) 包含其原有全部条件，未以 (2) 替代它们。没有插入空间掩码。原 \(\eta\) 已有的尾预算依赖也保留，不据本稿宣布整体选择规则在线。

沿用 #359 的
\[
 \|h\|_{\mathscr H}^2=\int(r^2|\nabla h|^2+h^2/2)\,dr\,dz,\quad
 \mathfrak B(p,q)=\int(r^2\nabla p\cdot\nabla q-rp q_r)\,dr\,dz,
\]
\[
 \mathfrak B(h,h)=\|h\|_{\mathscr H}^2,\quad
 |\mathfrak B(p,q)|\le(2/\sqrt3)\|p\|_{\mathscr H}\|q\|_{\mathscr H}.
\]
完整未切空间的读数为
\[
 \mathcal W^0(W_T;\theta)=
 -\int_{b_0\le s<t\le T}w_t(s)
 \mathfrak B(A^{-1}S_b(t,s)G_0(s),A^{-1}G_k(t))\,ds\,dt.
 \tag{3}
\]
真正的原余项仍是 \(\mathcal R_0\)，两者只通过 #359 的窗内桥联系：
\[
 |\mathcal W^0(W_T;\theta)-\mathcal R_0(W_T;\theta)|
 \le\epsilon P_c(W_T)+C_{\epsilon,b_0}, \tag{4}
\]
其中先取足够晚的固定正规 \(b_0\)，常数统一于终点 \(T\)。下文分摊 (3) 后再使用一次 (4)，不对每行重领一次核恢复误差。

## 2. 原幅值门强迫真实的临界再生费用

这里先证明一个不需轴对称的真实 NS 引理。令 \(K_h=e^{h\Delta_3}\mathbb P\operatorname{div}\)。存在普适 \(A_*,B_*\ge1\)，使
\[
 \|K_h(u\otimes u)\|_\infty\le A_*h^{-1/2}\|u\|_\infty^2,\qquad
 \|K_h(u\otimes u)\|_\infty\le B_*h^{-1}\mathcal D.
 \tag{5}
\]
第一条来自 Oseen 导数核的 \(L^1\) 界，第二条来自其 \(L^{3/2}\) 界及 \(\|u\|_6^2\le C\mathcal D\)。这些界可直接从热核 \(H_h\) 的表示证明：
\[
 (K_h)_{ikj}=\delta_{ik}\partial_jH_h+
 \int_h^\infty\partial_i\partial_k\partial_jH_\sigma\,d\sigma.
\]
热核一阶导数的 \(L^1,L^{3/2}\) 范数分别按 \(h^{-1/2},h^{-1}\) 缩放；三阶导数分别按 \(\sigma^{-3/2},\sigma^{-2}\) 缩放，其积分给相同两阶。各有限核常数与 Sobolev 常数进入 \(A_*,B_*\)。这与 [KNSS §4，式 (4.3)–(4.5)](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf#page=10) 的 mild 界一致，不把 \(\mathbb P\) 当成 \(L^\infty\) 有界算子。

设一个真实记录段 \([\rho,\sigma]\) 满足
\[
 m(\rho)=M/2,\quad m(\sigma)=M,\quad
 m(v)\in[M/2,M]\ (\rho\le v\le\sigma),\quad
 \|u(\sigma)\|_\infty=M.
\]
起点只需 \(\|u(\rho)\|_\infty\le M/2\)，允许运行峰值平台。设
\[
 \delta_*=\frac1{64A_*^2},\qquad h_*=\delta_*/M^2.
\]
在 \(\rho\) 重启同一真实 mild 方程。若整段长度不超过 \(h_*\)，(5) 第一条给非线性项至多
\[
 2A_*M^2\sqrt{h_*}=M/4,
\]
与速度范数至少增加 \(M/2\) 矛盾。故 \(\sigma-\rho>h_*\)。将末端 \([\sigma-h_*,\sigma]\) 的同样 \(M/4\) 上界扣去，其余非线性贡献至少为 \(M/4\)。由 (5) 第二条，
\[
 B_*\int_\rho^{\sigma-h_*}\frac{\mathcal D(v)}{\sigma-v}\,dv\ge M/4,
\]
\[
 \int_\rho^\sigma\mathcal D(v)dv\ge\frac{\delta_*}{4B_*M},\qquad
 \boxed{\int_\rho^\sigma m(v)\mathcal D(v)dv
       \ge c_*:=\frac1{512A_*^2B_*}>0.} \tag{6}
\]
整个证明在固定正规前缀内进行，未用首次奇异已经发生。

对任一原有效时间对 (2)，令 \(\sigma(t)\) 是 \(m\) 首次达到 \(m(t)\) 的时刻。因 \(m(t)>m(s)\)，\(\sigma(t)\in(s,t]\)。在 \([s,\sigma(t)]\) 取连续达到
\(2^{-J}m(t),2^{1-J}m(t),\ldots,m(t)\) 的时刻。如果最低水平恰为 \(m(s)\)，最低时刻取 \(s\)。每个相邻段都满足 (6)，彼此不交，故
\[
 \boxed{\int_s^{\sigma(t)}m(v)\mathcal D(v)dv\ge c_*J.} \tag{7}
\]
这不是仅用原倍增最小时长重述滚动时钟；(7) 收费的是实际非线性再生所需的物理耗散。

写 \(a_t=\int w_t(s)ds\)、\(\Lambda_t(v)=\int_{b_0}^{v}w_t(s)ds\)，\(a_t>0\) 时 \(\lambda_t(v)=\Lambda_t(v)/a_t\)。所有有效出生都早于 \(\sigma(t)\)，由非负 Fubini，
\[
 \boxed{\int_{b_0}^{\sigma(t)}\lambda_t(v)m(v)\mathcal D(v)dv
        \ge c_*J.} \tag{8}
\]
这里的 \(\lambda_t\) **恰是 #359 真实联合源 Duhamel 公式中的原累计出生权**。但 (8) 是下界，不是方向性超额的上界；原接收时刻仍为 \(t\)，没有改为 \(\sigma(t)\) 来评分。

还必须保留费用类型：\(m\mathcal D\,dv\) 与 \(P_c\) 都尺度不变，只有 \(\mathcal D\,dv\) 的物理总额已由能量控制。它们不能相互替换。例如真实纯子午初值
\[
 b_0(x,y,z)=e^{-(x^2+y^2+z^2)}
 (2xz,2yz,2(1-x^2-y^2))
\]
散度零、轴正则、Schwartz，旋流为零。其局部 NS 解仍无旋流，故 \(D_c=0\)，而初时
\[
 \mathcal D(0)=35\sqrt{2\pi}/16>0
\]
（角常数按上述归一化）。这仅排除不加条件的点态测度支配 \(m\mathcal D\le C D_c\)，不否定含历史加性常数的更精细估计，也不是原峰值门的反例。

## 3. 回读已有的原 \(P_c\) 峰值计数桥

为避免把 (8) 当成新预算，后面用实际记录计数。定义
\[
 n(t)=\left\lfloor\log_2\frac{m(t)}{m(a)}\right\rfloor
      =\#\{\nu\ge1:\tau_\nu\le t\}. \tag{9}
\]
已有 v0.50 (50.3) 给
\[
 \log\frac{m(T)}{m(a)}\le C_a+C_{\Gamma_*}P_c(a,T),
 \qquad\Gamma_*=\sup_{v<T_*}\|ru^\theta(v)\|_\infty. \tag{10}
\]
对固定 \(b_0\)，只拆 \(P_c(a,T)=P_c(a,b_0)+P_c(W_T)\)，不重置原 \(m\)，得到
\[
 n(T)-n(b_0)\le C_{b_0}+C_{\rm count}P_c(W_T),
 \quad C_{\rm count}\ge1. \tag{11}
\]
\(C_{\rm count}\) 只需依赖环量界，固定历史和早段迹进入 \(C_{b_0}\)。没有每经过一条记录就重复领取一个 \(C_a\)。

本轮定向复核 (10) 的关键外部和代数依赖：

| 输入 | 核对结果及保留范围 |
| --- | --- |
| [Chen–Fang–Zhang，式 (3.8)](https://arxiv.org/html/1505.00905v1#S3) | 原文允许 \(d=0,q=9,p=3\)，因为 \(2/p+3/q=1\)；原文的涡量变量 \(\Gamma\) 是这里的 \(\Omega=\omega^\theta/r\)，不能与环量混用。 |
| \(g=\sqrt r F,\ f=u^\theta\) | \(|f|^3=|rf|g^2\)，\(\|f\|_9^3\le\Gamma_*\|g\|_6^2\le C\Gamma_*D_c\)。轴处 \(g\sim\sqrt r\)，在物理 \(H^1\) 中可由截断逼近；精确地 \(\|\nabla g\|_{2,\mu}^2=D_c-\tfrac34\int F^2drdz\)。 |
| 涡量能量和 \(L^4\) 速度 | v0.50 的 \(\sup\|\omega^\theta\|_2^2\le C(1+Z)\) 后，\(\|b\|_4^4\le CE_2Z^{3/2}\)；旋流插值 \(\|f^2\|_{12/5}^2\le CE_2^{6/5}\|\nabla(f^2)\|_2^{7/5}\)，Young 指数 \(10/7,10/3\)，给 \(\sup\|u\|_4^4\le C(1+Z)^{5/3}\)。\(Z\le C\exp(C\Gamma_*P_c)\) 来自同一能量链。 |
| 当前真实记录到速度 \(L^4\) | [KNSS 命题 4.1](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf#page=11) 的短缓冲平滑给 \(\|\nabla u\|_\infty\le CM^2\)。峰值附近半径 \(c/M\) 的球给 \(M\le C\|u\|_4^4\)，再取对数。 |

其中 \(E_2=\|u(0)\|_2\)。表中的径向恒等式、插值指数和缩放已独立复算；连续能量链仍明确依赖 v0.50 与上述文献，不将它升级为新的独立证书。本稿没有重新证明全部 Hodge 引理或完成文献新颖性调查。

## 4. 将一个原时间对只分摊一次

对 \(w_t(s)>0\) 的实际时间对，令
\[
 N(s,t)=n(t)-n(s)\ge J,\qquad
 \alpha_\nu(s,t)=
 \frac{\mathbf1_{\{s<\tau_\nu\le t\}}}{N(s,t)}. \tag{12}
\]
在其余 \(N=0\) 的时间对取 \(\alpha_\nu=0\)。有
\[
 0\le\alpha_\nu\le1/J,\qquad
 \sum_{\nu\ge1}\alpha_\nu(s,t)=1\quad\text{于原权支撑上}. \tag{13}
\]
因为 \(\tau_\nu\le s\) 的记录已计入 \(n(s)\)，出生恰在记录时刻也不再领取该记录；峰值平台只在首次达到时产生一个记录。新增分摊系数只使用截至 \(t\) 的峰值前缀，不依赖未来终点 \(T\)。这不消除原 \(w\) 自带的历史依赖。

定义
\[
 w_{\nu,t}(s)=w_t(s)\alpha_\nu(s,t),\quad
 a_{\nu,t}=\int_{b_0}^{t}w_{\nu,t}(s)ds,\quad
 p_{\nu,t}=A^{-1}\!\left[
  a_{\nu,t}^{-1}\int_{b_0}^{t}w_{\nu,t}(s)S_b(t,s)G_0(s)ds\right],
\]
\[
 q_t=A^{-1}G_k(t),\qquad
 \mathcal V_\nu(W_T;\theta)
 =-\int_{b_0}^{T}a_{\nu,t}\mathfrak B(p_{\nu,t},q_t)dt. \tag{14}
\]
零 \(a_{\nu,t}\) 的贡献取零，不对它作除法。在一个正规前缀上有限求和并由双线性，得
\[
 \boxed{\mathcal W^0(W_T;\theta)
       =\sum_{\nu:\,b_0<\tau_\nu\le T}\mathcal V_\nu(W_T;\theta).} \tag{15}
\]
\(\mathcal V_\nu\) 仍是同一父解中跨过真实截点 \(\tau_\nu\) 的**完整有符号功**，不是对每对先取正部。不除以 \(N(s,t)\) 会使同一对被数 \(N(s,t)\) 次，破坏 (15)。\(\alpha_\nu\le1/J\) 也不能直接给已积分有符号净功一个 \(1/J\) 小系数：权变化会改变抵消，绝对费用仍需支付。

## 5. 负自能与真实联合源同样只分一次

令 \(q_{0,t}=A^{-1}G_0(t)\)、\(z_t=q_{0,t}-q_t\)、\(d_{\nu,t}=q_{0,t}-p_{\nu,t}\)。对 \(a_{\nu,t}>0\)，
\[
 -a_{\nu,t}\mathfrak B(p_{\nu,t},q_t)
 =a_{\nu,t}\big[-\|q_t\|_{\mathscr H}^2+
   \mathfrak B(d_{\nu,t},q_t)-\mathfrak B(z_t,q_t)\big]. \tag{16}
\]
若 \(p_t,d_t\) 是原整时间组的势，则精确地
\[
 \sum_\nu a_{\nu,t}=a_t,\quad
 \sum_\nu a_{\nu,t}p_{\nu,t}=a_tp_t,\quad
 \sum_\nu a_{\nu,t}d_{\nu,t}=a_td_t. \tag{17}
\]
所以所有行的负自能只合为原 \(-a_t\|q_t\|^2\)，阈值项也只合为原的一次费用。每行使用同一个实际接收 \(q_t\)；双线性型的参数次序未交换。

实际源仍为
\[
 \Sigma=-2\partial_z|\nabla F|^2-4\partial_z((b^r/r)F^2)
                -(\partial_zb)\cdot\nabla F^2.
\]
定义
\[
 \lambda_{\nu,t}(v)=a_{\nu,t}^{-1}\int_{b_0}^{v}w_{\nu,t}(s)ds
\]
于正 \(a_{\nu,t}\) 上，零行取零。则 #359 的同一实际 Duhamel 式给
\[
 d_{\nu,t}=A^{-1}\int_{b_0}^t\lambda_{\nu,t}(v)S_b(t,v)\Sigma(v)dv,\qquad
 \sum_\nu a_{\nu,t}\lambda_{\nu,t}(v)=a_t\lambda_t(v). \tag{18}
\]
沿用该文的联合泛函解释，不宣称 \(\Sigma\) 各项分别绝对可积。(8) 对每个非空行的同权平均仍成立；但 (18) 表明这些再生费用共用同一历史，不能按行各领一份独立耗散预算。

还可准确看见改用全失配平方的代价：
\[
 \sum_\nu a_{\nu,t}\|d_{\nu,t}\|^2
 =a_t\|d_t\|^2+\sum_\nu a_{\nu,t}\|d_{\nu,t}-d_t\|^2. \tag{19}
\]
额外方差非负且可严格正。方向性配对 (16) 没有这个新增平方费用；不能将 (19) 左端按等号换成原全失配平方。

## 6. 固定早行有界，失败须留下任意晚的正行

先证明一个必要的终点一致性。对每个固定已达到的 \(\tau_\nu<T_*\)，
\[
 \sup_{b_0\le T<T_*}|\mathcal V_\nu(W_T;\theta)|<\infty. \tag{20}
\]
常数可依赖这条早行、父解和 \(b_0\)，不声称随 \(\nu\) 一致。证明使用原物理核，不假设标签停止出生后能量单调。

令 \(L_0(s)=\int|G_0(s)|d\mu\le\sqrt2D_c(s)\)，
\(A_k(t)=\int r|G_k(t)|d\mu\le D_\theta(t)\)，其中
\(\int_a^{T_*}D_\theta<\infty\)。由[整门正核与变差估计 (6)](../xi-whole-gate-axial-sign-20261206/README.md)，
\[
 |\mathfrak B(A^{-1}S_b(t,s)G_0(s),q_t)|
 \le C\,L_0(s)A_k(t)(t-s)^{-1/2}. \tag{21}
\]
这里 \(L_0\) 没有额外的 \(r\)，而 \(A_k\) 有额外的 \(r\)，不能混用测度。该行出生满足 \(s<\tau_\nu\)。取固定 \(h>0\) 使 \(\tau_\nu+h<T_*\)。\(t\le\tau_\nu+h\) 部分在一个固定正规前缀上，\((t-s)^{-1/2}\) 可积；\(t>\tau_\nu+h\) 部分由
\[
 C h^{-1/2}\left(\int_{b_0}^{\tau_\nu}L_0(s)ds\right)
                 \left(\int_{\tau_\nu+h}^{T_*}A_k(t)dt\right)<\infty
\]
控制。原 \(w_{\nu,t}\le1\)，故这也控制该行带权的绝对值，得到 (20)。同档／相邻滞后从未在这里删去。

**一个充分条件。** 写 \(\beta=1/256\)，先固定使 (4) 对 \(\epsilon=\beta/4\) 成立的晚 \(b_0\)。若在这一个父解上
\[
 \lim_{\nu\to\infty,\ \tau_\nu<T_*}
   \sup_{\max(b_0,\tau_\nu)\le T<T_*}
       [\mathcal V_\nu(W_T;\theta)]_+=0, \tag{22}
\]
则
\[
 \mathcal R_0(W_T;\theta)\le(\beta/2)P_c(W_T)+C_{b_0}
 \quad\text{于全部正规终点}. \tag{23}
\]
证明：用 (20) 一次支付有限个早行。晚行统一小于 \(\delta\)，于是 (11)、(15) 给
\(\mathcal W^0\le\delta C_{\rm count}P_c+C_{\delta,b_0}\)。取 \(\delta=\beta/(4C_{\rm count})\)，再只用一次 (4)，即得 (23)；这个 \(\delta\) 已足够，不必预先证明整个零极限。若只达到有限个记录，(20) 直接支付全部行。这里 (22) 是新增、尚未证明的充分前件，不能由 (7) 或 (11) 倒推出。任意小系数的推广须先按该系数重新选择满足 (4) 的晚 \(b_0\)，不能把 (4) 的量词升级为同一 \(b_0\) 对所有误差都成立。

**原失败的同父必要条件。** 对刚固定的 \(\beta,b_0\)，若同一父解满足
\[
 \sup_{b_0\le T<T_*}
       [\mathcal R_0(W_T;\theta)-\beta P_c(W_T)]=+\infty, \tag{24}
\]
则必有无限多个已达到的记录，而且
\[
 \boxed{\forall\nu_0\ \exists\nu\ge\nu_0\
        \exists T\in[\max(b_0,\tau_\nu),T_*):
        \mathcal V_\nu(W_T;\theta)>
        \kappa:=\frac{\beta}{4C_{\rm count}}>0.} \tag{25}
\]
若 (25) 失败，则某个晚尾所有行对所有终点都至多 \(\kappa\)；由 (20)、(11)、(15)、(4)，原余项至多
\((\beta/4+\kappa C_{\rm count})P_c+C=\beta P_c/2+C\)，与 (24) 矛盾。

量词必须保留：所有行都来自**同一个**假设失败父解；终点 \(T\) 可随行变化。没有要求这些正行在同一个终点同时为正，也没有声称每行随 \(T\) 单调、正净额永久保留或级数已发散。对原整窗取 \(\theta=1\)；若从更早的原失败前缀抽取此晚窗，继续使用 [#352 的原窗恢复](../xi-whole-window-source-pair-renewal-20261209/README.md)，不免费分配原超额到某一个滞后支。

## 7. 审查结果、文献边界和下一项

| 检查点 | 结果或未结义务 |
| --- | --- |
| 两类费用 | 新的 (7) 是临界加权物理耗散的下界；已有 (11) 是原 \(P_c\) 对记录数的上界。两条不同方向的不等式不推出 \(m\mathcal D\) 的原预算上界。 |
| 记录端点、空门、平台 | 使用首次达到时刻，区间为 \(s<\tau_\nu\le t\)。在空门上不除以零。#366 的恒峰值构造没有活跃原对，不会生成本稿的正行见证。 |
| 一次支付和符号 | (13)、(15)、(17)、(18) 分别保留时间对、总净功、负自能及联合源权。没有每行重复核恢复费用，也不将行正部之和认作原净功。 |
| 窗口量词 | 先按 \(\beta/4\) 选择满足 (4) 的晚 \(b_0\)，再统一全部终点。自审将草稿中过强的“固定 \(b_0\) 上任意小系数”改为 (23)，避免省略核恢复误差与截点的依赖。 |
| 尺度 | \(m\mathcal D\,dv\)、\(P_c\)、\(\mathcal V_\nu\) 均不变；\(\int\mathcal D\,dv\) 按长度缩放。\(p,q\) 为三次幂，\(a_{\nu,t}\) 为负二次幂，故单接收密度二次幂、时间积分零次幂。 |
| 已有论证的复用 | (10)–(11)、(4)、(21) 分别依赖 v0.50、#359、整门变差核的内部解析链。文献只支持其相应 mild／能量工具；不把引用当成整份新证明已发表于文献。 |
| 形式与数值 | 连续证明为本会话内部推导和自审。有限记录表只查代数，不是 NS 实现。无 NS 数值模拟、独立同行评议、新颖性确认或新 Lean 验收。 |

**下一项的实际读数**是一个晚记录 \(\tau_\nu\) 上的 (14)，保留原 \(1/N(s,t)\) 时间权、真实传播以及未来接收的正负抵消。需要证明它统一小于 \(\kappa\)，或使晚尾满足 (22)。可先在该截点合并实际出生标签，再与未来终端共同配对；但原 \(\eta_t(s)\) 和 \(1/N(s,t)\) 随接收时刻变化，截点标签通常仍带 \(t\) 标签。不能未经证明把它当成一份终端无关证书，也不能使用已被审查排除的“源停止后标签能量必单调”。

本稿没有给 \(\mathcal V_\nu\) 的新统一上界，也没有原门正功反例。原 \(P_c/256+C\)、对角／相邻项、完整统一余额、首次奇异排除、续解连接及同族 Hall 仍开放；记录分摊本身不是 Hall 所需的真实 occurrence family 证书。

[检查脚本](check.py)与[精确输出](check.json)完成 40 项命名辅助检查，包含 184 组有理幅值门／记录分摊、28 组非对称双线性有符号重组及前缀、238 组累计权、21 组失配方差检查；另核对 Oseen 缩放、半档费用常数、v0.50 插值指数和纯子午初值。这些有限检查不认证上游连续 PDE 引理。运行同目录的 check.py 可重新生成输出。

BRK state／contract／frontier 本轮均会话终止，无法刷新；已回读并发 [#368 的本地预览接入与线上阻塞报告](../../../brk/preview-read-integration-20261209/REPORT.md)，该工程回归不认证本稿数学或恢复当前线上 head。本轮未恢复节点或新建形式任务。静态三个 minimax 消费者、NS-127 形式证书、NS-128/129 Gaussian 历史修复及其形式组合边界维持原范围。原量词、固定阈值和并发 Ξ 工件均不改写。
