# BL-01｜旧相位集中与固定报告的双指数评分时域

2026-12-06（Asia/Shanghai），接手主线基准 85ac862bb0d20d3ee1a27e8913fb66b1efb3a123。承接 PR #259 的共同相位风险判据。将真实相移按滞后拆开，并对较旧部分单独求有符号解算子。所得噪声集中足以控制原固定报告表的两条实际平方风险，时域对所有有限物理截断统一。[原共同相位、实际风险和充分阈值](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md)

## 1. 命题和量词

在原零荷 \(U(1)\) 浴上使用原定向交错谐和 Weyl 脉冲，\(\beta=2\pi,\nu=1/2,N=24\)，固定 \(\alpha>0\)，脉冲只作用到第 \(M\) 个后继窗。每窗用同一个正激活概率 \(p\)，方向由实际新读出决定。预测者保留实际最新两位，沿用原无脉冲名义报告的固定四项标定表 \(\widehat F\)，名义均方标定误差至多 \(H/32\)。\(H>0\) 为原名义两位相对最新一位的平方风险增益。

**定理。** 对每个固定 \(\alpha>0\)，存在 \(p_0,a_0,c_0>0\)，使对任意 \(0<p\le p_0\)、任意有限 \(M\ge1\) 和

\[
 K=K(p)=\big\lfloor e^{a_0/p}\big\rfloor,\qquad
 3\le i\le J\le J_p:=\left\lfloor e^{c_0 K/2}\right\rfloor,
\]

在同一实际浴律 \(P\) 上，更新后的原固定报告 \(\widehat F\) 相对留旧两位和只读最新一位的最优报告，期望平方风险分别至少降低 \(H/2\)。在这个时域中，所有评分锚点的真实旧相位二次谐波均满足 PR #259 的充分阈值。尤其 \(\log\log J_p=a_0/p+O(1)\)。\(K\) 是证明中拆分相移的滞后，仪器仍使用给定的 \(M\)。

以下写 \(Y'_j=(-1)^jY_j,\ W_j=(-1)^jT_j,\ L_j=Z_jY'_j\)，并令 \(L_j=Z_j=0\) 对 \(j<0\)。给定共同热谱和过去，原读出的条件均值为 \(\psi(W_j+h_j)\)，其中 \(\psi=\psi_{24}\) 为有界奇响应，\(|\psi|,|\psi'|\le\nu\)，独立激活位 \(Z_j\) 的概率为 \(p\)。设 \(c=\mathbb E\psi'(W_j)>1/4\)，\(\gamma=\alpha p c\)。完整实际相移为 \(h_j=-\alpha\sum_{\ell=1}^M L_{j-\ell}/\ell\)。[原顺序概率和有限响应](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5-L30) · [原热谱与导数界](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L14-L62)

## 2. 较旧滞后的解算子

记 \(\mathcal H_K=\sum_{\ell=1}^K1/\ell\)，

\[
 A_M(z)=\sum_{\ell=1}^M z^\ell/\ell,\quad
 A_{\rm old}(z)=\sum_{K<\ell\le M} z^\ell/\ell,\quad
 A_{\rm rec}=A_M-A_{\rm old},\quad
 k(z)=\frac{A_{\rm old}(z)}{1+\gamma A_{\rm old}(z)} .
\]

以同一记号表示卷积核的系数，系数为零的过去按零延拓。假定 \(\gamma\le1/120,\ \gamma\mathcal H_K\le1/60\)。对每个 \(M\ge1\) 有

\[
 \alpha p\|k\|_1\le8,\qquad
 \|k\|_2\le2/\sqrt K,\qquad
 \|k\|_\infty\le2/K.                                                     \tag{1}
\]

当 \(M\le K\) 时 \(k=0\)。对 \(M>K\)，先估单位圆上的实部。在 \(0<|\theta|\le\pi\)，\(\ell|\theta|\le\pi/2\) 的前段余弦非负。剩余之首为 \(m>\pi/(2|\theta|)\)，Abel 求和给该尾段绝对值至多 \(1/[m|\sin(\theta/2)|]\le2\)。在 \(\theta=0\) 核为正，故整个单位盘有 \(\Re A_{\rm old}\ge-2\)。Parseval 给 \(\|k\|_2\le2\|A_{\rm old}\|_2\le2/\sqrt K\)。用 \(k=A_{\rm old}-\gamma A_{\rm old}*k\) 及 Cauchy–Schwarz 得 \(\|k\|_\infty\le1/(K+1)+2\gamma/K\le2/K\)。

