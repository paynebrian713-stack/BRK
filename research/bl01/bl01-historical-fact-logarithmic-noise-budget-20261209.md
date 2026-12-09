# BL-01｜振子高数尾的对数预算与逐窗能带

日期 2026-12-09（Asia/Shanghai）。接手基准 `1c927fc8a54f4b99e84e98f1e30d73e00ece2029`，直接前件 [#377 有限能带联合审计](https://github.com/paynebrian713-stack/BRK/blob/2856c332d439feb77daf6c9fd2f13ff0d0da9d4d/research/bl01/bl01-historical-fact-finite-band-audit-20261209.md)。本稿为解析证明和内部复算。

**在同一 \(U(1)\) 热浴中，若审计者可查询每个退位的完整局域振子因子，联合态全前缀距离统一严格小于 \(2\) 当且仅当**
\[
\boxed{\displaystyle \sum_{j\ge1}\frac{\lambda_j}{\sqrt{\log(e/\lambda_j)}}<\infty}.
\]
零强度的项定义为零。每窗能带达到对应的对数尺度时，同一阈值已经可见。对任意预设带宽另给逐位可计算的上界预算和高数尾下界预算。

## 1. 继承的历史、变量和比较范围

沿用 [#371](https://github.com/paynebrian713-stack/BRK/pull/371) 的可逆交接、原首读标签 \(Y\) 和去相干通道
\[
\mathcal T_{\lambda_j}(\rho)=(1-p_j)\rho+p_j u_j\rho u_j,\qquad p_j=\lambda_j/2,\quad u_j=2Q_j-1.
\]
只在指针存放被换出的量子态时施加噪声。前 \(N\) 位撤写、第 \(N+1\) 位停驻时，退位振子上的实际态为 \(\Omega_N^\lambda=(\bigotimes_{j\le N}\mathcal T_{\lambda_j})(\Omega_N^0)\)。这里 \(\Omega_N^0\) 是原热态在前 \(N\) 个退位振子因子上的限制，由同一浴历史的局域交换恒等式得到。原核对者仍只读当前的 \(Q_{N+1}\)，平方风险为零。

各振子因子由 #377 原间距 \(8\) 的 \(f_j,g_j=f'_j\) Weyl 对产生。共轭对等方差 \(\nu\)，数算子 \(\mathsf N\)，原局域热密度 \(\rho_\nu=(1-r_\nu)r_\nu^{\mathsf N}\)，其中 \(r_\nu=(\nu-\tfrac12)/(\nu+\tfrac12)\in(0,1)\)。\(u=\mathrm{sgn}(x)\) 作用在正规化位置变量上。完整振子输出允许这些因子上的任意联合量子查询。有限能带输出则依 #377 每位用 \(\mathcal C_{L_j}\) 保留 \(0,\ldots,L_j\) 的相干和一个溢出标记。比较量为对应前缀联合态的完整迹距离（最大值 \(2\)）。

使用 [#377 的原网格协方差裕量](https://github.com/paynebrian713-stack/BRK/blob/2856c332d439feb77daf6c9fd2f13ff0d0da9d4d/research/bl01/bl01-historical-fact-finite-band-audit-20261209.md)：给定相互关联的实 Gaussian 位移 \(z_j\) 后，\(\Omega_N^0\) 恰为
\(\bigotimes_j \sigma_{\alpha_j}\) 的混合，\(\sigma_\alpha=D(\alpha)\rho_*D(\alpha)^*\)，\(\rho_*=(1-r_*)r_*^{\mathsf N}\)，\(0<r_*<1\)，\(\alpha_j=(z_{j,1}+iz_{j,2})/\sqrt2\)。同一边缘满足 \(\mathbb E|\alpha_j|^2=\delta\) 及 \(\mathbb E|\alpha_j|^4=2\delta^2<\infty\)。白化交叉块的算子范数 \(\rho_{ij}\) 有统一有限行和。给定同一位移，带噪的条件态是相应 \((1-p_j)\sigma_{\alpha_j}+p_j u\sigma_{\alpha_j}u\) 的乘积。这是原热态的恒等分解。

## 2. 锐符号翻转的真实数尾

定义 \(A_K=\mathbf1_{\{\mathsf N\ge K\}}\)（整数 \(K\ge1\)），于是
\[
a_K=\operatorname{Tr}(\rho_\nu A_K)=r_\nu^K,\qquad
b_K=\operatorname{Tr}(u\rho_\nu u A_K),\qquad
c\,K^{-1/2}\le b_K\le C\,K^{-1/2}.
\tag{1}
\]
这里及下文的正有限常数由冻结的浴和脉冲模型决定。

**下界。** 对归一 Hermite 函数 \(\psi_n\)，#374 的精确计算给
\[
|\langle\psi_{2k+1},u\psi_0\rangle|^2
=\frac{2}{\pi(2k+1)}\,\frac{\binom{2k}{k}}{4^k}.
\]
中心项 \(c_k=\binom{2k}{k}/4^k\) 满足 \(1/(4k+1)\le c_k^2\le1/(k+1)\)，用递推 \(c_{k+1}/c_k=(2k+1)/(2k+2)\) 归纳即可。求和全部 \(2k+1\ge K\) 项，并计入热态的底态权重 \(1-r_\nu\)，给 \(K^{-1/2}\) 下界。

**上界。** 同奇偶的矩阵元为零。反奇偶时在正半轴对振子本征式积分分部，得
\[
(k-n)\langle\psi_k,u\psi_n\rangle
=\psi_k'(0)\psi_n(0)-\psi_k(0)\psi_n'(0).
\]
Hermite 归一化给 \(|\psi_{2m}(0)|^2\le C(m+1)^{-1/2}\) 和
\(|\psi'_{2m+1}(0)|^2=2(2m+1)|\psi_{2m}(0)|^2\le C\sqrt{m+1}\)。对 \(k\ge K,\ n\le\lfloor K/2\rfloor\)，用 \(k-n\ge k/2\)，两种奇偶都给矩阵元模平方 \(\le C(k+1)^{-3/2}\)。高初始数 \(n>\lfloor K/2\rfloor\) 的总热权重指数衰减，且每列模平方之和为 \(1\)。因此上界成立（对有限小 \(K\) 扩大常数）。见 [NIST 的振子 Hermite 表示](https://dlmf.nist.gov/18.39#i) 及 [#374 的符号积分](https://github.com/paynebrian713-stack/BRK/pull/374)。

还有 \(b_K\ge a_K\)。\(\operatorname{Tr}\rho_\nu u(1-A_K)u\) 最多是 \(\rho_\nu\) 前 \(K\) 大本征值的和，因 \(u(1-A_K)u\) 是秩 \(K\) 投影而 \(\rho_\nu\) 本征值严格递减。等号要求保留原前 \(K\) 级，而 \(u\psi_0\) 有非零任意高数分量，故事实上严格。

## 3. 充分性：相干截尾只用于估计忠实度

记根忠实度 \(\mathsf F(\rho,\sigma)=\|\sqrt\rho\sqrt\sigma\|_1\)。要估计一位的 \(\eta_{p,\alpha}=(1-p)\sigma_\alpha+p\tau_\alpha\)，\(\tau_\alpha=u\sigma_\alpha u\)，用种子本征基的低数投影 \(P_{\alpha,K}=D(\alpha)\mathbf1_{\{\mathsf N\le K\}}D(\alpha)^*\)。本投影只出现在估计中，实际审计与交接均沿用原操作。设 \(q_{\alpha,K}=\operatorname{Tr}[(1-P_{\alpha,K})\tau_\alpha]\)。

### 位移后高数尾的平均控制

写 \(P_{\le k}=\mathbf1_{\{\mathsf N\le k\}}\)。对 \(K\ge2\)，设 \(J=\lfloor K/2\rfloor\)，
\[
\|(1-P_{\le K})D(\alpha)^*P_{\le J}\|
\le \frac{2}{K}\bigl(2|\alpha|\sqrt{J+1}+|\alpha|^2\bigr).
\tag{2}
\]
证明如下。该跨带块 \(X\) 满足
\(\mathsf N_{\rm hi}X-X\mathsf N_{\rm lo}
 =(1-P_{\le K})[\mathsf N,D(\alpha)^*]P_{\le J}\)。
右侧由位移的数算子共轭公式控制，其范数不超过括号里的值。对方程用
\(X=\int_0^\infty e^{-t\mathsf N_{\rm hi}}(\mathsf N_{\rm hi}X-X\mathsf N_{\rm lo})e^{t\mathsf N_{\rm lo}}dt\)，
高、低谱间隔至少 \(K/2\)。位移有限数本征向量在数算子定义域内，可直接在这些向量上使用共轭公式，再由此有界右端得到积分界。

对 \((1-P_{\le K})D^*\sqrt{\tau_\alpha}\) 的 Hilbert–Schmidt 范数在 \(P_{\le J}\) 处分开再平方，用 \((s+t)^2\le2s^2+2t^2\) 得
\[
q_{\alpha,K}\le 2\operatorname{Tr}[(1-P_{\le J})\tau_\alpha]
   +2\|(1-P_{\le K})D^*P_{\le J}\|^2.
\]
平均第一项是 \(2b_{J+1}\)，因为 \(\mathbb E\tau_\alpha=u\rho_\nu u\)。由 (2) 和位移的二、四阶矩，第二项平均 \(\le C/K\)。故
\[
\mathbb E q_{\alpha,K}\le C K^{-1/2}. \tag{3}
\]

### 单位损失与全前缀混合

令 \(\tau_\alpha^{[K]}=P_{\alpha,K}\tau_\alpha P_{\alpha,K}/(1-q_{\alpha,K})\)。种子忠实，分母严格正。投影一个纯化向量并归一化给 \(\mathsf F(\tau_\alpha,\tau_\alpha^{[K]})\ge\sqrt{1-q_{\alpha,K}}\)。忠实度的联合凹性遂给，将 \(\eta_{p,\alpha}\) 改为 \(\eta^{[K]}_{p,\alpha}\) 的根忠实度亏损至多 \(p q_{\alpha,K}\)。

在这个近似态和 \(\sigma_\alpha\) 的比较中，低块中的种子本征值至少 \((1-r_*)r_*^K\)，而两态的高块成比例。高块可以合并为一维旗标而不改变相对熵。使用
\(D(\rho\Vert\sigma)\le \operatorname{Tr}(\rho^2\sigma^{-1})-1\) 和混合后一次项迹消去，得到
\[
D(\eta_{p,\alpha}^{[K]}\Vert\sigma_\alpha)\le
\frac{p^2}{(1-r_*)r_*^K}.
\]
由 \(\mathsf F\ge e^{-D/2}\) 及 Bures 距离 \(\sqrt{2-2\mathsf F}\) 的三角不等式，
\[
\mathbb E[1-\mathsf F(\eta_{p,\alpha},\sigma_\alpha)]
\le C\left(pK^{-1/2}+p^2r_*^{-K}\right). \tag{4}
\]
见 [Watrous 的纯化、忠实度与迹距离](https://johnwatrous.com/wp-content/uploads/TQI.pdf#page=164) 及 [#377 中的有限维熵不等式](https://github.com/paynebrian713-stack/BRK/pull/377)。高块的比例关系使此处的相对熵计算保持有限维。

记 \(h(0)=0\)，\(h(\lambda)=\lambda/\sqrt{\log(e/\lambda)}\)（\(0<\lambda\le1\)）。对 \(p>0\) 取 \(K=\max(2,\lfloor \log(1/p)/(2|\log r_*|)\rfloor)\)，(4) 至多 \(C h(\lambda)\)。对有限截止 \(L\)，局域通道的忠实度单调性保留这条界。此外 #377 的相对熵估计在同一条件表示中给平均亏损上界 \(C\lambda^2 r_*^{-2(L+1)}\)。两个上界可逐位取小。

对于任意一位，条件忠实度至少 \(1-p\ge1/2\)，所以其负对数不超过亏损的两倍。给定位移时条件忠实度相乘，再用联合凹性和对指数的 Jensen，得全前缀量子态的迹距离上界
\[
d_{N,\mathbf L}\le 2\sqrt{1-\exp[-C U_N]},\qquad
U_N=\sum_{j\le N}\min\{h(\lambda_j),\,\lambda_j^2r_*^{-2(L_j+1)}\}.
\tag{5}
\]
未截位取 \(L_j=\infty\)，对应只计 \(h(\lambda_j)\)。条件平均始终在共同的 Gaussian 相关位移上进行。若加入原标签的经典记录，它是双方共同的条件状态，可带入同一证明。

## 4. 必要性：罕见高数事件的方差跟着实际概率走

在第 \(j\) 位任选整数 \(K_j\ge1\)，有限带时要求 \(K_j\le L_j+1\)。这时 \(A_{K_j}\) 在有限带输出可精确读出，包含带内相应数值和溢出旗标。令
\[
a_j=r_\nu^{K_j},\qquad \Delta_j=p_j(b_{K_j}-a_j)\ge0,\qquad
m_j=a_j+\Delta_j,\qquad
V_N=\sum_{j\le N}\frac{\Delta_j^2}{m_j}.
\tag{6}
\]
它们是两种模型的单点事件概率差和相应可支付量。

给定位移时这些二值报告独立。对白化 Gaussian 两块，Gebelein 不等式把任意两个中心化函数的协方差上界为 \(\rho_{ij}\) 乘两标准差。证明可把交叉块作奇异值分解，在旋转后按多变量 Hermite 基展开。各非恒定项乘以相关奇异值的非零阶乘积，至多 \(\rho_{ij}\)。这里条件概率的方差不超过对应实际 Bernoulli 方差，进一步不超过其概率。因此对任意固定实权重 \(w_j\)，两态均有
\(\operatorname{Var}\sum w_j B_j\le (1+\sup_i\sum_{j\ne i}\rho_{ij})\sum w_j^2m_j\)。
参考态的单点概率 \(a_j\le m_j\)，因此同一上界适用。该步骤保留原浴的跨窗相关，对稀有事件的估计随它自身的概率缩小。见 [Gebelein 的联合 Gaussian 块版本](https://fa.ewi.tudelft.nl/~veraar/research/papers/Gebelein.pdf#page=6)。

取 \(w_j=\Delta_j/m_j\)。加权统计量的两均值差恰为 \(V_N\)，两方差至多 \(C V_N\)。中点判别及 Chebyshev 给
\[
d_{N,\mathbf L}\ \ge\ 2\left(1-\frac{8C}{V_N}\right)_+ \quad(V_N>0).
\tag{7}
\]
可以逐位最大化 (6) 的一位项，在允许阈值中各选一个。该联合判别所用的局域二值谱测试可以由一位辅助指针的有界投影耦合实现。

对每个 \(\lambda_j>0\)，取 \(K_j^*=\lceil A\log(e/\lambda_j)\rceil\)，其中同一个 \(A\) 充分大。由 (1)，\(a_j\le C\lambda_j^2\) 且 \(a_j\le b_{K_j^*}/2\)，于是
\(\Delta_j\ge c h(\lambda_j)\)，\(m_j\le C h(\lambda_j)\)。故该项 \(\Delta_j^2/m_j\ge c h(\lambda_j)\)。无噪声位权重取零。任一未截位总允许 \(K_j^*\)，所以 (5) 和 (7) 给出
\[
\boxed{
\sup_N d_{N,\infty}<2
\quad\Longleftrightarrow\quad
\sum_{j\ge1}h(\lambda_j)<\infty .
}
\tag{8}
\]
若和发散，距离趋于 \(2\)。例如 \(\lambda_j=1/j\) 已使完整振子查询趋于满距离。取 \(\lambda_j=1/[j(\log(ej))^{3/4}]\) 时，虽然强度和发散，同一距离仍有统一裕量。两者都是同一浴的预设顺序噪声列。

当 \(L_j+1\ge K_j^*\) 对所有带噪位成立（或仅有限个例外），(8) 也精确适用于这些有限截止。更一般地，只在满足覆盖的子列上 \(h\) 和发散就足以令距离趋于 \(2\)。带宽较低时，可逐窗用 (6)–(7)，上界仍适用 (5)。固定带宽情形回到 #377 的 \(\ell^2\) 阈值。

## 5. 复核、边界与下一义务

- 有理复算核对 \(0\) 至 \(20\) 级反奇偶对的 Wronskian 因子、底态对角及导数的 Hermite 系数与中心项界、三个有理位移的数算子交换子矩阵元，以及稀有事件加权均值差和方差预算的恒等式。尾部、平均忠实度和全前缀极限由上述解析证明给出。
- 未截位的精确阈值针对原协议中可访问的全部指定局域振子因子及其联合观测。完整 Type III 浴还含其它场自由度，其统一上界需要另外的证据。带宽不足时的任意固定 \((L_j,\lambda_j)\) 仍可能落在 (5) 与 (7) 的间隔中。
- 后继可判定问题是低于对数覆盖的带宽如何精确计费，尤其是保留带内量子相干是否比最优的高数旗标增加一阶可区分性。原 §5.4 命题 4、#162 的未来探针，以及理想交换的有限 Weyl 实现各自保留。
- BRK 的 BL-01 状态、契约及前沿本轮未取得可用回执。当前工件是解析证明及内部复算，尚无形式验收或独立同行复核。论证独立于 NS。
