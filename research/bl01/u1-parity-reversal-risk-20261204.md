# BL-01｜分组反转率与固定乘积表的一位基线收益

日期 2026-12-04（Asia/Shanghai）。解析接手基准为 9af3f210a7263183a4266308a4f376887b9d0198。继续同一 U(1) Gaussian 浴、独立评分探针、两位存储和 PR #210 的读出依赖方向。报告沿用 \(g(u,v)=pu+qv+r_0uv\)，\(p=r_0=-3/50000,\ q=-517/500000\)。[联合标定盒](https://github.com/paynebrian713-stack/BRK/blob/df36c68aefff93c9ead6588e03f285e0dda58325/research/bl01/u1-calibration-box-20261202.md) · [原乘积表](https://github.com/paynebrian713-stack/BRK/blob/a3a6670ea6817287635c3e219fb79ffa00998419/research/bl01/u1-persistent-product-report-20261204.md) · [PR #210 方向控制](https://github.com/paynebrian713-stack/BRK/blob/300d54e3369d0e1ef6e6592912367acfe72819d5/research/bl01/u1-readout-selected-directions-20261204.md)

## 1. 全标定盒的两条实际风险保证

写入后令 \(R=V_j,\ S=Z_j\)，方向 \(D_j\in\{\pm1\}\) 的条件均值为预定四行 \(\theta_j(R,S)\in[-1,1]\)。两个单槽的条件翻转率均为 \(\epsilon_j\in[0.0624,0.0626]\)，同时翻转率为 \(\epsilon_j[1+R\theta_j(R,S)]/2\)。标志每窗新抽，方向不持久存储。独立公平初始化和其余原联合标定条件保持，包括 \(N=24\)、额外局域旋转、独立评分准备和报告误差预算。

在任意有限评分轮 \(t\ge2\)，固定表 \(g\) 与同一实际评分律下只知最新一位的最优报告比较。以下两条条件均约束各个写入间隔，包括预热。

| 实际反转条件 | 每轮风险改善严格下界 | 仅凭绝对报告误差时的下界 |
| --- | ---: | ---: |
| \(\Pr(D_j=-1)\le1/16\) | \(6.45\times10^{-9}\) | \(5.86\times10^{-9}\) |
| 对 \(e=\pm1\)，\(\Pr(D_j=-1\mid RS=e)\le1/8\) | \(1.68\times10^{-9}\) | \(1.08\times10^{-9}\) |

表中较强的下界使用当前两位、给定时钟及独立报告创新。所有下界在整个原标定盒成立，任意有限 \(L\) 个评分轮的总期望改善可乘 \(L\)。

第二条可允许确实达到 \(1/8\) 的总体反转率。例如取名义有限脉冲与 \(\theta_j(R,S)=3/4+S/4\)（每窗相同）。原始两个读出各自公平，因而组内两个反号读出等概率。两个分组及总体的反转率均恰为 \(1/8\)，而 \(S=-1\) 时逐读出反转率可达 \(1/4\)。在 \(\epsilon=1/16\) 时合成标志行的概率分母整除 64，逐窗可用 6 个新公平位抽取。

## 2. 分组标定约束同时作用的两个系数

省略时间下标，沿用

\[
\theta(r,s)=\theta_0+\theta_R r+\theta_S s+\theta_{RS}rs,\qquad
\omega=1-\theta_0,\quad h_j=1-2\epsilon_j,\quad \zeta_j=2\epsilon_j,\quad
\kappa_j=h_j+\zeta_j\theta_{R,j}.
\]

给定共同谱，写入均值为 \(m_j+d_j U_j\)，令 \(M_U,M_V,J\) 为条件槽均值与条件槽积。置 \(W_j=m_j+d_jM_{U,j}\)。沿用 \(M'_{U}=h_j M_V,\ M'_V=h_j W_j\)。理想谱下 \(m,M_U,M_V,W\) 为奇，\(d\) 为偶，槽积满足

\[
\begin{aligned}
J^E_{j+1}&=\kappa_j(m_jM_{V,j}+d_jJ^E_j)+\zeta_j\theta_{S,j},\\
J^O_{j+1}&=\kappa_j d_jJ^O_j+\zeta_j(\theta_{0,j}W_j+\theta_{RS,j}M_{V,j}).
\end{aligned}
\tag{1}
\]

