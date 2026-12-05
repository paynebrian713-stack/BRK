# BL-01｜共同相位下的全轮两位更新与单比特抵消

2026-12-06（Asia/Shanghai），主线基准 85ac862bb0d20d3ee1a27e8913fb66b1efb3a123。承接 PR #257 的固定正强度原定向协议。直接估计相邻四个实际结果的联合律，从任意久的历史中提取一个共同相位。由此对同一个正强度、任意有限截断和任意有限轮给出两位更新相对留旧两位的平方风险定理。相对只读最新一位的比较归约为一个有明确抵消点的标量。[上一轮有限时域定理及热谱预测方差](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md)

## 1. 实际仪器、信息集和量词

沿用原零荷 \(U(1)\) 热浴和涂抹函数，\(\beta=2\pi,\nu=1/2,N=24\)。每个窗先读出，再以同一个概率 \(p>0\) 激活方向由新结果控制的 Weyl 脉冲。位移仍为 \(d_\ell=\alpha(-1)^{\ell-1}/\ell\)，其中 \(\alpha>0\) 固定，有限截断 \(M\ge1\)。浴从共同热态开始，整个前缀沿用实际仪器作用后的历史。物理前件是可以控制覆盖后继 \(M\) 窗的原局域区域。[实际顺序律和原装置](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5-L24) · [零荷热态的 Weyl 特征函数](https://arxiv.org/html/1109.2064v3)

去掉交错符号，写 \(W_j=(-1)^j T_j,\ Y'_j=(-1)^jY_j,\ L_j=Z_jY'_j\)，其中 \(T_j=\lambda J(f_j)\) 是原单位方差热谱，\(Z_j\) 为激活位。在严格因果概率表示中，给定共同谱和过去，用独立均匀量产生 \(Y'_j\)，条件均值为 \(\psi(W_j+h_j)\)。然后用另一独立均匀量产生 Bernoulli\((p)\) 的 \(Z_j\)，其中

\[
 h_j=-\alpha\sum_{\ell=1}^M\frac{L_{j-\ell}}{\ell},\qquad L_j=0\quad (j<0).
\]

\(\psi=\psi_{24}\) 为原奇响应，\(|\psi|,|\psi'|\le\nu\)，且 \(\|\psi-\nu\sin\|_\infty\le2\delta_{24}\)，\(\delta_{24}=2^{-50}/3\)。对第 \(i\) 窗的预测，令 \(s=i-3\)，把四个相邻变换符号依次记为 \((A,B,C,Y)=(Y'_s,Y'_{s+1},Y'_{s+2},Y'_{s+3})\)。目标 \(Y\) 揭示前，两位记录由 \((A,B)\) 更新为 \((B,C)\)。\(R_P^*(I)\) 是实际律 \(P\) 上使用信息 \(I\) 的最优期望平方风险，报告取值于 \([-1,1]\)。乘回确定的窗符号保持平方风险及三种信息集合对应的比较。

**结论。** 对每个固定 \(\alpha>0\)，存在 \(p_0(\alpha)>0\)。对全部 \(0<p\le p_0\)、整数 \(M\ge1,J\ge3\)、\(3\le i\le J\)，实际四窗律满足

\[
 R_P^*(A,B)-R_P^*(B,C)\ \ge H ,
\]

其中 \(H\) 是原无脉冲理想模型中两位相对最新一位的增益。根据时钟和固定模型参数预标定每窗的四项报告，也可以实现这个界。相对最新一位的比较条件和使用原固定报告表的条件分别见 §§4–5。定理使用同一个 \(p\) 覆盖全部所列截断及有限轮数。[原比较风险和名义余量](https://github.com/paynebrian713-stack/BRK/blob/25f541adcfd9940dcca05de08038ac26ef1e23b8/research/bl01/bl01-rolling-prediction-condition-20261205.md#L7-L42) · [原 \(H\) 和有限角度余量](https://github.com/paynebrian713-stack/BRK/blob/625ee6bca101131592dded56c2eba847245f4718/research/bl01/u1-rolling-two-bit-20261202.md#L98-L104)

## 2. 四窗共同相位和统一总变差

对任意整数 \(K\ge1\)，令

\[
 \Theta=-\alpha\sum_{\ell=K+1}^M \frac{L_{s-\ell}}{\ell},\qquad
 u=\mathbb E_P\sin^2\Theta .
\]

旧相位 \(\Theta\) 只依赖严格早于 \(s-K\) 的驱动谱和旧随机量，空和为零。它的实际分布对称，因为反转全谱与读出符号，同时保留激活位，保持实际顺序律。令 \(\mathcal H_K=\sum_{\ell=1}^K\ell^{-1}\)。因为 \(\mathbb E|L_j|\le p\)，有 \(\mathbb E|h_s-\Theta|\le\alpha p\mathcal H_K\)。逐窗增量为

\[
 h_{j+1}-h_j=-\alpha L_j+
 \alpha\sum_{\ell=1}^{M-1}\Big(\frac1\ell-\frac1{\ell+1}\Big)L_{j-\ell}
 +\frac{\alpha}{M}L_{j-M},
\]

所以 \(\mathbb E|h_{j+1}-h_j|\le2\alpha p\) 对所有截断和全历史成立。四次读出改用 \(\Theta\) 并共用各自新均匀量，四窗联合律的总变差支付至多 \((\nu/2)\alpha p(4\mathcal H_K+12)\)。这个步骤使用滞后核的一阶绝对差总量和激活概率。谐和核的总质量可以随截断增长。

把整个四窗高斯块写为 \(W_{s:s+3}=\mu+V\)，其中 \(\mu=\mathbb E[W_{s:s+3}\mid W_{<s-K}]\)。由原几何协方差尾和统一的块最小特征值，每个分量 \(\operatorname{Var}\mu_j\le v_*\chi^{2K}\)，\(v_*=1/200,\chi=e^{-2}\)。这是上一轮延迟投影界在间隔至少 \(K+1\) 的应用。\(V\) 与旧谱独立，旧辅助随机量又独立于联合谱，所以 \(V\) 与 \(\Theta\) 独立。以独立同律的 \(\widetilde\mu\) 替代 \(\mu\)，得到 \(\widetilde W=V+\widetilde\mu\)。它有原四窗热谱协方差且独立于 \(\Theta\)。每一分量的替换在 \(L^1\) 至多 \(\sqrt{2v_*}\chi^K\)。在两次耦合里，四个读出均匀量都独立于旧相位及新高斯块。

记 \(Q^{24}\) 为给定独立的 \((\Theta,\widetilde W)\) 后，四个符号按均值 \(\psi(\widetilde W_j+\Theta)\) 条件独立生成的参考律。记 \(Q\) 为把 \(\psi\) 换成 \(\nu\sin\) 的参考律。同一 \(\Theta\) 应用于全部四个符号。对四窗全集及任意子集 \(S\)，

\[
 \|P_S-Q^{24}_S\|_{\rm TV}\le\varepsilon,\qquad
 \|P_S-Q_S\|_{\rm TV}\le\varepsilon+|S|\delta_{24},\qquad
 \varepsilon=\frac{\nu}{2}\big[\alpha p(4\mathcal H_K+12)+4\sqrt{2v_*}\chi^K\big]. \tag{1}
\]

令 \(K=\max(1,\lceil\frac12\log(1/p)\rceil)\)，则 \(\chi^K\le p\)，且 \(\varepsilon=O_\alpha(p[1+\log(1+\log(1/p))])\)。以下取 \(p_0\le1/2\) 足够小，使所有 \(0<p\le p_0\) 有 \(\varepsilon\le H/128\)。这一步对真实 \(\Theta\) 的分布和未折叠的相移矩均无大小假设。它只压缩指定的四窗评分边缘。此外

\[
 \left|u-\mathbb E_P\sin^2 h_s\right|\le\alpha p\mathcal H_K                               \tag{2}
\]

由 \(\sin^2\) 的 Lipschitz 常数 1 得到，允许从实际读出前的相移估计同一个标量。[原高斯块预测界](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L35-L62)

## 3. 相对留旧两位的全轮风险保证

去交错后的谱在滞后 \(1,2,3\) 的相关分别记为 \(\rho,-\kappa,\tau\)。由原热核，

\[
 0<\rho\le1/16,\qquad 0<\kappa\le\rho/4,\qquad 0<\tau\le\rho/16 .
\]

两个单位高斯相关为 \(x\) 时，在共同相位下的理想二符号乘积均值为 \(\frac{\nu^2}{2}[e^{-(1-x)}-e^{-(1+x)}\cos(2\Theta)]\)。令 \(a=\nu^2/e=1/(4e)\)，对相位平均后即为

\[
 f_x(u)=a[\sinh x+e^{-x}u],\qquad
 r(u)=f_\rho(u),\quad q(u)=f_{-\kappa}(u),\quad t(u)=f_\tau(u).                \tag{3}
\]

整体反号对称保证任意参考三符号的条件均值为两个输入的线性组合。正交投影到 \((B,C)\) 和 \((A,B)\) 给出

\[
 R_Q^*(A,B)-R_Q^*(B,C)
 =\frac{r^2(1-q)^2-(t-rq)^2}{1-r^2}
 =\frac{(r-t)(r+t-2rq)}{1-r^2}.                                                  \tag{4}
\]

这里所有 \(r,q,t\) 取自同一个 \(u\)。因为 \(|q|\le\nu^2=1/4\)、\(t\ge0\)，第二因子至少 \(r/2\)。从 (3) 得

\[
 r\ge a[\rho(1-u)+u],\qquad
 r-t\ge a(\rho-\tau)[1-u+(\rho/2)u].
\]

第二个界使用 \(\sinh\rho-\sinh\tau\ge\rho-\tau\) 和 \(\cosh\rho-\cosh\tau\ge(\rho-\tau)\rho/2\)。两方括号的乘积关于 \(u\in[0,1]\) 为凹二次式，其端点为 \(\rho,\rho/2\)。由 (4) 得

\[
 R_Q^*(A,B)-R_Q^*(B,C)\ge \frac{a^2\rho(\rho-\tau)}4
 \ge \frac{15}{64}a^2\rho^2 .                                                      \tag{5}
\]

写 \(r_0=r(0), q_0=q(0)\)。原 \(H=(q_0-r_0^2)^2/(1-r_0^2)\) 也可在去交错符号中计算。对 \(0\le x\le1/16\)，\(\sinh x\le(9/8)x\)，而 \(a<1/8\)。故

\[
 \frac{|q_0-r_0^2|}{a\rho}\le\frac9{32}+\frac{81}{8192}<\frac13,\qquad
 H\le \frac{16}{135}a^2\rho^2 < \frac18 a^2\rho^2 .
\]

因此 (5) 至少为 \(15H/8\)，统一于所有共同相位分布。每条评分三窗边缘的总变差由 (1) 支付。平方损失在 \([0,4]\) 中，两项风险比较的总扣减至多 \(8\varepsilon+24\delta_{24}\le 3H/32\)，因为原构造给出 \(24\delta_{24}<H/32\)。这证明 §1 的实际最优风险结论。

同一证明也适用于使用参考报告

\[
 F_u(B,C)=\frac{q(u)B+r(u)C}{1+r(u)BC}
\]

的预测者，其相对实际最优留旧两位的优势至少 \(15H/8-3H/32\)。在参考律下再支付 \(H/32\) 的报告均方标定误差，仍保证至少 \(H\)。\(u\) 是由 \(i,M,p,\alpha\) 和给定浴模型确定的期望，可以对给定有限前缀离线标定。设备按原时钟调用四项表，预测报告读取当前两位 \((B,C)\)。若使用这些随窗变化的报告，离线求积或表的外部供给属于额外的报告资源。固定规模的统一标定留待证明。

## 4. 相对最新一位的标量界及精确抵消

令 \(\Delta(u)=q(u)-r(u)^2\)，\(b=a e^{1/16}\)。由 (3) 有

\[
 a/2\le\Delta'(u)=a e^\kappa-2r(u)a e^{-\rho}\le b .
\]

并且 \(\Delta(0)<0\)，\(\Delta(1)\ge a-\nu^4>0\)，故存在唯一 \(u_*\in(0,1)\) 使 \(\Delta(u_*)=0\)，且 \(|\Delta(u)|\ge(a/2)|u-u_*|\)。实际律的对应分子为

\[
 D_P=\mathbb E_P[BY]-\mathbb E_P[BC]\mathbb E_P[CY].
\]

通过三条二窗边缘的总变差和两个乘积因子的幅度界，\(|D_P-\Delta(u)|\le E:=6(\varepsilon+2\delta_{24})\)。实际律整体反号对称，且 \(|\mathbb E_P[BC]|\le\nu\) 由新读出的条件均值界得到。因此

\[
 (|\Delta(u)|-E)_+^2
 \ \le\ R_P^*(C)-R_P^*(B,C)
 \ =\ \frac{D_P^2}{1-(\mathbb E_P[BC])^2}
 \ \le\ \frac{(|\Delta(u)|+E)^2}{1-\nu^2}.                                         \tag{6}
\]

所以远离抵消点的同一条件给出实际单比特比较的正风险余量。单看四窗共同相位表示时，抵消对原有限角度响应也确实可能。取参考相位分布

\[
 \pi_\lambda=(1-\lambda)\delta_0+(\lambda/2)(\delta_{\pi/2}+\delta_{-\pi/2}),\qquad
 \lambda\in[0,1].
\]

对固定相位，令 \(a_n\) 为平移响应 \(\psi(\cdot+\Theta)\) 在标准正交 Hermite 基中的系数。两个相关为 \(x\) 的高斯取值的响应乘积均值为 \(\sum_n a_n^2 x^n\)。生成函数的联合期望 \(e^{xst}\) 给出基函数的正交期望，随后在高斯 \(L^2\) 中取极限。相位为零时响应奇且非零，因此在 \(x=-\kappa\) 处得到严格负的 \(q_{24}\)。相位为 \(\pi/2\) 时响应偶，\(-\pi/2\) 给整体反号，故 \(q_{24}\) 至少是响应均值的平方。这个均值至少 \(\nu e^{-1/2}-2\delta_{24}>1/4\)，所以 \(q_{24}>\nu^4\ge r_{24}^2\)。由连续性，某个 \(0<\lambda<1\) 使 \(q_{24}-r_{24}^2=0\)，此参考律的两种记录对最新一位比较的最优平方风险完全相等。参考相位分布是明确的反例族。它检验从任意共同相位分布推出两项风险都严格改善的命题。实际协议能否进入该抵消区仍待检验。[Hermite 正交展开与生成函数](https://perso.math.univ-toulouse.fr/ledoux/files/2024/01/GB-hermite-v1.pdf)

## 5. 原固定报告表的严格充分条件

仍用原无脉冲名义报告 \(F_0\) 的固定标定表 \(\widehat F\)，取值于 \([-1,1]\)，在无脉冲名义律下的均方标定误差至多 \(H/32\)。用 (3) 对 \(F_u\) 求导，\(|q'|,|r'|\le b\)、\(|F_u|\le1\)、\(1+r(u)BC\ge3/4\)，故 \(\|F_u-F_0\|_\infty\le4b u\)。两个表输入在 \(Q\) 和零相位名义律下的概率比至多 \(5/3\)。若本轮满足

\[
 b u\le \frac{|\Delta(0)|}{24},                                                   \tag{7}
\]

则 \(Q\) 上的额外报告风险

\[
 \mathbb E_Q[(\widehat F-F_u)^2]\le
 2\Big(\frac1{36}+\frac5{96}\Big)H=\frac{23}{144}H.
\]

这里 \(4bu\le|\Delta(0)|/6\) 且 \(|\Delta(0)|^2\le H\)。同时 \(|\Delta(u)|\ge(23/24)|\Delta(0)|\)，相对只读最新一位的参考增益至少 \((23/24)^2(15/16)H\)。相对旧两位的参考增益仍至少为 \(15H/8\)。分别扣掉 \(23H/144\) 的报告风险和 (1) 给出的至多 \(3H/32\) 的风险转移损失，两项实际风险改善均至少 \(H/2\)。从而轮次和截断统一的 (7) 足以证明原固定表的全轮双比较。其容许相位量的尺度由 \(|\Delta(0)|=\sqrt{(1-r_0^2)H}\) 给出。

## 6. 资源、证据与接续

协议在每轮保留实际最新两位，旧位丢弃，新位由原局域测量写入。每次局域读出的积分算子范数至多 \(\pi/12\)。每窗的附加脉冲耗一只随后丢弃的辅助位，积分生成元范数至多 \(\arcsin\sqrt p\)。在 \(0,\ldots,J\) 内执行原 \(J+1\) 次读出及脉冲控制，预热后最多 \(J-1\) 次两槽复用。共同相位和谱只参与证明。固定报告表仍只用原标定资源。相位参考律给定四窗评分边缘，真实浴由原协议连续演化。比较留旧两位是每轮同目标的两个信息集比较。若 (7) 在 \(n\) 个评分轮均成立，则相对逐轮只读最新位的最优报告，总期望改善至少 \(nH/2\)。[原装置的资源与范围](https://github.com/paynebrian713-stack/BRK/blob/2c3a6fb34a63e55b7e7d2bda8292bf5b39a839d2/research/bl01/u1-directional-scheduled-positive-strength-20261205.md#L63-L73)

本轮用解析证明控制实际四窗联合律，在精确有限响应的参考族中证明风险完全抵消的存在性。另以有理数核对 72 个三符号投影恒等式及本文风险算术，并复算理想响应的 3636 个确定性网格点。四窗耦合诊断使用独立对称 \(S_j=\pm1/4\)、\(W_j=S_j+S_{j-1}/4\)、\(S_{-1}=0\) 和 \(\psi(x)=x/[2(1+|x|)]\)，取 \(\alpha=1/3,p=1/7,M=3,K=1,s=2\)，精确枚举 131072 条完成分支，核对非零旧相位下四输出总变差界。实际 \(U(1)\) 热谱和原有限响应的结论来自上述解析证明。BRK 本轮没有返回 BL-01 契约与证明前沿。独立形式验收、装置实验与完整文献比较待完成。

下一项是直接估计实际旧相位的 \(\mathbb E\sin^2\Theta\) 或等价的二次谐波余量，目标是 (7) 在同一个 \(p>0\) 对任意评分位置与有限截断都成立。针对只要求可用两位信息的比较，(6) 允许只证明 \(u\) 一致远离抵消点。原 §5.4、双方实际截断间的概率律收敛和一般非交换消费者仍各有独立义务。
