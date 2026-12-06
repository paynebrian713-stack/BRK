# BL-01｜有符号核总量与全轮风险的恒定相位阈值

2026-12-06（Asia/Shanghai），接手主线基准 20865a9691dcca9c6e7f5e7da56142f61e94c9ab。承接 PR #264 的真实无条件占用估计。保留有限截断解算子的有符号总量，把原固定表的全轮范围推进到平均反馈首次出现非零恒定相位的阈值以下。给出可逼近该阈值的量词，以及小逐窗误差预算在阈值处无法单独控制占用的例子。[原无条件占用和固定报告表](https://github.com/paynebrian713-stack/BRK/blob/9131d976723a9e3976077a1a3706a83fcfe40868/research/bl01/u1-directional-sector-occupation-20261206.md)

## 1. 精确主张

沿用原零荷 \(U(1)\) 浴、\(\beta=2\pi,\nu=1/2,N=24\)，固定 \(\alpha>0\)。每窗在原局域读出后用同一 \(p>0\) 激活定向 Weyl 脉冲，使用给定的有限物理截断 \(M\)。在原去交错记号下，\(L_i=Z_iY'_i\)，其中 \(Z_i\) 是独立 Bernoulli\((p)\) 旗标。真实读出均值为 \(\psi(W_i+h_i)\)，\(\psi=\psi_{24}\)，\(W_i\) 的边缘为标准高斯，负指标载体为零。令

\[
 K=\max\!\left(1,\left\lceil\tfrac12\log(1/p)\right\rceil\right),\qquad
 a(z)=\sum_{K<\ell\le M}z^\ell/\ell,\qquad
 \Lambda=\Lambda_{M,K}=\alpha p\,a(1),\qquad x_i=-\alpha(a*L)_i .
\]

\(x_i=\Theta_i\) 是原四窗评分使用的旧相位。\(K\) 参与分析，实际两位更新、固定报告与同一浴的连续演化按原协议运行。原固定表的名义均方标定误差至多 \(H/32\)。记 \(g(x)=\mathbb E\psi(x+G)\)、\(c=g'(0)>1/4\)，\(G\) 为标准高斯。定义

\[
 d_-=\sup_{x\ne0}\left(-\frac{g(x)}x\right)_+,\qquad
 B_*=\frac1{d_-},\qquad
 \delta=1-d_-\Lambda .
\]

**定理。** \(15<B_*<16\)。对每个 \(\alpha>0\)，存在 \(p_0>0\) 和 \(D,C_\alpha>0\)。对任意 \(0<p\le p_0\)、有限 \(M\) 及任意有限运行长度 \(J\)，若

\[
 \delta\ \ge D\sqrt{p/K},                                                       \tag{1}
\]

则在原实际无条件律上，

\[
 \max_{0\le i\le J}\mathbb E\sin^2\Theta_i
 \le \max_{0\le i\le J}\mathbb E x_i^2
 \le C_\alpha\,\frac{p}{K\delta^2}.                                              \tag{2}
\]

在全部评分窗 \(3\le i\le J\)，原固定两位报告相对留旧两位及只读最新一位的实际最优报告，各有至少 \(H/2\) 的期望平方风险改善，\(H>0\) 为原无脉冲名义两位增益。\(D\) 依赖原风险余量及 \(\alpha\)，与 \(M,J,p\) 无关。特别地，对任意固定 \(B<B_*\) 的 \(\Lambda\le B\)，选足够小的同一个正 \(p\) 即覆盖任意有限轮，且 \(u_i=\mathbb E\sin^2\Theta_i=O_{\alpha,B}(p/\log(1/p))\)。一个显式充分范围为 \(M\le\lfloor K e^{15/(\alpha p)}\rfloor\)。更一般地，(1) 允许 \(\Lambda\) 随 \(p\) 逼近 \(B_*\)。

## 2. 解算子的有符号总量

令 \(A_M(z)=\sum_{\ell=1}^M z^\ell/\ell\)，\(a_{\rm rec}=A_M-a\)，\(\mathcal H_K=\sum_{\ell=1}^K1/\ell\)，\(\gamma=\alpha p c\)。归一化解算子为

\[
 q_M=\frac{\gamma A_M}{1+\gamma A_M},\qquad
 q=\frac{\gamma a}{1+\gamma a},\qquad
 k=q/\gamma .
\]

记这些生成函数与卷积系数为同一符号。原完整谐和核的无限级数满足 Kaluza 符号条件，故有限 \(q_M\) 的前 \(M\) 个系数非负。原有限核的高阶绝对尾给 \(\sum_{n>M}|q_M(n)|\le60\gamma\)。因此

\[
 0\le\|q_M\|_1-q_M(1)
 =2\sum_{n\ge1}(-q_M(n))_+\le120\gamma .
\]

定义 \(S_M=(1+\gamma A_M)^{-1}=1-q_M\)，于是 \(\|S_M\|_1\le2+60\gamma\)。从

\[
 q-q_M=-\gamma a_{\rm rec} S_M^2(1-\gamma a_{\rm rec} S_M)^{-1}
\]

得到

\[
 \|q-q_M\|_1
 \le \frac{\gamma\mathcal H_K(2+60\gamma)^2}
           {1-\gamma\mathcal H_K(2+60\gamma)}
\]

只要分母为正。另一方面，精确的有符号质量 \(q(1)=c\Lambda/(1+c\Lambda)\)，且
\(0\le q_M(1)-q(1)\le\gamma \mathcal H_K\)，由 \(t/(1+t)\) 在非负半轴为 1-Lipschitz 得到。合并这三项，在所有有限 \(M\) 上有

\[
 0\le\|q\|_1-\frac{c\Lambda}{1+c\Lambda}\le \omega_p,\qquad
 \omega_p=120\gamma+\gamma\mathcal H_K+
 \frac{\gamma\mathcal H_K(2+60\gamma)^2}
      {1-\gamma\mathcal H_K(2+60\gamma)} .                                      \tag{3}
\]

这保留了有限截断对常值输入的衰减。取上述 \(K(p)\) 时，\(\omega_p=O_\alpha(p\mathcal H_K)=o(\sqrt{p/K})\)。旧核平方和仍有 \(\|k\|_2\le2/\sqrt K\)。[原全核非负系数及截断尾](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L24-L70) · [Kaluza 符号条件](https://arxiv.org/abs/1010.5337) · [原旧核的平方和](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L22-L52)

## 3. 逐窗占用闭合

沿用 PR #264 的延迟热平均，真实载体精确写成 \(L_i=p\, g(x_i)+\zeta_i\)。其 \(\zeta_i\) 包括读出创新、延迟中心化的热谱项、延迟热平均误差及近期旗标的位移影响。对解算子 \(k\)，该证明只需要 \(\|k\|_2\le2/\sqrt K\) 及 \(\alpha p\|k\|_1\) 的常数上界。由 (3) 后者至多 \((1+\omega_p)/c\)，所以**对所有有限 \(M\)** 都可使用

\[
 m_i=-\alpha(k*\zeta)_i,\qquad
 \max_{i\le J}\|m_i\|_2\le C_{\alpha,0}\sqrt{p/K}.                               \tag{4}
\]

例如读出创新贡献至多 \(\alpha\sqrt p\|k\|_2\)，延迟中心化项经 \(K\) 带宽正交支付 \(O(p\sqrt K\|k\|_2)\)，近期旗标以独立性支付 \(O(p\mathcal H_K)\)，热平均误差为 \(O(\chi^K)\)，\(\chi=e^{-2}\)。这些界在同一实际浴律上计算。[原精确载体分解和滤波预算](https://github.com/paynebrian713-stack/BRK/blob/9131d976723a9e3976077a1a3706a83fcfe40868/research/bl01/u1-directional-sector-occupation-20261206.md#L30-L99)

因 \(x=-\alpha a*(p\,g(x)+\zeta)\)，精确解算得到

\[
 x=m+q*T(x),\qquad T(x)=x-g(x)/c .
\]

\(g\) 为奇函数，且 \(\|g'\|_\infty\le\nu<2c\)。对 \(x\ne0\) 有 \(-d_-\le g(x)/x\le\nu\)，因此

\[
 |T(x)|\le L_* |x|\quad(x\in\mathbb R),\qquad L_*=1+d_-/c .
\]

取任意有限前缀上 \(U=\max_i\|x_i\|_2\)。结合 (3)–(4)，

\[
 U\le C_{\alpha,0}\sqrt{p/K}
      + L_*\left(\frac{c\Lambda}{1+c\Lambda}+\omega_p\right)U,\qquad
 1-L_*\frac{c\Lambda}{1+c\Lambda}=\frac{\delta}{1+c\Lambda}.                    \tag{5}
\]

当 \(\delta>0\) 且 \(L_*\omega_p\le\delta/[2(1+cB_*)]\) 时，吸收得到
\(U\le 2 C_{\alpha,0}(1+cB_*)\sqrt{p/K}/\delta\)。
条件 (1) 及充分小的 \(p\) 保证可吸收，因为 \(\omega_p=o(\sqrt{p/K})\)。再由 \(|\sin x|\le |x|\) 得 (2)。这一推导使用 \(T\) 在整个实轴的界。

原四窗参考耦合由同一个短滞后 \(K\) 给出 \(O_\alpha(p[1+\log(1+\log(1/p))])\) 的边缘误差，可取不超过 \(H/128\)。在 (1) 中取 \(D^2\ge C_\alpha/u_{\rm safe}\)，其中 \(u_{\rm safe}=|\Delta(0)|/(24b)\) 为原固定表的充分阈值，便有每窗 \(u_i\le u_{\rm safe}\)。所以原报告在同一个实际目标上对两条基线改善至少 \(H/2\)。每窗原读出的范数作用量至多 \(\pi/12\)，附加脉冲的作用量至多 \(\arcsin\sqrt p\) 并使用一只可弃辅助位，覆盖范围由实际 \(M\) 决定。预测器保留两位。[原四窗参考耦合](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L30-L71) · [原固定表风险预算](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L145-L167)

## 4. 阈值数值的解析夹逼

原平均响应 \(g\) 在 \((0,\pi)\) 内严格为正。奇性与 \(2\pi\) 周期性给它在 \((\pi,2\pi)\) 内严格为负。因此 \(d_-\) 在 \((\pi,2\pi)\) 达到，后续周期的相同负值除以更大的 \(x\)。特别地，\(d_-<g_{\max}/\pi\)，本轮阈值 \(B_*\) 严格大于原充分预算 \(\pi/g_{\max}\)。[原平均响应符号的解析证明](https://github.com/paynebrian713-stack/BRK/blob/9131d976723a9e3976077a1a3706a83fcfe40868/research/bl01/u1-directional-sector-occupation-20261206.md#L100-L119)

令 \(c_{\sin}=\nu e^{-1/2}\)，\(d_{\sin}=\max_{\pi\le x\le2\pi}(-\sin x)/x\)。由于 \(\|g-c_{\sin}\sin\|_\infty\le2\delta_{24}\)，

\[
 |d_--c_{\sin}d_{\sin}|\le2\delta_{24}/\pi,\qquad
 d_{\sin}=(1+s^2)^{-1/2},
\]

其中 \(s\) 是 \((\pi,3\pi/2)\) 内 \(\tan s=s\) 的唯一解。对第二式，求导得内部极值条件，\(\tan x-x\) 在该区间严格递增，且比值在 \((3\pi/2,2\pi)\) 严格递减。由 \(3.14<\pi<22/7\) 及 \(\cot y<1/y\) 在 \(0<y<\pi/2\) 成立，\(\tan(112/25)<100/23<112/25\)，故 \(s>112/25\)，\(d_{\sin}<25/\sqrt{13169}<109/500\)。用 \(e^{1/2}\) 的前五项得 \(c_{\sin}<38/125\)，所以
\(d_-<(38/125)(109/500)+2\delta_{24}/\pi<1/15\)。
用 \(n!\ge2^{n-1}\) 对 \(n\ge2\) 的指数尾界得 \(e^{1/2}<5/3\)。在 \(x=3\pi/2\) 取下界，
\(d_-\ge(c_{\sin}-2\delta_{24})/(3\pi/2)>(3/10-2\delta_{24})/(33/7)>1/16\)。
因此 \(15<B_*<16\)。这里用的是原有限 \(N=24\) 的响应，而非替换后的理想正弦。

## 5. 全局逐窗二阶误差法的边界

对同一个有记忆核的平均递推 \(x_i=-\alpha p(a*g(x))_i\)，非零常值必须且只需满足 \(s+\Lambda g(s)=0\)。当 \(\Lambda<B_*\) 时，\(1+\Lambda g(s)/s\ge1-\Lambda d_->0\)。当 \(\Lambda\ge B_*\) 时，取 \(\pi<s<2\pi\) 并在 \(-g(s)/s\) 的最大值与端点零之间用连续性，得到 \(s\ne0\) 的解。在 \(\Lambda=B_*\) 时，可选 \(s\) 为最大值点，且由 \(d_->1/16\) 和正弦逼近得 \(|\sin s|\ge(\pi/16-2\delta_{24})/c_{\sin}>1/2\)。该平均模型的恒定相位可明显偏离评分所需的小相位区间。

甚至在零初始相位下，单独假定原始核和求解核的逐窗二阶误差很小，仍允许进入该恒定相位。设一个对照输入的符号 \(\varepsilon=\pm1\) 公平，切换窗 \(T_0\) 在 \(1,\ldots,N_0\) 上均匀，二者独立。令

\[
 \bar L_i=\varepsilon p\, g(s)\mathbf1_{\{i\ge T_0\}},\quad
 \bar x=-\alpha a*\bar L,\quad \bar\zeta_i=\bar L_i-pg(\bar x_i).
\]

它满足相同的受迫相位恒等式 \(\bar x=-\alpha a*(p g(\bar x)+\bar\zeta)\)，且从零开始，\(i\ge T_0+M\) 后 \(\bar x_i=\varepsilon s\)。对照误差 \(\bar\zeta_i\) 支撑在 \([T_0,T_0+M-1]\)，大小至多 \(2p g_{\max}\)，由于整体反号对称，每窗均值为零。对任意确定窗 \(i\)，\(\Pr(\bar\zeta_i\ne0)\le M/N_0\)，故

\[
 \sup_i\|\alpha(a*\bar\zeta)_i\|_2
  \le 2\Lambda g_{\max}\sqrt{M/N_0},\qquad
 \sup_i\|\alpha(k*\bar\zeta)_i\|_2
  \le 2(\|q\|_1/c)g_{\max}\sqrt{M/N_0}.
\]

对固定有限 \(M\) 令 \(N_0\) 增大，两项都任意小，所有 \(i\ge N_0+M\) 却有 \(\mathbb E\sin^2\bar x_i=\sin^2 s>0\)。这给出只使用这两类逐窗矩预算的确定边界。原定向装置从热态启动时的输入由实际 Bernoulli 旗标和热谱决定。它是否能以足够大的概率进入并占用非零相位，仍需估计实际噪声的时序结构。

## 6. 证据和接续

解析证明给出真实浴上的有符号解算子、时间一致的相位占用、两条固定表风险保证及阈值处的因果对照例。有限有理诊断覆盖 60 组核的前 72 阶系数，涉及 999 个负系数，并核对 \(15<B_*<16\) 的有理不等式。对照复算用 \(a(z)=z^2/2,\alpha=3,p=1/2\)。取奇函数，在 \(0\le x\le1/12\) 上为 \(x\)，到 \(x=1\) 线性降至 \(-4/3\)，之后保持常值，故 \(c=1\)、阈值处的恒定相位为 \(s=1\)。对 \(N_0=7,19,31\) 共枚举 114 个符号及切换分支和 8322 个窗恒等式，精确核对受迫相位、固定相位与逐窗二阶预算。这个算例检查代数，原浴结论由解析证明给出。BRK 本轮未返回 BL-01 契约及证明前沿，独立形式验收、装置实验和完整文献比较待完成。

下一项是分辨真实激活和热谱创新能否形成足以进入非零恒定相位附近的连续供给，并量化进入与恢复对逐窗无条件占用的共同贡献。原全截断风险、§5.4、不同实际截断间的级数收敛及一般非交换评分各保有证明义务。