在原总体上界下，PR #210 给 \(\omega\le w=0.129\)，各个非常数系数绝对值至多 \(\omega\)。下面把实际分组上界转为另一组系数界。

取只保留 \(h_j,\kappa_j\) 的外部参考。参考原始对的乘积均值绝对值小于 \(0.009\)，如 PR #210 由两条相反奇偶性的谱路径得到。未对方向作限制时，\(0\le\kappa_j\le1,\ |\theta_{S,j}|\le1\)，所以由 (1) 和前窗公平初始化，理想原始对的乘积均值绝对值至多

\[
H_{\mathrm{raw}}=0.009+\frac{a\zeta_+}{1-a},\qquad a=0.501,\quad\zeta_+=0.1252 .
\]

两组各有理想概率至少 \((1-H_{\mathrm{raw}})/2>0\)。实际原始对与理想原始对的 TV 至多 \(T_{\mathrm{raw}}\)，由 PR #210 四行耦合给出。令 \(P_{\rm act}^{e}\) 为组 \(e\) 的实际反转概率。函数 \(\mathbf1_{\{RS=e\}}[(1-\theta(R,S))/2-P_{\rm act}^{e}]\) 的值域宽度至多 1，在实际律下的期望为零。因此在理想律下，

\[
\Pr_{\rm id}(D_j=-1\mid RS=e)\le P_{\rm act}^{e}
                    +\frac{2T_{\mathrm{raw}}}{1-H_{\mathrm{raw}}}.
\]

理想两槽各自公平，故原始对在任一组内的两个反号读出等概率。于是理想组均值分别是 \(\theta_0+\theta_{RS}\) 与 \(\theta_0-\theta_{RS}\)。对组条件 \(1/8\)，得到

\[
\omega+|\theta_{RS}|\le \tfrac14+\frac{4T_{\mathrm{raw}}}{1-H_{\mathrm{raw}}}<w=0.250001.
\tag{2}
\]

由于同组两行均不超过 1，\(|\theta_R+e\theta_S|\le\omega-e\theta_{RS}\)。两组合用给

\[
|\theta_R|+|\theta_S|\le\omega+|\theta_{RS}|\le w .
\tag{3}
\]

这个约束允许在同一更新中只付一次 \(\theta_R,\theta_S\) 的最坏风险。实际两组都有正概率。上节示例中名义截断角的奇性保持 \(R,S\) 各自公平，因此其分组概率等式也在有限控制中成立。

## 3. 共享二窗相关的评分界

记 \(h=0.8752,\ \gamma_+=1-0.499^2,\ \gamma_-=1-a^2\)，以及

\[
W_*=\frac{\gamma_+}{3(1-ah^2)},\quad
J_*=\frac{\zeta_+ W_*}{1-ah}.
\]

单槽均值界仍为 \(\|W\|_2\le W_*,\ \|M_U\|_2\le h^2W_*,\ \|M_V\|_2\le h W_*\)。两种标定下都能使用**固定方向时同样的 \(J_*\)**。证明是 \(|\theta_R|,|\theta_{RS}|\le\omega,\ \theta_0=1-\omega\ge0\)。将 \(\|J^O_j\|_2\le J_*\) 代入 (1)，右端至多

\[
ahJ_*+\zeta_+ W_*+\zeta_+\omega [aJ_*-(1-h)W_*]\le J_*,
\]

因为 \(a\zeta_+/(1-ah)<1-h\)。从零值归纳。

令 \(x_+=0.0015629/0.08999,\ x_-=0.0015328/0.09101,\ y=|R_2|\)，\(y_-=0.00015439/0.09101,\ y_+=x_+/4\)。过去至 \(t-2\) 的谱块与 \(S_t\) 的 Gaussian 最大相关常数可取 \(K_2(y)=1.06y\)。几何平方和及白化给 \(y/\sqrt{(15/16)(1-(8/3)x_+)}<1.06y\)。同时仍可用 PR #208 的 \(K_{12}=0.0192\) 控制整个近窗二元块。用其一次投影和三次以上阶预算，定义

