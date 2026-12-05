# BL-01｜实际旧相位的驻留、跨圈频率与条件抵消

2026-12-06（Asia/Shanghai），接手主线基准 20865a9691dcca9c6e7f5e7da56142f61e94c9ab。承接 PR #261 的逐窗恢复问题。在原协议中直接控制相移的变化与完整跨圈次数，并构造有正概率的真实历史，证明低跨圈频率仍能伴随不利相位的长时间驻留。通过实际读出的条件平方风险和无条件的抵消阈值，说明还需控制哪一项相位占用。[原逐窗恢复判据](https://github.com/paynebrian713-stack/BRK/blob/80330baa574f4169a942d8a730a7f3ad59ccb10a/research/bl01/u1-directional-winding-recovery-20261206.md)

## 1. 原对象和本轮结果

沿用原零荷 \(U(1)\) 热浴、\(\beta=2\pi,\nu=1/2,N=24\)，固定 \(\alpha>0\)，原每窗用同一概率 \(p\in(0,1)\) 激活定向 Weyl 脉冲，物理截断 \(M\ge1\) 有限。去交错后，\(L_j=Z_jY'_j\)。在共同热谱 \(W\) 和过去给定时，\(Y'_j\) 的均值为 \(\psi(W_j+h_j)\)，\(h_j=-\alpha\sum_{\ell=1}^M L_{j-\ell}/\ell\)，\(\psi=\psi_{24}\) 为奇的 \(2\pi\) 周期读出响应，\(|\psi|,|\psi'|\le\nu\)。\(Z_j\) 是独立 Bernoulli\((p)\) 激活位，与共同谱及读出所用的新随机量独立。负指标载体和激活位为零。定义用于分析的旧相移

\[
 x_j=-\alpha\sum_{K<\ell\le M}\frac{L_{j-\ell}}{\ell},\qquad K\ge1.
\]

所有实际记录从同一热态开始并沿原因果仪器演化。持续储存的是两位实际测量。\(K\)、相位及下文用于条件化的事件只参与证明。物理控制仍需覆盖后继 \(M\) 窗，每窗原读出的范数作用量至多 \(\pi/12\)，附加脉冲以一只可弃辅助位执行，其范数作用量至多 \(\arcsin\sqrt p\)。[原因果概率律与装置](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L5-L53) · [零荷热态](https://arxiv.org/html/1109.2064v3)

本轮量词有三个层次。§2 的实际位移与频率界对全部有限截断和全部有限时域统一。§§3–4 给出在原实际律里有正概率的历史，分别检验驻留和给定历史子群上的风险。§5 的首次达到抵消阈值判据直接适用于整个实际律的无条件最优风险。

## 2. 真实位移及完整跨圈频率

设 \(D\ge0\) 为整数，\(a_\ell=\mathbf1_{\{K<\ell\le M\}}/\ell\) 对正指标成立，其余取零。记 \(w_\ell=|a_\ell-a_{\ell-D}|\)。移位前后核的总质量相同。正差只出现在滞后 \(K+1,\ldots,\min(M,K+D)\)，其余非零差为负，因为共享支撑上的权重随滞后减少。因而

\[
 \sum_\ell w_\ell=2\sum_{\ell=K+1}^{\min(M,K+D)}\frac1\ell,\qquad
 \max_\ell w_\ell\le\frac1{K+1},\qquad
 \sum_\ell w_\ell^2\le 4/K.                                                     \tag{1}
\]

这包括 \(M\le K\) 的空核及两支撑分离的情形。于是对每个任意给定的 \(s,s+D\)，实际差 \(|x_{s+D}-x_s|\) 由 \(\alpha\sum_\ell w_\ell Z_{s+D-\ell}\) 支配。该独立加权和的均值至多 \(2\alpha p\log(1+D/K)\)，方差至多 \(4\alpha^2p/K\)，单项中心化绝对值至多 \(\alpha/K\)。由 Bernstein 界，对全部 \(y>0\) 有

\[
 \Pr\{|x_{s+D}-x_s|\ge 2\alpha p\log(1+D/K)+y\}
 \le \exp\!\left[-\,\frac{K y^2}{2(4\alpha^2p+\alpha y/3)}\right].                 \tag{2}
\]

以上只使用激活位的独立性，读出符号依然由真实反馈决定。对 \(D=1\) 还有
\(\mathbb E|x_{s+1}-x_s|\le 2\alpha p/(K+1)\)。
[原加权 Bernstein 证法](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L76-L92)

对阈值 \(A>0\)，令 \(C_A(J)\) 为 \([0,J]\) 内端点相移相差至少 \(A\) 的两两内部不相交时间段的最大个数。这个定义计入完整跨过两个相距足够远的相位区间，例如从 \([2\pi m-d,2\pi m+d]\) 到相邻周数区间时取 \(A=2\pi-2d\)。它按实际位移计数。

令 \(K=K(p)=\lfloor e^{a_0/p}\rfloor\) 为 PR #260 的长滞后，\(a_0>0\) 固定。对固定 \(\alpha,A\)，取充分小的 \(p>0\)，选择

\[
 B=\left\lfloor \frac K2\big(e^{A/(16\alpha p)}-1\big)\right\rfloor \ge 1.
\]

在任何预定的长度 \(2B\) 窗段内，(2) 给整个窗段相移振荡至少 \(A\) 的概率至多 \(2B e^{-c_1 K}\)，其中 \(c_1>0\) 与有限 \(M,J\) 无关。证明以该段首窗为参照，振荡至少 \(A\) 意味至少一个值与首窗相差至少 \(A/2\)。均值上界始终至多 \(A/8\)，再对 \(2B\) 个窗求并集。对任意 \(J\ge0\)，计数中长度大于 \(B\) 的段最多 \(J/B\) 个。其余段按起点落在的 \(B\) 窗块分组，落在同一块的段全包含在从该块起点开始的 \(2B\) 窗段内，且起点互异，最多 \(B\) 个。于是

\[
 \mathbb E C_A(J)\le J/B+(\lfloor J/B\rfloor+1)\,2B^2e^{-c_1K}
                    \le 2J/B+1.                                                \tag{3}
\]

最后一步使用 \(K\) 指数增长而 \(\log B=O(1/p)\)，对充分小的 \(p\) 有 \(2B^2e^{-c_1K}\le1\)。因此完整跨圈的平均频率有 \(O(B^{-1})\) 的上界，包括任意晚的实际评分位置。

## 3. 真实历史上的长驻留

固定目标相位 \(\theta=2\pi m+\varphi\)，其中 \(m\ge0\) 为整数，\(0<\varphi\le\pi/2\)。给定整数间隔 \(G>K\)，令 \(R=R_G\) 为最小正整数使

\[
 \theta_G=\alpha\sum_{\ell=G+1}^{G+R}\frac1\ell\ge\theta,\qquad t=G+R .
\]

有 \(0\le\theta_G-\theta\le\alpha/(G+1)\)。调和和的积分下界也给 \(R=O_{\alpha,\theta}(G)\)。定义远历史事件 \(\mathcal R_\pm=\{L_0=\cdots=L_{R-1}=\mp1\}\)，定义

\[
 E_G=(\mathcal R_+\cup\mathcal R_-)\cap\{Z_R=\cdots=Z_{t-1}=0\}.
\]

这个事件由窗 \(t\) 前的实际历史决定。在每个远历史窗，给定共同谱和过去，实现指定载体符号的条件概率在 \(p/4\) 与 \(3p/4\) 之间。后续静默标志独立，故

\[
 2(p/4)^R(1-p)^G\ \le\ \Pr(E_G)\ \le\ 2(3p/4)^R(1-p)^G .                       \tag{4}
\]

全谱和实际符号同时反号保持原律，因此条件于 \(E_G\)，两个方向等权。对于任意整数 \(T\ge1\)，取有限 \(M\ge t+T\)。方向给定后，远历史在 \(t+d\) 的确定性贡献是 \(\pm\alpha\sum_{\ell=G+1}^{G+R}1/(\ell+d)\) 对 \(0\le d\le T\)，与 \(\pm\theta_G\) 的差至多 \(\alpha\log(1+d/G)\)。新脉冲对 \(x_{t+d}\) 的贡献由 \(\alpha\sum_{K<\ell\le d}Z_{t+d-\ell}/\ell\) 支配。这些未来激活位在 \(E_G\) 条件下仍独立。

取 \(0<\eta<\min(\varphi,\pi-\varphi)/2\)，并令
\(T=\lfloor K(e^{\eta/(8\alpha p)}-1)\rfloor\)。
对充分小的 \(p\) 有 \(T\ge1\)。选 \(G\) 足够大，使 \(\alpha/(G+1)+\alpha\log(1+T/G)\le\eta/4\)。新脉冲支配量的均值至多 \(\eta/8\)，方差至多 \(\alpha^2p/K\)，单项至多 \(\alpha/K\)。逐窗 Bernstein 界加并集给

\[
 \Pr\bigl(\max_{0\le d\le T}|x_{t+d}\mp\theta|>\eta\mid E_G,\mathcal R_\pm\bigr)
 \le T e^{-c_2 K}.                                                              \tag{5}
\]

沿用 \(K=K(p)\) 时，右端随 \(p\) 趋于零。在该长驻留段上，整数周数分别固定为 \(\pm m\)，且 \(\sin^2 x_{t+d}\ge\sin^2(\varphi-\eta)>0\)。\(m\ge1\) 时，实际历史从零相移到这里已经发生净跨圈。因此，实际完整跨圈稀少的论证还须估计各相位带的占用概率及驻留长度。(4) 给出这类显式历史的概率范围。

还可以在任意给定的有限 \(M\ge t+T\) 下反复构造这种驻留事件。把真实运行划分为长度 \(M+t+T+1\) 的不相交窗块。在每块先要求 \(M\) 个标志为零，再要求远段载体同号和后续 \(G+T\) 个标志为零。前 \(M\) 个零标志消除了更早脉冲对所考察相移的贡献，条件核仍按原浴演化。给定任何更早实际历史及共同谱，每块该事件的条件概率至少 \(q_G=2(p/4)^R(1-p)^{M+G+T}>0\)。它保证块内至少 \(T+1\) 个窗有 \(\sin^2 x\ge\sin^2(\varphi-\eta)\)。因此在 \(N\) 个完整块中，至少一次这种驻留的概率不低于 \(1-(1-q_G)^N\)，而这些块内各窗相位量期望之和至少为 \(Nq_G(T+1)\sin^2(\varphi-\eta)\)。这个下界保留了每块事件的稀有概率。

## 4. 真实条件律可逼近精确抵消

记 \(Q^{24}_\varphi\) 为在原四窗高斯块上加共同对称相位 \(\pm\varphi\)，再用原有限响应 \(\psi_{24}\) 生成四个输出的参考律。对最后三符号 \(B,C,Y\)，写其二窗矩为 \(r_{24}(\varphi)=\mathbb E[BC]=\mathbb E[CY]\)，\(q_{24}(\varphi)=\mathbb E[BY]\)。有一个 \(\varphi_*\in(0,\pi/2)\) 使 \(q_{24}(\varphi_*)-r_{24}(\varphi_*)^2=0\)。理由是相位 0 对应奇响应，二阶滞后的负高斯相关给严格负的 \(q_{24}\)。相位 \(\pi/2\) 对应偶响应，Hermite 展开给 \(q_{24}\ge(\mathbb E\psi(G+\pi/2))^2>1/16\)，而 \(r_{24}^2\le\nu^4=1/16\)。正响应均值界来自 \(\|\psi-\nu\sin\|_\infty\le2\delta_{24}\) 和 \(\nu e^{-1/2}-2\delta_{24}>1/4\)。二窗矩关于 \(\varphi\) 连续，故有此根。整体反号对称使该参考律的两位与最新一位的最优平方风险完全相等。[原有限读出下的端点符号](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L111-L145) · [Hermite 正交展开](https://perso.math.univ-toulouse.fr/ledoux/files/2024/01/GB-hermite-v1.pdf)

取 \(\theta=2\pi+\varphi_*\)，沿用 §3 的 \(E_G,t,R\)，取任意有限 \(M\ge t+3\)。再设 \(E_G'=E_G\cap\{Z_t=Z_{t+1}=Z_{t+2}=0\}\)，它发生在目标窗 \(t+3\) 的读出前，概率为 \((1-p)^3\Pr(E_G)>0\)。四个实际读出发生于窗组 \(I=[t,t+3]\)。给定方向，整个读出组的过去相移均由同一远历史确定，各窗离对应的 \(\pm(2\pi+\varphi_*)\) 至多 \(4\alpha/G\)。各局域读出仍由独立的新辅助量生成。

需要控制选择稀有远历史对热谱的偏置。将 \(W_I=\mu+V\) 线性投影到 \(W_0,\ldots,W_{R-1}\)，\(\operatorname{Var}\mu_j\le v_*\chi^{2G}\)，\(v_*=1/200,\chi=e^{-2}\)。\(V\) 与远热谱及其辅助随机量独立，因而与 \(\mathcal R_\pm\) 独立。静默标志由独立随机量产生，对条件热谱无额外选择。若中心高斯量 \(X\) 的标准差为 \(\sigma\)，任意正概率事件 \(E\) 上有
\(\mathbb E[|X|\mid E]\le\sigma\sqrt{2\log(2/\Pr E)}\)。
这来自 Jensen 与 \(\mathbb E e^{\lambda |X|}\le2 e^{\lambda^2\sigma^2/2}\) 再对 \(\lambda>0\) 优化。以一份独立同律的 \(\widetilde\mu\) 替换 \(\mu\)，得到原四窗联合热谱 \(V+\widetilde\mu\)。因 \(\Pr(\mathcal R_\pm)\ge(p/4)^R\)，每个热谱坐标的条件替换在 \(L^1\) 至多 \(\sqrt{v_*}\chi^G[1+\sqrt{2(\log 2+R\log(4/p))}]\)。[原高斯块的延迟预测方差界](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L35-L62)

共用每窗的新均匀抽样量，再用 \(|\psi'|\le\nu\) 和二值概率的因子 \(1/2\)，给出实际条件四窗律和精确参考律的总变差

\[
 \|P_I(\cdot\mid E_G')-Q^{24}_{\varphi_*}\|_{\rm TV}\le
 \epsilon_G=2\nu\left[\frac{4\alpha}{G}
  +\sqrt{v_*}\chi^G\big(1+\sqrt{2(\log2+R\log(4/p))}\big)\right].               \tag{6}
\]

对固定 \(p>0\)，\(R=O_{\alpha,\theta}(G)\)，所以 \(\epsilon_G\to0\)。条件实际律保持反号对称，且 \(|\mathbb E[BC\mid E_G']|\le\nu\)，因为给定远历史、静默标志和共同谱后，局部读出完备且条件均值绝对值至多 \(\nu\)。由二值平方风险的条件投影公式，三条二窗相关各改变至多 \(2\epsilon_G\)，条件比较增益在

\[
 0\le R^*_{P\mid E_G'}(C)-R^*_{P\mid E_G'}(B,C)
      \le\frac{36\epsilon_G^2}{1-\nu^2}.                                      \tag{7}
\]

因此对同一个 \(p\) 和 \(\alpha\)，原实际协议有正概率的历史子群，使额外一位在条件预测中的最优收益任意接近零。评价子群 \(E_G'\) 只用于分析。其小概率由 (4) 控制，整个实际律的风险仍需另行估计。

## 5. 无条件固定表的必要侧条件

沿用 PR #259 的短滞后 \(K_0=\max(1,\lceil\frac12\log(1/p)\rceil)\)，令 \(\Theta_s=-\alpha\sum_{K_0<\ell\le M}L_{s-\ell}/\ell\)，\(u_s=\mathbb E_P\sin^2\Theta_s\)。这里只在实际无条件律 \(P\) 上评价。用 (1) 取 \(D=1,K=K_0\)，以及 \(\sin^2\) 的 Lipschitz 常数 1，得到 \(u_0=0\) 且

\[
 |u_{s+1}-u_s|\le \frac{2\alpha p}{K_0+1}.
\]

记 \(u_*\in(0,1)\) 为原理想共同相位多项式 \(\Delta(u)=q(u)-r(u)^2\) 的唯一根，其导数上界为 \(b\)。取 \(p\) 足够小，使原四窗误差 \(\varepsilon(p,K_0)\le H/128\) 且 \(2b\alpha p/(K_0+1)\le H/16\)，其中 \(H\le1\) 为原名义增益。若在一个可评分的锚点 \(s\le J-3\) 首次达到 \(u_s\ge u_*\)，则 \(|\Delta(u_s)|\le H/16\)。应用原实际 Bayes 增益界，使用 \(24\delta_{24}<H/32\) 与 \(\nu=1/2\)，得第 \(s+3\) 窗

\[
 R_P^*(C)-R_P^*(B,C)\le
 \frac{(H/16+6\varepsilon+12\delta_{24})^2}{1-\nu^2}
 \le \frac{H^2}{48}< H/2.                                                     \tag{8}
\]

所以原固定表若在整个给定前缀上维持两项 \(H/2\) 保证，该前缀的实际无条件相位量 \(u_s\) 必须始终低于 \(u_*\)。原充分阈值 \(u_{\rm safe}\) 仍给另一侧的可执行风险判据。(8) 把真正的全轮问题定位在是否会累积对不利相位的无条件占用。[原实际 Bayes 增益与 \(u_*\) 定义](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L110-L140)

## 6. 证据与接续

解析证明覆盖真实激活位驱动的位移、完整跨圈计数、一类真实历史条件下的长驻留及实际条件风险。另精确核对 380 组位移核恒等式及 6561 个有限序列的分块计数。条件算例取独立对称 \(S_j=\pm1/4\)、\(W_j=S_j+S_{j-1}/4\)、\(S_{-1}=0\)，相位主值 \(w\in[-1,1)\) 上的读出为 \(\operatorname{sgn}(w)\min(|w|,1-|w|)/2\)，周期为 2。用 \(\alpha=2/3,p=1/7,R=2,G=3\) 枚举 16 个后续输出状态，核对条件事件质量、四窗总变差界和平方风险公式。原热谱和原有限读出的结论由解析证明给出。BRK 本轮未返回 BL-01 契约及证明前沿。独立形式验收、装置实验和完整文献比较待完成。

接下来要在无条件的实际律下估计 \(u_s\) 或不利相位带的占用率，同时控制进入与离开。固定正强度下的全轮 \(H/2\) 双比较、原 §5.4、不同实际截断之间的概率律收敛和一般非交换消费者仍有独立义务。