对绝对和，利用原全核解算子 \(k_M=A_M/(1+\gamma A_M)\)，已知 \(\gamma\|k_M\|_1\le1+60\gamma\)。记 \(S_M=(1+\gamma A_M)^{-1}=1-\gamma k_M\)，因此 \(\|S_M\|_1\le5/2\)。在绝对可和的系数代数中，

\[
 k-k_M=-A_{\rm rec}S_M^2(1-\gamma A_{\rm rec}S_M)^{-1}.
\]

括号内用 Neumann 级数，\(\|\gamma A_{\rm rec} S_M\|_1\le(5/2)/60=1/24\)。故 \(\gamma\|k\|_1\le3/2+5/46=37/23<2\)，再用 \(c>1/4\) 便得 (1)。三个范数分别控制可预测项、噪声方差及单次噪声的最大权重。[全核绝对和的原证明](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L24-L70)

## 3. 真实旧相移的因果恒等式

定义 \(x_j=-\alpha(A_{\rm old}*L)_j\)、\(r_j=-\alpha(A_{\rm rec}*L)_j\)，故 \(h_j=x_j+r_j\)。令 \(\mu_j=\mathbb E[W_j\mid W_{<j}]\)，\(\sigma_j^2=1-\operatorname{Var}\mu_j\)，\(F_{\sigma_j}(v)=\mathbb E\psi(v+\sigma_j G)\)，\(G\) 为标准高斯。条件于因果历史 \(\mathcal F_{j-1}=\sigma(W_{<j},Y'_{<j},Z_{<j})\)，\(\mathbb E[L_j\mid\mathcal F_{j-1}]=p F_{\sigma_j}(\mu_j+h_j)\)。这是因为在给定过去热谱后，旧辅助随机量对当前高斯创新无额外约束。写

\[
 \begin{aligned}
 \xi_j&=L_j-pF_{\sigma_j}(\mu_j+h_j),&
 b_j&=F_{\sigma_j}(\mu_j),\\
 \eta_j&=F_{\sigma_j}(\mu_j+x_j+r_j)-F_{\sigma_j}(\mu_j+x_j),&
 e_j&=F_{\sigma_j}(\mu_j+x_j)-F_{\sigma_j}(\mu_j)-c x_j .
 \end{aligned}
\]

\(\xi_j\) 是鞅差，\(|\xi_j|\le2\)、条件方差至多 \(p\)。因果求解给实际律上的恒等式

\[
 x=-\alpha k*(\xi+p b+p\eta+p e).                                          \tag{2}
\]

近段误差满足 \(|\eta_j|\le\nu\alpha(A_{\rm rec}*Z)_j\)，这里 \(A_{\rm rec}\) 的系数非负。旧热谱方差 \(v_*=1/200\) 和有限导数逼近 \(\epsilon'=2^{-28}\) 给

\[
 |e_j|\le |x_j|\left[2\epsilon'+\frac{\nu}2 v_*+\nu\mu_j^2+\frac{\nu}3 x_j^2\right].
                                                                            \tag{3}
\]

此式来自 \(F_{\sigma,\infty}(v)=\nu e^{-\sigma^2/2}\sin v\) 的导数，使用 \(|1-\cos v|\le v^2/2\) 并沿长度 \(|x_j|\) 积分。因果投影还给任意有限向量 \(\mu=(\mu_0,\ldots,\mu_J)\) 的协方差算子范数小于 5。原热谱块的协方差谱上界为 \(7/6\)，而 \(W-\mu\) 的分量是相互独立、方差至多 1 的高斯创新。对任意确定向量 \(a\)，在 \(L^2\) 中估 \(\sum a_j\mu_j=\sum a_j W_j-\sum a_j(W_j-\mu_j)\)，即得 \(\|\operatorname{Cov}(\mu)\|\le(\sqrt{7/6}+1)^2<5\)。[热谱预测方差和准确余项](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L102-L150) · [改进的原热谱方差](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L35-L62)

## 4. 四个逐窗集中界与首次越界

固定一个半径 \(0<d\le1/4\) 和 \(\Lambda=\alpha p\mathcal H_K\le d/64\)。对每个窗 \(i\) 估计 (2) 中的随机输入。存在 \(c_0=c_{\alpha,d}>0\)，下列每个例外事件的概率都至多其标明的倍数乘 \(e^{-c_0K}\)。所有常数对 \(i,J,M\) 及满足上述小量条件的 \(0<p\le1/2\) 统一。

1. **读出与激活的鞅差。** 加权和 \(\alpha(k*\xi)_i\) 的单增量绝对值至多 \(4\alpha/K\)，条件方差总量至多 \(4\alpha^2p/K\)。因此 \(|\alpha(k*\xi)_i|>d/8\) 的概率至多 \(2e^{-c_0 K}\)。对界为 \(b\) 的鞅差，条件矩母函数在 \(0\le\lambda b<3\) 时至多 \(\exp(\lambda^2\operatorname{Var}(\xi\mid{\rm past})/[2(1-\lambda b/3)])\)。这来自用 \(|\xi|\le b\) 界二次以上的幂级数并消去一次项。对确定权重迭代即可得到这里的 Bernstein 尾界。
2. **未移相的热谱。** \(\alpha p(k*b)_i\) 是中心高斯向量的奇函数，关于标准高斯坐标的 Lipschitz 常数至多 \(2\sqrt5\,\alpha p\nu/\sqrt K\)。故其绝对值超过 \(d/8\) 的概率至多 \(2e^{-c_0 K}\)。可用独立标准高斯向量 \(U,V\) 做旋转证明。对 Lipschitz 常数为 \(L\) 的光滑 \(f\)，先用 Jensen 把中心化矩母函数界在 \(f(U)-f(V)\) 的矩母函数下，再把该差写成沿 \(U\cos t+V\sin t\) 的导数积分。对 \(0\le t\le\pi/2\) 再用 Jensen，路径和速度独立且均为标准高斯，得到矩母函数上界 \(\exp(\lambda^2\pi^2 L^2/8)\)。
3. **近段真实脉冲。** \(|\alpha p(k*\eta)_i|\le D_i:=\nu\alpha^2p(|k|*A_{\rm rec}*Z)_i\)。独立激活位的加权和 \(D_i\) 的均值至多 \(8\nu\Lambda\le d/16\)，权重最大值至多 \(2\nu\alpha\Lambda/K\)，权重平方和至多 \((2\nu\alpha\Lambda)^2/K\)。这由 (1) 和 \(\|A_{\rm rec}\|_1\le\mathcal H_K\) 得到。应用同一指数估计，\(D_i>d/8\) 的概率至多 \(e^{-c_0 K}\)。
4. **可预测项的热谱平方。** 令 \(Q_i=\alpha p\nu(|k|*\mu^2)_i\)，则 \(\mathbb E Q_i\le8\nu v_*\)。权重最大值和平方和分别至多 \(2\alpha p\nu/K\) 和 \((2\alpha p\nu)^2/K\)。设这些权重组成对角矩阵 \(D\)，\(\Sigma=\operatorname{Cov}(\mu)\)。二次型等律于 \(\sum_\ell \lambda_\ell G_\ell^2\)，\(\lambda_\ell\) 为 \(\Sigma^{1/2}D\Sigma^{1/2}\) 的非负特征值。其最大特征值至多 \(5\|D\|\)，平方和至多 \(25\|D\|_{\rm F}^2\)。中心化矩母函数的对数，按 \(-\log(1-2t\lambda_\ell)\) 展开，至多 \(t^2\sum_\ell\lambda_\ell^2/(1-2t\max_\ell\lambda_\ell)\)。选 \(t\) 为足够小的固定常数乘 \(K\)，得 \(Q_i>8\nu v_*+1/16\) 的概率至多 \(e^{-c_0K}\)。

这些界都在原真实递推上成立。对截至 \(J\) 的全部窗取并集，在概率至少 \(1-6(J+1)e^{-c_0K}\) 的事件上四项界同时成立。设有第一个 \(|x_i|>d\) 的窗。由于 \(k\) 严格因果，(3) 中与该窗有关的旧相移均处于 \(d\) 内，所以 (1) 和第四项给

\[
 |\alpha p(k*e)_i|
 \le d\left[8\left(2\epsilon'+\frac{\nu}{2}v_*+\frac{\nu}{3}d^2+\nu v_*\right)+\frac1{16}\right]
 <d/4.
\]

代回 (2) 得 \(|x_i|\le3d/8+d/4<d\)，消去首次越界。于是

\[
 \mathbb P\left(\max_{0\le i\le J}|x_i|>d\right)\le 6(J+1)e^{-c_0 K}.        \tag{4}
\]

这个证明中的首次越界只用于处理三次余项，实际协议照常运行。

## 5. 从长滞后到原风险阈值

沿用 PR #259 的 \(\Delta(u)=q(u)-r(u)^2,\ b=a e^{1/16},\ a=\nu^2/e\)，此处 \(r(u),q(u)\) 是共同相位参考律的一、二阶滞后相关。其风险阈值记为 \(u_{\rm safe}=|\Delta(0)|/(24b)>0\)。取

\[
 d=\min(1/4,\sqrt{u_{\rm safe}}/4),\qquad
 a_0=d/(128\alpha),\qquad K=\lfloor e^{a_0/p}\rfloor .
\]

对充分小的 \(p>0\)，\(\Lambda\le \alpha p(1+\log K)\le d/64\)，且 \(\gamma\le1/120,\ \gamma\mathcal H_K=c\Lambda\le1/60\)。设风险耦合原本所需的短滞后为 \(K_0=\max(1,\lceil\frac12\log(1/p)\rceil)\)。再缩小 \(p_0>0\)，可统一取得 \(K\ge K_0\)、短滞后四窗误差 \(\varepsilon(p,K_0)\le H/128\)、\(\alpha\sqrt{2p}\le d/8\)，以及 \(12e^{-c_0 K/2}\le d^2\)。所有条件都只约束一次预选的 \(p\)。对 \(J\le J_p\)，(4) 的右端至多 \(12e^{-c_0 K/2}\)。

评分第 \(i\) 窗时，旧相位使用锚点 \(s=i-3\) 和短滞后 \(K_0\)，即 \(\Theta_s=-\alpha\sum_{K_0<\ell\le M} L_{s-\ell}/\ell\)。长滞后相移是 \(x_s\)，两者之差的绝对值由最近 \(K\) 个旗标的谐和和支配。独立激活位给

\[
 \|\Theta_s-x_s\|_2\le \alpha p\mathcal H_K+\alpha\sqrt{2p}
 \le9d/64 .
\]

由 (4) 得 \(\|\sin x_s\|_2\le\sqrt{d^2+12e^{-c_0K/2}}\le\sqrt2d\)。因此在全部上述评分轮与截断中，

\[
 u_s=\mathbb E_P\sin^2\Theta_s
 \ \le\ (\sqrt2d+9d/64)^2
 \ <\ 4d^2\ \le\ u_{\rm safe}.                                              \tag{5}
\]

短滞后误差与 (5) 一起支付原报告表的两条风险预算，证明 §1 的 \(H/2\)。在这段时域内 \(n\) 个评分轮相对逐轮最优最新位报告的总期望改善至少为 \(nH/2\)。持久记录仍是实际的两位。每窗读出作用量至多 \(\pi/12\)，原附加脉冲用一只随后丢弃的辅助位，积分生成元范数至多 \(\arcsin\sqrt p\)。原脉冲局域覆盖范围仍由物理截断 \(M\) 决定。[原固定表风险不等式](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L141-L169)

## 6. 全轮目标的边界与证据

对任意固定 \(p>0,K,d\)，取一个有限 \(M>K\) 使 \(\alpha\sum_{\ell=K+1}^M1/\ell>d\)。给定完整热谱和过去，每窗 \(L_j=+1\) 的条件概率至少 \(p/4\)。在任一长度 \(M\) 的块内若这些载体全为 \(+1\)，块末的旧相移绝对值就大于 \(d\)。迭代不相交块的条件概率，得到

\[
 \mathbb P\left(\max_{0\le j\le nM}|x_j|>d\right)
 \ \ge\ 1-\big[1-(p/4)^M\big]^n .
\]

它随 \(n\) 趋于 1。这个块事件给出路径越界，对真实平方风险是否失去严格改善留待判断。也可以只使用 §4 在单个窗 \(i\) 的四个集中事件。在 (2) 中把 \(e_j\) 分成 \(|x_j|\le d\) 和 \(|x_j|>d\) 两项，第一项仍由 (3) 支付至多 \(d/4\)，于是

\[
 \mathbb P(|x_i|>d)\le 6e^{-c_0K}+
 \mathbb P\!\left(\left|\alpha p\big[k*(e\,\mathbf 1_{\{|x|>d\}})\big]_i\right|>3d/8\right). \tag{6}
\]

下一项是保留 \(k\) 的符号，直接估计 (6) 的越界后漂移项。若右端在所有有限 \(M,i\) 一致至多 \(d^2\)，§5 立即给原固定表的两条全轮风险保证。直接对真实边缘二次谐波估计也可应用原阈值。

解析推导之外，对 72 组有理核的前 72 个系数检查差值恒等式及三个范数界，并复算本文风险算术。有限有理递推取独立对称 \(S_j=\pm1/4\)、\(W_j=S_j+S_{j-1}/4\)、\(S_{-1}=0\)，读出响应取 \(x/[2(1+|x|)]\)，\(\alpha=1/3,p=1/15,c=8/25\)，对 \((K,M)=(1,3),(2,3),(1,1)\) 各枚举五窗。核对了 14043 个前缀的恒等式和条件创新方差，共得到 98304 条完成分支，每个枚举层的总概率均为 1。原热谱的集中和平方风险由解析证明给出。BRK 本轮未返回 BL-01 契约和证明前沿。独立形式验收、装置实验及完整文献比较待完成。原 §5.4、不同实际截断之间的概率律收敛和一般非交换消费者保有各自的证明义务。