\[
\begin{aligned}
D(y)&=a\left[\frac{K_1 D_c x_+}{3}+1.06y\,\nu_+\ell_+(0.608+x_+^2/7)+\frac{K_{12}^3}{3}\right],\\
L_*&=0.1248\,\gamma_-\nu_-^2(0.367)\ell_-^2 x_-,\qquad
L(y)=L_*-D(y)\zeta_+h^2W_* ,
\end{aligned}
\]

其中 \(K_1=0.0184,\ D_c=7\nu_+^2\ell_+/12\)。正弦最近项和 (1) 给乘积评分矩 \(F=\mathbb E[UVY]\) 的界

\[
-F\ \ge\ (1-\omega)L(y)-D(y)\kappa_j J_*
-\frac{\zeta_+ hW_*\,1.06y}{3}|\theta_{RS}|,
\quad j=t-1 .
\tag{4}
\]

PR #195 的旧槽评分估计在把 \(y\) 换成最小端点之前，已有 \(B=\mathbb E[UY]\le-\beta y\)。外部参考逐窗新抽给短路径乘积均值至少 \(h_-^2\)。这条证明可用

\[
\begin{aligned}
\beta&=h_-^2\gamma_-\nu_-^2(0.367)\ell_-^2-T_B,\qquad h_-=0.8748,\\
T_B&=\frac{a\gamma_+}{3(1-a)}
\left[\frac{33}{32}\left(\frac{D_c y_+}{3}
 +\frac{\nu_+\ell_+(0.608+y_+^2/7)}{50}\right)+
 \left(\frac{33}{32}\right)^3\frac{y_+^2}{3}\right].
\end{aligned}
\]

