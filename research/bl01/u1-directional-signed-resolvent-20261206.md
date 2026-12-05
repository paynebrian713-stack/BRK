# BL-01｜恒强度定向协议的有符号解算子与风险余项

2026-12-06（Asia/Shanghai）。主线基准 018413538aae9eb17ef8580f644fefda01ca859a。承接 PR #255，每个窗均取同一个激活概率 \(p>0\)，仍使用原零荷 \(U(1)\) 浴及交错调和定向位移。证明负反馈解算子在全部有限截断上的统一界，并在实际概率律中支付创新噪声、未移相热谱和非线性随机波动。固定强度的平方风险由此归约到一个可检验的可预测余项界。[原定向概率律与绝对图求和障碍](https://github.com/paynebrian713-stack/BRK/blob/2c3a6fb34a63e55b7e7d2bda8292bf5b39a839d2/research/bl01/u1-directional-scheduled-positive-strength-20261205.md)

## 1. 原实际律中的负反馈

沿用 \(\beta=2\pi,\nu=1/2,N=24\)，\(T_i=\lambda X_i\) 是原中心单位方差共同热谱，\(\psi=\psi_{24}\) 为原奇读出响应，\(|\psi|,|\psi'|\le\nu\)。把原定向的可见符号及热谱分别改写为 \(Y'_i=(-1)^iY_i,\ X'_i=(-1)^iT_i\)，令 \(B'_i=Z_iY'_i\)，其中 \(Z_i\) 是实际读出后以概率 \(p\) 激活的分支。位移 \(d_\ell=\alpha(-1)^{\ell-1}/\ell\) 在这组符号下给出严格因果负反馈：

\[
 h_i=-\alpha\sum_{\ell=1}^{\min(i,M)} B'_{i-\ell}/\ell,\qquad
 \mathbb E[B'_i\mid X',Y'_{<i},Z_{<i}]=p\,\psi(X'_i+h_i).
\tag{1}
\]

所有记录的反号只用于概率表示。物理脉冲、浴、报告与擦写时序及两位持久记忆沿用原协议。报告先用当前两位发出，随后擦写。固定 \(M\) 的附加脉冲作用在覆盖其后 \(M\) 窗的局域区域。未读激活分支只在证明中求和。[原共同谱顺序公式](https://github.com/paynebrian713-stack/BRK/blob/2c3a6fb34a63e55b7e7d2bda8292bf5b39a839d2/research/bl01/u1-directional-scheduled-positive-strength-20261205.md#L5-L16) · [零荷热谱和 Weyl 约定](https://arxiv.org/html/1109.2064v3)

## 2. 谐和核解算子的统一估计

令 \(c=\mathbb E\psi'(T_0)>0\)，\(\gamma=\alpha p c\)，取 \(0<\gamma\le1/24\)。该 \(c\) 的严格符号已对原有限角度核查。对有限 \(M\) 以及其形式极限，定义

\[
 A_M(z)=\sum_{\ell=1}^M z^\ell/\ell,\qquad
 A_\infty(z)=-\log(1-z),\qquad
 K_M(z)=\frac{A_M(z)}{1+\gamma A_M(z)}=\sum_{n\ge1} k_M(n)z^n .
\]

把 \(k_M\) 视为因果卷积核。对所有 \(L\ge M\ge1\)，并允许 \(L=\infty\)，有

\[
 \|k_M\|_{\ell^2}\le3,\qquad
 \|k_L-k_M\|_{\ell^2}\le4/\sqrt M,\qquad
 \|k_M\|_{\ell^1}\le1/\gamma+60 .
\tag{2}
\]

固定 \(\gamma>0\) 时还有 \(\|k_M-k_\infty\|_{\ell^1}\to0\)，其尾部上界为

\[
 \|k_M-k_\infty\|_{\ell^1}
 \le C\left[(1+\gamma\log M)^{-2}+M^{-1/4}\right]
     +\frac{1}{(1-e^{-1})\gamma(1+\gamma\log(M+1))}.
\tag{3}
\]

这里 \(C\) 是绝对常数。有限截断的高阶系数可有负号，(2)、(3) 对其绝对尾量仍成立。对固定 \(\gamma>0\)，还可确定
\(\|k_M-k_\infty\|_{\ell^1}\sim1/(\gamma^2\log M)\)。

### 圆盘和有限截断

在单位圆上，若 \(|\theta|\le\pi/(2M)\)，各 \(\cos(\ell\theta)\) 非负。其余角度用无限级数的实部 \(-\log(2|\sin(\theta/2)|)\ge-\log 2\)，以及 Abel 求和给出的尾界 \(1/[(M+1)|\sin(\theta/2)|]\le2\)，得到 \(\Re A_M\ge-3\)。该界延伸至单位盘。令 \(R=1+1/M\)。对 \(1\le r\le R\)，\(|A_M(re^{i\theta})-A_M(e^{i\theta})|\le e\)，因为 \((R^\ell-1)/\ell\le e/M\)。所以扩大的圆盘内 \(|1+\gamma A_M|\ge1-6\gamma\ge1/2\)。无限核在单位盘则直接有 \(\Re A_\infty\ge-\log2\)。

用归一化圆周 \(L^2\) 范数和 Parseval，\(\|k_M\|_2\le2(\sum_{\ell\ge1}\ell^{-2})^{1/2}\le3\)。再用恒等式

\[
 K_L-K_M=\frac{A_L-A_M}{(1+\gamma A_L)(1+\gamma A_M)}
\]

支付两截断的 \(\ell^2\) 差。\(L=\infty\) 时先在小圆盘取界，再令半径上升到 1。

有限阶绝对尾量由扩大的圆周支付。用同一有理分式差值恒等式和 \((R^\ell-1)/\ell\le e/M\)，得

\[
 \left(\sum_{n\ge1}(R^n-1)^2 |k_M(n)|^2\right)^{1/2}\le4e/\sqrt M.
\]

而 \(\log R\ge1/(2M)\)，故 \(n>M\) 时 \(R^n-1\ge(1-e^{-1/2})R^n\)，且 \(\sum_{n>M}(R^n-1)^{-2}\le18M\)。Cauchy–Schwarz 给 \(\sum_{n>M}|k_M(n)|\le60\)。

### 无限核的符号及 \(\ell^1\) 收敛

记 \(1+\gamma A_\infty=\sum a_n z^n\)，\(a_0=1,\ a_n=\gamma/n\)。相邻比 \(a_n/a_{n-1}\) 递增。设 \(1-(1+\gamma A_\infty)^{-1}=\sum_{n\ge1}b_n z^n\)。递推 \(b_n=a_n-\sum_{j=1}^{n-1}b_j a_{n-j}\) 给 \(b_n\ge0\)。在归纳时，\(a_{n-j}\le(a_n/a_{n-1})a_{n-1-j}\)，代入后该和至多 \(a_n\)。因此 \(k_\infty(n)=b_n/\gamma\ge0\)，由正项的径向极限得 \(\sum k_\infty(n)=1/\gamma\)。有限核的前 \(M\) 个系数相同，与上面的高阶尾界合并即给 (2) 的 \(\ell^1\) 界。[倒数幂级数的 Kaluza 符号条件](https://arxiv.org/abs/1010.5337)

对 \(|\theta|\le M^{-1/2}\)，取 \(J=\min(M,\lfloor1/|\theta|\rfloor)\)，在 \(\theta=0\) 取 \(J=M\)。前 \(J\) 项余弦至少为 \(1/2\)，后缀由 Abel 界至多 \(\pi\)，所以 \(\Re A_M(e^{i\theta})\ge\tfrac14\log M-\pi\)。扩圈后的变化至多 \(e\)，于是两个分母下界都是 \((1+\gamma\log M)/4\)。弧外，\((R^\ell-1)/\ell\) 随 \(\ell\) 单调递增且至多 \(e/M\)，Abel 界给 \(|A_M(Re^{i\theta})-A_M(e^{i\theta})|\le e\pi/(M|\theta|)\)。弧外的 \(L^2\) 范数为 \(O(M^{-3/4})\)。两区合并可把加权系数范数的上界细化为
\(O(M^{-1/2}(1+\gamma\log M)^{-2}+M^{-3/4})\)；
同一个 Cauchy–Schwarz 步骤给 (3) 第一项。

最后取 \(z=1-1/(M+1)\)，使用 \(K_\infty(1)-K_\infty(z)=1/[\gamma(1+\gamma A_\infty(z))]\) 和 \(1-z^n\ge1-e^{-1}\) 对 \(n>M\)。由系数非负可界无限核的高阶尾量，得 (3) 的第二项。

求精确阶时，上界取 \(z=1-(\log M)/(M+1)\)，此时 \(1-z^{M+1}\to1\)，且 \(A_\infty(z)\sim\log M\)。下界取 \(z=1-1/[M(\log M)^2]\)。此时 \(K_\infty(1)-K_\infty(z)\sim1/(\gamma^2\log M)\)，其中前 \(M\) 项按 \(1-z^n\le n(1-z)\) 合计至多 \(1/[\gamma(\log M)^2]\)。所以 \(\sum_{n>M}k_\infty(n)\sim1/(\gamma^2\log M)\)。有限核在相同位置的绝对尾量由上段给 \(O_\gamma((\log M)^{-2})\)，而两个核前 \(M\) 项相同，得到所述精确阶。

## 3. 真实相移的噪声项和可预测余项

在完整共同谱条件下定义读出与激活的创新

\[
 \xi_i=B'_i-p\psi(X'_i+h_i),\qquad b_i=\psi(X'_i),\qquad
 \rho_i=\psi(X'_i+h_i)-\psi(X'_i)-c h_i .
\]

\(\xi_i\) 的条件均值为零，条件方差至多 \(p\)。由 (1) 精确消去线性反馈，得到有限前缀上的恒等式

\[
 h=-\alpha k_M*(\xi+p b+p\rho).
\tag{4}
\]

记 \(R_j=|\operatorname{Cov}(T_0,T_j)|\)，有 \(R_j\le R_1 e^{-2(j-1)}\)。由 Gaussian 回归和 \(\psi\) 奇且 \(\nu\)-Lipschitz，\(|\mathbb E[b_i b_j]|\le\nu^2 R_{|i-j|}\) 对 \(i\ne j\)。设 \(C_b=\nu^2(1+2\sum_{j\ge1}R_j)<\infty\)。条件于完整热谱，\(\xi\) 的不同时刻正交，且与全部 \(b_j\) 正交。于是实际相移中创新及未移相热谱产生的部分满足

\[
 \sup_{i,M}\|-\alpha(k_M*(\xi+p b))_i\|_2
      \le 3\alpha\sqrt{p+C_b p^2}.
\tag{5}
\]

这里每个实际截断用它自己的真实创新。对固定的同一个输入 \(\xi+p b\) 更换线性核时，(2) 还给 \(4\alpha\sqrt{p+C_b p^2}/\sqrt M\) 的相移差；实际比较两个截断还要比较它们各自的创新和余项。

再按因果信息 \(\mathcal F_{i-1}=\sigma(X'_{<i},Y'_{<i},Z_{<i})\) 分解

\[
 e_i=\mathbb E[\rho_i\mid\mathcal F_{i-1}],\qquad m_i=\rho_i-e_i .
\]

\(h_i\) 是可预测的，\(\Var(m_i\mid\mathcal F_{i-1})\le\nu^2 h_i^2\)，因为 \(\psi(X'_i+h_i)-\psi(X'_i)\) 的绝对值至多 \(\nu|h_i|\)。于是 \(m_i\) 的不同时刻正交。在任意有限末窗 \(J\)，写 \(U_J=\max_{i\le J}\|h_i\|_2\)、\(E_J=\max_{i\le J}\|e_i\|_2\)，从 (2)、(4)、(5) 得

\[
 U_J\le
 3\alpha\sqrt{p+C_b p^2}
 +3\alpha p\nu\, U_J
 +\frac{1+60\gamma}{c}\,E_J .
\tag{6}
\]

这把实际非线性读出的随机部分作了正交支付，留下对过去条件化后的漂移 \(e_i\)。

## 4. 原平方风险需要的条件及其边界

与原理想无脉冲读出比较，在同一热谱上逐项耦合二值输出。对任意指定有限评分集 \(I\)，实际边缘误差至多

\[
 \|P_I^{(M)}(p)-\bar P_I\|_{\rm TV}
 \le |I|\big(\delta_{24}+\tfrac{\nu}{2}U_J\big).
\tag{7}
\]

这是同一实际律上的记录和目标边缘。若能在选定的固定 \(p>0\) 下统一证明 \(E_J\le\eta c\,U_J\)，其中 \(0\le\eta<1\) 且 \(3\alpha p\nu+(1+60\gamma)\eta<1\)，则 (6) 给

\[
 U_J\le
 \frac{3\alpha\sqrt{p+C_b p^2}}{1-3\alpha p\nu-(1+60\gamma)\eta}
\]

对所有末窗和截断统一。如果这个右端至多 \(H/16\)，取 \(s\le H/32\)，并用 \(24\delta_{24}<g_*/32<H/32\)，(7) 支付两组三窗边缘后，每轮相对留旧两位、相对只读最新一位的平方风险改善均至少为 \(H/2\)。\(H\) 是原名义第二项增益。此处真正需付的对象是 \(e_i\)；一旦同一个 \(\eta<1\) 能覆盖一段足够小的正 \(p\)，就能在该段选到实际的固定正强度。[原平方风险的两条比较](https://github.com/paynebrian713-stack/BRK/blob/25f541adcfd9940dcca05de08038ac26ef1e23b8/research/bl01/bl01-rolling-prediction-condition-20261205.md#L12-L40)

这个可预测余项有更具体的形式。给定因果过去，\(X'_i=\mu_i+\sigma_i G_i\)，其中 \(G_i\) 为独立标准 Gaussian，\(\sigma_i^2=1-\Var(\mu_i)\)。因读出与脉冲分支只使用过去谱和新随机量，给定过去谱以后，过去的输出对 \(G_i\) 不再加条件。令 \(F_\sigma(x)=\mathbb E[\psi(x+\sigma G)]\)，则

\[
 e_i=F_{\sigma_i}(\mu_i+h_i)-F_{\sigma_i}(\mu_i)-c h_i .
\]

理想响应下 \(F_{\sigma,\infty}(x)=\nu e^{-\sigma^2/2}\sin x\)。原有限角度的导数误差 \(\epsilon'=2^{-28}\) 经过 Gaussian 平均仍至多 \(\epsilon'\)。用 \(|1-\cos x|\le x^2/2\) 和 \(0\le1-\sigma_i^2\le1\)，得到

\[
 |e_i|\le |h_i|\left[2\epsilon'
       +\tfrac{\nu}{2}\Var(\mu_i)+\nu\mu_i^2+\tfrac{\nu}{3}|h_i|^2\right].
\tag{8}
\]

原涂抹函数还给一个粗而显式的预测方差界 \(\Var(\mu_i)\le1/5\)。令 \(k_\beta\) 为原分离核的绝对值，\(V_1,V_2\) 独立、密度均正比于原非负 bump \(f\)。由热谱 \(v\ge\|f\|_2^2/\beta\) 和支撑长度 1，得 \(R_1\le\beta\,\mathbb E k_\beta(2+V_1-V_2)\)。因 \(f\) 偶且在正半轴递减，\(|V_1|\) 由 \([0,1/2]\) 上的均匀变量随机支配，所以 \(\mathbb E(V_1-V_2)^2\le1/6\)。对 \(|u|\le1\)，\([k_\beta(2+u)+k_\beta(2-u)]/2\) 的偶幂级数系数非负。这可由 \(\operatorname{csch}^2(s/2)=4\sum_{n\ge1}ne^{-ns}\) 得到，故该平均至多在 0 的值加上从 0 到 1 的增量乘 \(u^2\)。使用 \(\beta k_\beta(1)<1,\ \beta k_\beta(2)<9/49,\ \beta k_\beta(3)<1/9\)，即有 \(R_1<(5/6)(9/49)+(1/6)(5/9)<1/4\)。跨滞后每步再乘 \(e^{-2}<1/4\)，因此任一过去谱协方差矩阵的非对角绝对行和小于 \(2/3\)。Gaussian 回归给
\(\Var(\mu_i)\le 3\sum_{j\ge1}R_j^2\le1/5\)。

于是 (8) 的确定线性项至多 \((2\epsilon'+\nu/10)|h_i|\)，其余两项涉及 \(\|\mu_i^2 h_i\|_2\) 和 \(\|h_i\|_6^3\)。简单的逐历史严格收缩则存在反例。在任何 \(0<p<1\) 下，最近 \(M\) 项的 \(B'_j\) 全为 \(+1\) 是正概率历史。此时 \(|h_i|=\alpha\sum_{\ell=1}^M1/\ell\)。因 \(F_{\sigma_i}\) 有界，\(|e_i|/(c|h_i|)\ge1-2\nu/(c|h_i|)\)。这个下界可任意接近 1，所以余项的严格收缩须由实际分布的平均控制支付。[原分离热核](https://github.com/paynebrian713-stack/BRK/blob/2716e35578275e54f11cb1f017955781fa450bf5/research/bl01/u1-two-window-finite-memory-20261202.md#L83-L126) · [原核几何衰减](https://github.com/paynebrian713-stack/BRK/blob/2816617c2753670a022aca7e28afc47be47165f6/research/bl01/u1-fixed-capacity-update-20261202.md#L57-L66)

## 5. 证据和接续

解析证明覆盖有限谐和截断的解算子、真实相移恒等式、两种正交支付，以及回到原平方风险的可预测余项条件。用有理诊断核对 24 组解算子系数和截断界、10 组完整相移分解及原风险余量算术。BRK 本轮未返回 BL-01 契约和前沿，独立形式验收、装置实验及完整文献比较待完成。

接下来可以固定原恒强度律的相移矩目标，直接检验 (8) 中的混合项和三次相移项，或用保留符号的滤波估计 \(k_M*e\)。式 (6) 的严格余量仍需在真实分布上证明。不同实际截断之间的完整概率律还需相应的余项与创新比较。原 §5.4 与非交换量子评分各自保有独立义务。
