# BL-01｜每窗固定正强度下的真实相移矩与平方风险

2026-12-06（Asia/Shanghai）。主线基准 `018413538aae9eb17ef8580f644fefda01ca859a`。承接原定向协议的谐和解算子。每窗使用同一正激活概率，控制任意有限截断的真实相移，并对可覆盖的有限轮数给出平方风险定理。所用高阶矩来自已经执行的仪器律。预测者只持有滚动的两位结果。[实际顺序律与解算子](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md)

## 1. 命题与量词

沿用零荷 \(U(1)\) 浴、原涂抹函数、\(\beta=2\pi\)、\(\nu=1/2\) 和有限读出多项式 \(N=24\)。固定 \(\alpha>0\)，原定向 Weyl 脉冲在第 \(\ell\) 个后继窗的位移为 \(d_\ell=\alpha(-1)^{\ell-1}/\ell\)，只作用到第 \(M\) 个后继窗。对于每个有限 \(M\ge1\)，假定可以在原时序中控制覆盖这 \(M\) 窗的局域区域。每窗在读出后用同一个概率 \(p\) 激活脉冲，方向由刚取得的结果确定。整个前缀从一个共同热态开始，保留实际仪器作用产生的浴历史。[原装置与概率表示](https://github.com/paynebrian713-stack/BRK/blob/2c3a6fb34a63e55b7e7d2bda8292bf5b39a839d2/research/bl01/u1-directional-scheduled-positive-strength-20261205.md#L5-L36) · [零荷热态的 Weyl 特征函数](https://arxiv.org/html/1109.2064v3)

把测量和热变量同时去交错，写作 \(Y'_i=(-1)^iY_i\)、\(W_i=(-1)^iT_i\) 和 \(B_i=Z_iY'_i\)。这里 \(T_i=\lambda J(f_i)\) 是原单位方差热谱，\(Z_i\) 是脉冲的激活位。令 \(\psi=\psi_{24}\)、\(c=\mathbb E[\psi'(W_i)]>1/4\)、\(\gamma=\alpha p c\)。给定共同谱和已经发生的前缀，\(Y'_i\) 的条件均值为 \(\psi(W_i+h_i)\)，\(Z_i\) 由独立的 Bernoulli\((p)\) 随机量产生，且

\[
 h_i=-\alpha\sum_{\ell=1}^{\min(i,M)}\frac{B_{i-\ell}}{\ell},
 \qquad U_q=\max_{0\le i\le J}\|h_i\|_{L^q(P^{(M)}(p))}.
\]

原读出响应奇，且 \(|\psi|,|\psi'|\le\nu\)。有限角度的导数与 \(\nu\sin\) 的导数相差至多 \(\epsilon'=2^{-28}\)，故 \(c\ge\nu e^{-1/2}-\epsilon'>1/4\)。设 \(\mathcal H_j=\sum_{\ell=1}^j1/\ell\)、\(\mathcal H_0=0\)，\(L(p)=1+\log(1+\log(1/p))\)，以及 \(A=\alpha p\mathcal H_{\min(J,M)}\)。[原有限角度导数界](https://github.com/paynebrian713-stack/BRK/blob/dc9c1221f4d8257fa15250466e057eb195f17d72/research/bl01/u1-directional-weyl-second-response-20261205.md#L123-L142)

**命题。** 对每个固定 \(\alpha>0\)，存在有限 \(C_\alpha\)，使得对所有 \(0<p\le1/2\) 且 \(\gamma\le1/60\)、所有整数 \(M\ge1,J\ge0\)，原实际律满足

\[
 U_6\le C_\alpha p^{1/6}L(p)+16A^3,
 \qquad
 U_2\le C_\alpha\sqrt p\,L(p)^3+65536 A^9 .                       \tag{1}
\]

用 \(H\) 表示原名义两位报告相对只读最新一位的平方风险增益。若 \(C_\alpha\sqrt p\,L(p)^3\le H/32\) 且

\[
 \alpha p\mathcal H_J\le \left(\frac{H}{32\cdot65536}\right)^{1/9},       \tag{2}
\]

则同一个 \(p\) 对所有有限 \(M\) 和所有评分目标在第 \(J\) 窗以内的完整两位交接都适用。原固定查表报告的期望平方风险，相对同一实际律上重新最优化的留旧两位报告、只读最新一位报告，分别至少改善 \(H/2\)。因为 \(\sqrt p L(p)^3\to0\)，每个给定的有限 \(J\) 都允许选择满足这些条件的正 \(p\)。条件 (2) 可用 \(\mathcal H_{\min(J,M)}\) 检查单个截断。

## 2. 原热谱的预测方差

记 \(R_j=|\operatorname{Cov}(W_i,W_{i+j})|\)。原分离核给 \(R_j\le R_1\chi^{j-1}\)，其中 \(\chi=e^{-2}<1/4\)。原 bump \(f\) 的支撑为 \([-1/2,1/2]\)。单位化 Fourier 变换给出

\[
 \int_{\mathbb R}|k||\widehat f(k)|^2\,dk
 =\frac1{2\pi}\iint_{\mathbb R^2}\frac{(f(x)-f(y))^2}{(x-y)^2}\,dx\,dy .
\]

这由差分的 Plancherel 恒等式与 \(\int_{\mathbb R}(1-\cos(ks))s^{-2}\,ds=\pi|k|\) 得到。保留一个点在支撑内、另一个在外的两种顺序，右端至少为

\[
 \frac1\pi\int_{-1/2}^{1/2} f(x)^2\left(\frac1{1/2-x}+\frac1{x+1/2}\right)dx
 \ge\frac4\pi\|f\|_2^2.
\]

由于 \(f\) 为实，原热方差 \(v=\int_0^\infty k\coth(\beta k/2)|\widehat f(k)|^2dk\) 至少为 \((2/\pi)\|f\|_2^2=(4/\beta)\|f\|_2^2\)。令 \(V_1,V_2\) 独立，密度正比于 \(f\)。由分离核 \(k_\beta(s)=(\pi/(2\beta^2))\operatorname{csch}^2(\pi s/\beta)\) 及 \((\int f)^2\le\|f\|_2^2\)，得 \(R_1\le(\beta/4)\mathbb E k_\beta(2+V_1-V_2)\)。偶且单调的 bump 给 \(\mathbb E(V_1-V_2)^2\le1/6\)。在 \(|u|\le1\)，\([k_\beta(2+u)+k_\beta(2-u)]/2\) 的偶幂系数非负，其值至多在 0 处的值加 \(u^2\) 乘从 0 到 1 的增量。用 \(\beta k_\beta(1)<1,\ \beta k_\beta(2)<9/49,\ \beta k_\beta(3)<1/9\)，得到

\[
 R_1<\frac14\left(\frac56\frac9{49}+\frac16\frac59\right)<\frac1{16}.
\]

任意有限热谱块协方差的非对角绝对行和小于 \(2(1/16)/(1-1/4)=1/6\)，故谱在 \([5/6,7/6]\)。令 \(\mu_i=\mathbb E[W_i\mid W_{<i}]\)，对任意整数 \(K\ge1\) 令 \(\bar\mu_{i,K}=\mathbb E[W_i\mid W_{<i-K}]\)，空历史取零。高斯投影公式给

\[
 \operatorname{Var}(\mu_i)\le \frac65\sum_{j\ge1}R_j^2\le v_*:=\frac1{200},
 \qquad \operatorname{Var}(\bar\mu_{i,K})\le v_*\chi^{2K}.            \tag{3}
\]

第二项只用跨度至少 \(K+1\) 的协方差。差 \(\delta\mu_{i,K}=\mu_i-\bar\mu_{i,K}\) 与旧热谱独立，方差至多 \(v_*\)。旧输出及激活位由旧热谱和独立随机量生成，因此它也与截至 \(i-K-1\) 的旧脉冲独立。[原 Fourier 归一化与热核](https://github.com/paynebrian713-stack/BRK/blob/2716e35578275e54f11cb1f017955781fa450bf5/research/bl01/u1-two-window-finite-memory-20261202.md#L83-L126) · [原核几何衰减](https://github.com/paynebrian713-stack/BRK/blob/2816617c2753670a022aca7e28afc47be47165f6/research/bl01/u1-fixed-capacity-update-20261202.md#L57-L66)

## 3. 近期脉冲与可预测余项

令 \(\mathcal F_{i-1}=\sigma(W_{<i},Y'_{<i},Z_{<i})\)，并记

\[
 \rho_i=\psi(W_i+h_i)-\psi(W_i)-ch_i,\quad
 e_i=\mathbb E[\rho_i\mid\mathcal F_{i-1}],\quad m_i=\rho_i-e_i .
\]

给定因果过去，\(W_i\) 为均值 \(\mu_i\)、方差 \(1-\operatorname{Var}(\mu_i)\) 的高斯量。记 \(F_\sigma(x)=\mathbb E\psi(x+\sigma G)\)，其中 \(G\) 为标准高斯。原理想响应的高斯平均为 \(\nu e^{-\sigma^2/2}\sin x\)。对 \(F_\sigma(\mu_i+h_i)-F_\sigma(\mu_i)-ch_i\) 积分导数，应用 \(|1-\cos x|\le x^2/2\) 和导数误差界，得

\[
 |e_i|\le |h_i|\left(2\epsilon'+\frac\nu2 v_*+\nu\mu_i^2+\frac\nu3|h_i|^2\right). \tag{4}
\]

将 \(h_i=h_i^{\rm rec}+h_i^{\rm old}\) 分成滞后至多 \(K\) 和严格大于 \(K\) 的相移。由于 \(|B_j|=Z_j\)，且 \(Z_j\) 独立于共同谱，对 \(q=2,6\) 有

\[
 \|h_i^{\rm rec}\|_q\le\alpha\mathcal H_K p^{1/q},\qquad
 \|\mu_i^2 h_i^{\rm rec}\|_q\le 2qv_*\alpha\mathcal H_K p^{1/q}.
\]

这里逐滞后使用 Minkowski 及 \(\|\mu_i^2\|_q\le2qv_*\)。旧项中的 \((\delta\mu_{i,K})^2\) 可由独立性提出 \(L^q\) 范数，其余项 \(2\bar\mu_{i,K}\delta\mu_{i,K}+\bar\mu_{i,K}^2\) 的 \(L^{3q/2}\) 范数至多 \(C_q\chi^K\)，由 (3) 和高斯矩给出。对其与旧相移的乘积使用 Hölder，得到

\[
 \|\mu_i^2 h_i\|_q\le 2qv_*U_q+C_{\alpha,q}\mathcal H_K p^{1/q}
       +C_q\chi^K\big(U_{3q}+\alpha\mathcal H_K p^{1/(3q)}\big).    \tag{5}
\]

取 \(K=\max(1,\lceil \tfrac12\log(1/p)\rceil)\)，则 \(\chi^K\le p\)、\(\mathcal H_K\le C L(p)\)。用 Young 不等式把式 (5) 中的 \(\nu C_q p U_{3q}\) 支付为 \((\nu/3)U_{3q}^3+C'_q p^{3/2}\)。结合 (4)，令 \(E_q=\max_{i\le J}\|e_i\|_q\)，得

\[
 E_q\le \frac1{24}U_q+\frac{2\nu}{3}U_{3q}^3+C_{\alpha,q}p^{1/q}L(p),
 \qquad q=2,6.                                                    \tag{6}
\]

线性系数使用 \(2\epsilon'+\nu v_*/2+2q\nu v_*\le2\epsilon'+1/32<1/24\)。这个步骤保留了热谱与反馈历史的真实依赖。它只对旧相移和新获得的高斯投影差使用独立性。

## 4. 有符号滤波及相移矩

令 \(\xi_i=B_i-p\psi(W_i+h_i)\)、\(b_i=\psi(W_i)\)。令 \(k_M\) 为 \(A_M/(1+\gamma A_M)\) 的因果系数，其中 \(A_M(z)=\sum_{\ell=1}^Mz^\ell/\ell\)。原严格因果方程在有限前缀给出精确恒等式

\[
 h=-\alpha k_M*(\xi+p b+p m+p e),
 \qquad \|k_M\|_{\ell^2}\le3,\quad
 \alpha p\|k_M\|_{\ell^1}\le(1+60\gamma)/c\le8 .                  \tag{7}
\]

两种创新的滤波矩可以统一控制。若 \(D_j\) 为 \(|D_j|\le2\)、条件方差至多 \(P\le1\) 的鞅差，\(a_j\) 为有限个确定系数，任意偶整数 \(q\ge2\) 满足

\[
 \left\|\sum_j a_jD_j\right\|_q\le C_q P^{1/q}\|a\|_{\ell^2}.     \tag{8}
\]

证明可归一化 \(\sum a_j^2=1\)，展开部分和更新的 \(q\) 次幂。一次项条件均值为零，次数 \(k\ge2\) 的新项条件绝对矩至多 \(2^{k-2}Pa_j^2\)。把部分和的低阶幂绝对值压在 \(1+|\sum_{l<j}a_lD_l|^q\) 下，迭代得总 \(q\) 次矩至多 \(e^{C_qP}-1\le C'_q P\)。应用于给定共同谱后的 \(\xi\) 取 \(P=p\)，应用于因果鞅差 \(m\) 取 \(P=1\)。\(m\) 中的线性项 \(-ch_i\) 在中心化时消去，故 \(|m_i|\le4\nu=2\)。

对 \(b\) 的加权和，将有限热谱写成协方差平方根作用于标准高斯向量。所得奇函数 \(F\) 关于这个向量的 Lipschitz 常数至多 \(L_b=\nu\sqrt{7/6}\|a\|_{\ell^2}\)。高斯 Poincaré 不等式依次用于 \(F,F^2,F^3\)，给 \(\mathbb E F^2\le L_b^2\)、\(\mathbb E F^4\le(4+1)L_b^4\)、\(\mathbb E F^6\le45L_b^6\)。第一、三次幂的均值由反号对称为零。[高斯 Poincaré 不等式及 Hermite 证明](https://perso.math.univ-toulouse.fr/ledoux/files/2025/07/GB-poincare-v1.pdf)

用 (8) 及上述高斯矩支付 (7) 中的 \(\xi,b,m\)，得到 \(U_q\le C_{\alpha,q}p^{1/q}+8E_q\) 对 \(q=2,6\)。代入 (6)，吸收线性项，因 \(\nu=1/2\) 而得

\[
 U_q\le C_{\alpha,q}p^{1/q}L(p)+4U_{3q}^3,
 \qquad q=2,6.                                                    \tag{9}
\]

在最高阶用 \(|h_i|\le\alpha\sum_{\ell=1}^{\min(i,M)} Z_{i-\ell}/\ell\)。独立激活位中心化后，对 \(Z_j-p\) 使用 (8) 的 \(q=18\)、\(P=p\)，且 \(\sum_{\ell\ge1}\ell^{-2}\le2\)。因此 \(U_{18}\le A+C_\alpha p^{1/18}\)。把此式先代入 (9) 的 \(q=6\)，再将得到的界代入 \(q=2\)。两次用 \((x+y)^3\le4(x^3+y^3)\) 即得 (1)，有 \(16\cdot16^3=65536\)。所有 \(C_{\alpha,q},C_\alpha\) 仅依赖所列固定参数，与 \(p,J,M\) 无关。

## 5. 原评分、删除与资源

在实际律和理想无脉冲参考律中，共用同一个热谱和各窗的新抽样量。对固定有限窗集 \(I\subset\{0,\ldots,J\}\)，实际相移为 \(h_i\)，于是第 \(i\) 窗两次读出的分歧概率至多 \(\delta_{24}+\nu\mathbb E|h_i|/2\)。由并集界，任一指定三窗边缘的总变差至多 \(3(\delta_{24}+\nu U_2/2)\)，其中 \(\delta_{24}=2^{-50}/3\)。预测者发出当前报告后才删除较旧一位，并写入实际新测量。对下一评分目标，名义删除损失 \(D\)、从新测量恢复的收益 \(G\)、相对最新一位的增益 \(H\) 满足 \(G-D>H>g_*=(4096\cdot3^{18})^{-1}\)。原固定四项查表的名义均方校准误差 \(s\le H/32\)。两个实际比较损失的扣减均至多 \(24\delta_{24}+6U_2+s\)。由 (1)、(2) 得 \(U_2\le H/16\)，而 \(24\delta_{24}<g_*/32\)，所以两项实际风险改善均大于 \(H/2\)。对 \(n\) 个这样的评分轮，相对逐窗最优只读最新位报告的总期望平方风险改善至少为 \(nH/2\)。[原同目标风险比较](https://github.com/paynebrian713-stack/BRK/blob/25f541adcfd9940dcca05de08038ac26ef1e23b8/research/bl01/bl01-rolling-prediction-condition-20261205.md#L12-L40) · [原风险余量、擦写和校准](https://github.com/paynebrian713-stack/BRK/blob/625ee6bca101131592dded56c2eba847245f4718/research/bl01/u1-rolling-two-bit-20261202.md#L59-L117)

直接对谐和相移取绝对值并用同一个相移风险阈值，只能据 \(\alpha p\mathcal H_J\le H/16\) 保证所有截断。对满足噪声条件的同一个 \(p\)，(2) 把这个充分条件的容许上限提高到 \((H/(32\cdot65536))^{1/9}\)。上限之比为 \(2^{5/3}H^{-8/9}>1\)，因为 \(0<H\le1\)。按 \(\mathcal H_J\le1+\log J\) 可读出一个随 \(1/p\) 指数增长的充分轮数范围。改善来自带符号反馈对真实低阶矩的作用，预测任务和风险阈值使用原来的定义。

窗 \(0,\ldots,J\) 共有 \(J+1\) 次原局域读出，每次积分算子范数至多 \(\pi/12\)。每窗还可执行一次同强度脉冲控制，使用一只立即丢弃的新辅助位，积分生成元范数至多 \(\arcsin\sqrt p\)。预热后若继续写入，完成 \(J-1\) 次槽复用（\(J\ge2\)）。持久预测记录为两位，固定参数及报告表在运行前给定。相移、热谱、激活位及所用矩为证明变量，协议按原先时序运行。上述资源是操作次数、局域控制范围及范数作用量。热力学功耗与散热留待另行建模。[原脉冲装置与资源约定](https://github.com/paynebrian713-stack/BRK/blob/2c3a6fb34a63e55b7e7d2bda8292bf5b39a839d2/research/bl01/u1-directional-scheduled-positive-strength-20261205.md#L63-L73)

## 6. 证据与接续

解析结论覆盖原零荷热谱、原有限角度读出、每窗等强度的原定向脉冲和同一实际律上的平均平方风险。分别核对了 \(R_1<325/5292<1/16\)、预测方差、线性吸收以及平方风险预算的算术。另用有理算例复算因果分解与耦合界。该算例取 \(W_i=S_i+S_{i-1}/4\)，\(S_i\) 为公平独立的 \(\pm1/4\)，取 \(S_{-1}=0\)、\(\psi(x)=x/(2(1+|x|))\)、\(\alpha=1/3,p=1/7,c=8/25\)。四窗和四个截断 \(M=1,2,3,5\) 共枚举 16384 条完成历史，核对 2340 个相移递推恒等式和 16 个三窗总变差界。原热谱及原读出的结论由 §§2–5 的解析估计给出。BRK 本轮没有返回 BL-01 的契约和证明前沿。独立形式验收、装置实验和完整文献比较待完成。

在固定正 \(p\) 上同时覆盖所有有限评分末窗和所有截断仍是开放命题。目前 (9) 留下 \(U_{18}\) 或相应滤波余项。现有 \(U_{18}\) 界中的 \(\alpha p\mathcal H_{\min(J,M)}\) 来自最后一次绝对占用估计。下一项是直接核查带符号的高阶相移，或直接估计 \(k_M*e\) 对平方风险所需二阶矩的贡献。不同实际截断间的概率律收敛及原 §5.4 继续各自核查。