反馈的两条槽—评分边缘与外部参考相同，所以此 \(B\) 界及 \(|C-q|<E_C=5.551\times10^{-5}\) 保持。以上两个涉及 \(y\) 的界按同一浴取值。[外部评分矩逐项估计](https://github.com/paynebrian713-stack/BRK/blob/995984b290c264d4e37222a9664c8f2154cd2074/research/bl01/u1-exogenous-flips-20261203.md) · [Gaussian 投影界](https://github.com/paynebrian713-stack/BRK/blob/a3a6670ea6817287635c3e219fb79ffa00998419/research/bl01/u1-persistent-product-report-20261204.md)

## 4. 将乘积尾项与槽积成本合进风险

记 \(k=|p|=|r_0|\)，\(\kappa_*=h+\zeta_+ w\)，以及 \(A^0_*=\mathcal K(\gamma_+/3)hW_*\,\kappa_* /(1-a\kappa_*)\)，其中 \(\mathcal K=(100x_+/49)/(1-100y_+/49)\)。这是外部参考 \(|A^0|\) 的上界。由其 \(J\) 递推展开，源项 \(m_i M_{V,i}\) 分属两块奇偶谱；后续各偶因子 \(c_j\) 可按奇偶块分入两函数而保持中心及范数界，再用 PR #191 的奇偶块相关估计。[外部槽积展开](https://github.com/paynebrian713-stack/BRK/blob/b6eb863718ca6adf3000ef87e87134b7feda8979/research/bl01/u1-cross-slot-flips-20261203.md)

理想两槽公平、评分目标中心化。对一位最优基线，\(g\) 的收益为

\[
I_t^{\rm id}(g)=2k(-B-F)-2k^2-(C-q)^2-2pq A .
\tag{5}
\]

**总体条件。** 取 \(w=0.129\)。偶部差的绝对值至多 \(M_{\rm ev}=\zeta_+w/(1-a\kappa_*)\)，由 (1) 的常数源项归纳。用 (4) 与 \(B\) 界，

\[
\Xi_{\rm tot}(y)=\beta y+(1-w)L(y)-D(y)\kappa_*J_*-\frac{\zeta_+whW_*\,1.06y}{3}.
\]

则 (5) 至少为 \(2k\Xi_{\rm tot}(y)-2k^2-E_C^2-2pq(A^0_*+M_{\rm ev})\)。\(\Xi_{\rm tot}\) 的斜率大于 \(0.0300\)，所以在 \(y_-\) 代入即可覆盖整个标定盒。

**分组条件。** 取 \(w=0.250001\)。式 (3) 使偶部差的统一上界降到 \(M_{\rm ev}=\zeta_+w/(1-ah)\)。若前轮偶部差在此界内，则当前差的绝对值至多

\[
a h M_{\rm ev}+\zeta_+[a M_{\rm ev}|\theta_R|+|\theta_S|]\le M_{\rm ev},
\]

因为 \(aM_{\rm ev}<1\)。对 (4) 的 \(\theta_{RS}\) 项，\(L(y)\ge \zeta_+hW_*\,1.06y/3\) 在全域成立。由 (2) 得 \(-F\ge(1-w)L(y)-D(y)\kappa_jJ_*\)。将当前 \(\theta_R\) 引起的 \(\kappa_j\) 放大与 \(A-A^0\) 合付，超出 \(h\) 的部分至多

\[
\zeta_+\big[(2kD(y)J_*+2pq a M_{\rm ev})|\theta_R|+2pq|\theta_S|\big]
\le 2pq\zeta_+w.
\]

最后一步因 \(2kD(y)J_*+2pq a M_{\rm ev}\le2pq\)，再用 (3)。加上 \(2pq ahM_{\rm ev}\) 后正好为 \(2pq M_{\rm ev}\)。因此用

\[
\Xi_{\rm grp}(y)=\beta y+(1-w)L(y)-D(y)hJ_*
\]

代入同一个风险下界式。斜率大于 \(0.0330\)，也只需检验 \(y_-\)。这两个正斜率属于已证明的风险下界。

## 5. 有限实现与复算

PR #210 的同谱四行耦合在全部标志行的 TV 上界 \(\tau=0.1252\) 下成立。以 \(d_*=\delta_{24,\max}+\xi\)，槽误差上界为 \(E_U=(1+3\tau)d_*/[1-a-\tau(1+3a)]\)、\(E_V=(1+\tau)d_*/[1-a-\tau(1+3a)]\)。原始对界为 \(T_{\mathrm{raw}}=E_V+aE_U+d_*\)，评分三元组界为 \(T=E_U+E_V+d_*+\sigma\)。它们同时适用于两条条件。

用通用平方损失界，实际 \(g\) 和实际一位最优基线的合计扣减至多 \(8T+4\eta+\eta^2\)。只用两位且报告创新独立时可以按矩付费。令 \(s_*=2T\)，各三元组矩的误差至多 \(s_*\)；由一位最优报告的二值正交投影，额外一阶均值项为 \(-2pr_0\mu_V-2qr_0\mu_U-(\mu_Y-\mu_V C)^2/(1-\mu_V^2)\)。因此相对 (5) 的总矩损失至多

\[
s_*[4k+2pq+2E_C+s_*+2k(|p|+|q|)]
+\frac{s_*^2(1+|q|+E_C+s_*)^2}{1-s_*^2}.
\]

报告另付 \(\eta^2+2\eta[|p|+|q|+|r_0|+K_1(h W_*+J_*)/3+s_*]\)，由理想评分条件信号的三矩界与 TV 扩展得到。取原 \(\xi,\sigma,\eta\) 同时上界 \(10^{-12},10^{-11},10^{-10}\)，有理数预算给第 1 节结果。

只保留两个预测槽。更新使用逐次新随机数，时钟、局域写入和独立评分资源沿用原口径。分组概率是逐窗总体量，器件抽样估计成本另计。

精确有理数复算覆盖实际分组转换、两个正斜率、耦合与风险下界。有限人工谱枚举检查 48 项评分风险恒等式和 64 项分组反转率对照，包含带偏评分律及原始读出组内的扰动。统一有限轮由上述解析估计证明。BRK 服务接口未公开 BL-01 契约与前沿，形式验收、独立同行复核及器件实测待做。[复算脚本](verify_u1_parity_reversal_risk.py) · [算术归档](u1-parity-reversal-risk-check-20261204.json)

下一项检验能否从每轮实际分组概率和可观测的标志矩恢复更低成本的风险判据，减轻对四行全部参数的标定。原 §5.4 与非交换消费者继续独立核查。
