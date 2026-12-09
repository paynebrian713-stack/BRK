# BL-01｜利用较冷正交分量的带内相干判别

日期 2026-12-09（Asia/Shanghai）。接手基准 `8f7945f023f333194102e90aaf6b55ba766ea0fa`。直接前件为 [#390 同一浴的联合稳定上界](https://github.com/paynebrian713-stack/BRK/blob/96e1b5d506f8bee34f587f3106f4dee0f81c3fbd/research/bl01/bl01-historical-fact-colored-band-stability-20261209.md) 与 [#387 真空邻窗的极限判别](https://github.com/paynebrian713-stack/BRK/blob/3bea76219f072e42c046a47dee4417b4ab0f6cd3/research/bl01/bl01-historical-fact-vacuum-neighborhood-endpoint-20261209.md)。本稿为解析推导和内部复算。

**左右各取一个真空邻窗，目标改读一项带内秩一投影，已经能越过 #387 的真空邻窗加高数旗标的极限带宽。** 投影使用原输出中保留的数态相干。其参考概率和符号翻转信号都衰减，但用于联合判别的平方证据指数严格提高。两侧邻窗继续承受原去相干，三次局域读取即形成一个块报告。

## 1. 同一协议和真空条件协方差

保持原零荷 \(U(1)\) 热态、逆温度 \(2\pi\)、间距 \(8\)、原 bump \(f\) 及 \(f'\) 的正规化局域振子。各退位上的真实通道为 \((1-p_j)\operatorname{id}+p_j\operatorname{Ad}_{u_j}\)，\(u_j=2Q_j-1\) 为正规化位置 \(R_j\) 的锐符号，\(p_j=\lambda_j/2\)。原审计输出保留 \(0,\ldots,K_j-1\) 的全部相干及一个溢出旗标。写 \(d_N\) 为原态与实际带噪态在前 \(N\) 个退位的联合输出迹距离。原事实标签 \(Y\) 的平方核对仍零风险。[实际撤写与通道](https://github.com/paynebrian713-stack/BRK/pull/371) · [原有限能带输出](https://github.com/paynebrian713-stack/BRK/pull/377)

用 \(\nu I_2\) 表示原边缘协方差，取 \(\delta=\nu/3200\) 及 \(s=\nu+1/2\)。已知 \(n_\nu=\nu-1/2>\nu/870\)，跨位协方差块的范数行和严格小于 \(\delta\)。令 \(W=V+I/2\)，\(M_\ell=V_{0,\ell}\)。对称邻域 \(B_L=\{-L,\ldots,-1,1,\ldots,L\}\) 全部通过真空旗标时，参考通过率与目标条件协方差为
\[
 q_L=\det(W_{B_LB_L})^{-1/2}>0,\qquad
 G_L=\nu I_2-C_{B_L} W_{B_LB_L}^{-1} C_{B_L}^{\mathsf T},
 \quad C_{B_L}=V_{0 B_L}.
 \tag{1}
\]
式 (1) 来自同一个参考态的 Gaussian 位移分解。位置反射把协方差第 \(i\) 位变为第 \(-i\) 位并使第二分量变号，因为 \(J M_\ell J=M_\ell^{\mathsf T}\)，\(J=\operatorname{diag}(1,-1)\)。对称真空事件保持该不变性。因此 \(G_L=\operatorname{diag}(g_{R,L},g_{P,L})\)。#387 §3 的对角差估计给
\[
 \nu-\delta\le g_{R,L}<g_{P,L}\le\nu,\qquad
 g_{P,L}-g_{R,L}\ge \|C_{B_L}C_{B_L}^{\mathsf T}\|/(6s).
 \tag{2}
\]
式 (2) 使用原模板的 \(v_{f'}/v_f>4/3\) 和分离核的指数展开。两分量随 \(L\) 非增，\(G_L\to G_\infty\)，且任一有限 \(L\) 有 \(G_L-G_\infty\succ0\)。用下标 \(\infty\) 记相应极限。记
\[
 r_{R,L}=\frac{g_{R,L}-1/2}{g_{R,L}+1/2},\quad
 r_{P,L}=\frac{g_{P,L}-1/2}{g_{P,L}+1/2},\qquad
 b_L=\frac{r_{P,L}+r_{R,L}}2,\quad \eta_L=\frac{r_{P,L}-r_{R,L}}2 .
 \tag{3}
\]
旧参考数尾的极限指数为 \(a_\infty=-\log r_{P,\infty}\)。[真空条件和极限谱](https://github.com/paynebrian713-stack/BRK/blob/3bea76219f072e42c046a47dee4417b4ab0f6cd3/research/bl01/bl01-historical-fact-vacuum-neighborhood-endpoint-20261209.md)

### 原模板的显式热裕量

本次需要 \(r_{P,L}<1/3\)。以下直接证 \(\nu<99/100\)。令 \(F_\ell=\|f^{(\ell)}\|_2\)（\(\ell=0,1,2\)）。原支撑长度为 \(1\)，故 \(F_0/F_1\le1/\pi\)。取 \(t=(1-4x^2)^{-1}=1+w\) 于支撑内部，有
\[
 |f'|^2=16(t-1)t^3e^{-2t},\qquad
 f''=8t^2(2t^2-6t+3)e^{-t}.
\]
换元并用两侧对称性得
\[
 \frac{F_2^2}{F_1^2}=
 4\,\frac{\int_0^\infty w^{-1/2}(1+w)^{5/2}(2w^2-2w-1)^2 e^{-2w}\,dw}
         {\int_0^\infty w^{1/2}(1+w)^{3/2}e^{-2w}\,dw}.
\]
两积分都除以 \(Z=\int_0^\infty w^{-1/2} e^{-2w}dw\)。分子用 \(\sqrt{1+w}\le(5+w)/4\) 及矩递推 \(m_0=1,\ m_{k+1}=(2k+1)m_k/4\)，上界 \(270987/16384\)。分母在概率密度正比于 \(w^{1/2}e^{-2w}\) 下对 \((1+w)^{3/2}\) 用 Jensen，得到下界 \(\frac14(7/4)^{3/2}>231/400\)。故 \(F_2/F_1<43/4\)。用 \(p\coth(\pi p)\le p+1/\pi\) 和 Parseval，
\[
 \nu^2=\frac{v_f v_{f'}}{F_1^4}\le
 \left(\frac{F_0}{2F_1}+\frac{F_0^2}{2\pi F_1^2}\right)
 \left(\frac{F_2}{2F_1}+\frac1{2\pi}\right)
 < \left(\frac4{25}+\frac4{25}\Big(\frac8{25}\Big)^2\right)
    \left(\frac{43}8+\frac4{25}\right)
 <(99/100)^2 .
 \tag{4}
\]
因此 \(r_{P,L}<49/149<1/3\)，\(0<\eta_L<1/6400\)，后者用式 (2) 以及 \(r'(g)=(g+1/2)^{-2}<1\)。原方差定义和热协方差见 [#377](https://github.com/paynebrian713-stack/BRK/blob/2856c332d439feb77daf6c9fd2f13ff0d0da9d4d/research/bl01/bl01-historical-fact-finite-band-audit-20261209.md#2-原间距-8-给所有观察窗留有同一份热裕量)。

## 2. 带内投影同时计算参考概率和翻转信号

固定 \(L\)，在本节省略相应下标。取奇数 \(k<K_j\)，定义一个只使用数级 \(0,\ldots,k\) 的未归一向量及效果
\[
 v_k=\sum_{\ell=0}^{\lfloor k/2\rfloor}
 \frac{(\eta/2)^\ell}{\ell!}\sqrt{\frac{k!}{(k-2\ell)!}}\,
       |k-2\ell\rangle,\qquad
 E_k=\frac{|v_k\rangle\langle v_k|}{\|v_k\|^2}.
 \tag{5}
\]
该投影在溢出结果上为零。系数从原参考协方差计算并冻结。每个目标窗可用一枚读出位和积分算子范数 \(\pi/2\) 的投影耦合取得其二值结果。邻窗仍只读原真空旗标。

### 参考概率

目标条件态 \(\rho_L\) 由真空相干态的椭圆 Gaussian 位移混合表示。若 \(\alpha=(X+iY)/\sqrt2\)，实方差为 \(g_R-1/2,g_P-1/2\)。相干态的数态波函数所带 \(e^{-|\alpha|^2}\) 权重把这两个方差更新为 \(r_R,r_P\)，留下归一因子 \(c_L=\sqrt{(1-r_R)(1-r_P)}\)。更新后 \(\mathbb E\alpha^2=-\eta\)，\(\mathbb E|\alpha|^2=b\)。对由 \(e^{\alpha z+\eta z^2/2}\) 生成的多项式，Gaussian 积分给
\[
 \mathbb E e^{\alpha z+\bar\alpha w+\eta(z^2+w^2)/2}=e^{bzw}.
\]
比较 \(z^kw^k\) 系数即得
\[
 A_k=\operatorname{Tr}(\rho_L E_k)
     =\frac{c_L b^k}{\|v_k\|^2},\qquad
 \|v_k\|^2=\frac1{2\pi}\int_{-\pi}^{\pi}(1+\eta\cos\theta)^k\,d\theta
     \asymp_L \frac{(1+\eta)^k}{\sqrt{k}} .
 \tag{6}
\]
范数积分由偶次余弦幂的二项系数得到。在零点邻域用二次展开夹住余弦，较远部分指数衰减，给式 (6) 的平方根因子。这里的 Gaussian 配对用到协方差的正交分量差。[Gaussian Wick 生成式](https://arxiv.org/pdf/1503.05851#page=2) · [Bargmann 相干态表示](https://www.math.sciences.univ-nantes.fr/sites/default/files/viola-stage_pseudospectre_bargmann.pdf)

### 原符号翻转的可用信号

因 \(G_L-I/2\) 夹在两个固定正定各向同性协方差之间，比较其相干位移密度给 \(\rho_L\succeq c|0\rangle\langle0|\)，常数正。\(u|0\rangle\) 的 Bargmann 函数为 \(\operatorname{erf}(z/\sqrt2)=\sqrt{2/\pi}\,z\int_0^1 e^{-z^2 y^2/2}dy\)，由基态波函数在 \(R=0\) 两侧积分得到。当 \(k=2n+1\) 时，式 (5) 给出带符号的精确叠加
\[
 \langle v_{2n+1},u|0\rangle
   =\sqrt{\frac2\pi}\,
     \frac{(-1)^n\sqrt{(2n+1)!}}{2^n n!}
       \int_0^1(y^2-\eta)^n\,dy .
 \tag{7}
\]
\(0\le y<\sqrt{\eta}\) 部分的绝对贡献至多 \(\eta^n\)。在 \(1-1/[4(n+1)]\le y\le1\) 上，正贡献至少为 \(c(1-\eta)^n/(n+1)\)。又在 \(\sqrt{\eta}\le y\le1\) 上有 \((y^2-\eta)/(1-\eta)\le y^2\)，故积分对充分大 \(n\) 的正值同阶于 \((1-\eta)^n/(n+1)\)。由 \((2n+1)!/(4^n(n!)^2)\asymp\sqrt{n+1}\) 和式 (6)，
\[
 B_k=\operatorname{Tr}(u\rho_Lu E_k)
     \ge c_L' k^{-1}\left(\frac{1-\eta}{1+\eta}\right)^k .
 \tag{8}
\]
该下界只取翻转后的基态贡献。式 (8) 保留了相干叠加导致的信号衰减。

为比较平方证据，定义
\[
 A_L^\circ=\log\frac{1+\eta_L}{b_L},\qquad
 T_L=\log\frac{1+\eta_L}{1-\eta_L},\qquad
 a_{{\rm H},L}=A_L^\circ-2T_L
   =\log\frac{(1-\eta_L)^2}{b_L(1+\eta_L)} .
 \tag{9}
\]
写 \(r_{{\rm H},L}=e^{-a_{{\rm H},L}}\)。代数化简给
\[
 r_{P,L}-r_{{\rm H},L}=
 \frac{\eta_L\big[1-3r_{P,L}+(1+r_{P,L})\eta_L\big]}
 {(1-\eta_L)^2}>0 .
 \tag{10}
\]
\(r_{\rm H}=b(1+\eta)/(1-\eta)^2\) 随 \(r_P,r_R\) 分别严格增加。对 \(r_R\) 的偏导取正，等价于 \(b(3+\eta)<1-\eta^2\)，由式 (10) 括号内的正性给出。故 \(a_{{\rm H},L}\) 随 \(L\) 非减，且严格低于极限 \(a_{{\rm H},\infty}\)。同时 \(r_{{\rm H},\infty}>r_{R,\infty}\)。#390 的稳定指数使用的有效占据数严格低于 \(g_{R,\infty}-1/2\)，因为 \(D_{\rm coh}\succ D_{\rm vac}\) 且 \(\gamma=\lambda_{\max}D_{\rm coh}\)。所以 \(a_{{\rm H},\infty}<a_{\rm stab}\)。

## 3. 两个相邻真空读数已经超过旧极限

取 \(B_1=\{-1,1\}\)。由式 (2) 和 \(s\) 上的数尾导数下界，\(\eta_1\ge\|M_1\|^2/(12s^3)\)。式 (4) 和式 (10) 因而给
\[
 r_{P,1}-r_{{\rm H},1}>\frac{\|M_1\|^2}{4000}.
\]
现在界定真空邻域从 \(B_1\) 扩展到全格所能增加的方差减量。写 \(E=\{i:|i|\ge2\}\)。式 (1) 的追加 Schur 补给 \(G_1-G_\infty=RS^{-1}R^{\mathsf T}\)，\(R=C_E-C_{B_1}W_{B_1B_1}^{-1}W_{B_1E}\)，\(S^{-1}\) 是 \(W_{{\cal I}{\cal I}}^{-1}\) 的 \(E\) 角块。分离核的正秩一和给
\[
 0\preceq -M_\ell J\preceq e^{-8(\ell-1)}(-M_1 J).
\]
因此 \(\|C_E\|\le \sqrt{2/(1-e^{-16})}e^{-8}\|M_1\|\)。另有 \(\|C_{B_1}\|\le\sqrt2\|M_1\|\) 及 \(\|W_{B_1E}\|\le\delta\)。结合 \(e^8>2800\) 和 \(\delta/(s-\delta)<1/3199\)，得 \(\|R\|<\|M_1\|/900\)。由于 \(s-\delta>1\)，
\[
 r_{P,1}-r_{P,\infty}\le\|G_1-G_\infty\|
       <\frac{\|M_1\|^2}{810000}
       <r_{P,1}-r_{{\rm H},1}.
\]
故有严格排序
\[
 \boxed{\quad a_\infty<a_{{\rm H},1}<a_{{\rm H},\infty}<a_{\rm stab}.\quad}
 \tag{11}
\]
三窗构造的严格比较由原网格上界给出。各项只涉及相同的原协方差和固定原窗口。

## 4. 两侧带噪，实际分组仍给全前缀判别

固定 \(L\)，取互不重叠的连续 \(2L+1\) 窗块。目标 \(j\) 读 \(E_{k_j}\)，其中 \(k_j\) 为小于 \(K_j\) 的最大奇数。有限的初始小带宽块可略过。其它位置各读一次真空，块报告取这些二值结果的逻辑与。一块用 \(2L+1\) 次局域读取和一位累积报告。每位照原去相干列运行。审计只读已退位的输出，原核对的平方评分照旧。

在参考态，报告概率为 \(a_j=q_L A_{k_j}\)。仅目标翻转时为 \(b_j=q_L B_{k_j}\)。令 \(\pi_j=\prod_{i\in j+B_L}(1-p_i)\)，\(\epsilon_j=1-\pi_j\)。对 \(\lambda_j=j^{-3/4}\)，有 \(\epsilon_j=O_L(p_j)\)。带噪报告的概率 \(m_j\) 精确分解为
\[
 m_j=(1-p_j)\pi_j a_j+p_j\pi_j b_j+E_{0,j}+E_{1,j}.
\]
其中 \(E_{0,j}\) 是邻窗至少一个翻转且目标未翻转的贡献，\(E_{1,j}\) 是邻窗及目标都存在翻转的贡献。由效果为正收缩，\(0\le E_{0,j}\le(1-p_j)\epsilon_j\)，\(0\le E_{1,j}\le p_j\epsilon_j\)。于是
\[
 \Delta_j=m_j-a_j\ge p_j\pi_j b_j-(p_j+\epsilon_j)a_j,\qquad
 m_j\le a_j+C_L p_j .
\]
由于 \(A_L^\circ>T_L\)，参考项的减少不能抵消式 (8) 的正差。对充分大的 \(j\)，由式 (6) 和式 (8) 得
\[
 \frac{\Delta_j^2}{m_j}\ \ge\
 c_L\min\left\{
       \frac{p_j^2 e^{a_{{\rm H},L} k_j}}{k_j^{5/2}},
       \frac{p_j e^{-2T_L k_j}}{k_j^2}\right\}.
 \tag{12}
\]
这一步保留了正差、参考通过率 \(q_L\) 及全部邻位噪声。\(q_L\) 对固定块宽是正常数。

\(K_j=\max(1,\lfloor\xi\log(ej)\rfloor)\) 给 \(k_j=\xi\log(ej)+O(1)\)。在 \(1/(2a_{{\rm H},L})<\xi\le 1/(2a_\infty)\) 上，式 (12) 第一项的 \(j\) 幂次为 \(-3/2+\xi a_{{\rm H},L}>-1\)，第二项为 \(-3/4-2T_L\xi>-1\)，因为 \(\eta_L<1/6400\)、\(T_L<1/3000\) 及 \(a_\infty>\log3>1\)。两项的逐点最小在固定间隔的完整块上不可和。

给定原相关 Gaussian 位移，各块报告条件独立。跨块的最大相关系数有一致的有限行和，来自原位移协方差的统一谱底、指数分离块和 [Gaussian 最大相关不等式](https://fa.ewi.tudelft.nl/~veraar/research/papers/Gebelein.pdf)。该推导与 #387 相同，块内的局域效果可以为任意正收缩。对权重 \(\Delta_j/m_j\)，两模型的加权均值差为 \(S_N=\sum_{j\text{ 完整块于 }[1,N]}\Delta_j^2/m_j\)。两方差至多 \(C_L S_N\)，因为单块成功率至多 \(m_j\)，且带权的跨块协方差由最大相关行和控制。中点判别给 \(d_N\ge2(1-C_L'/S_N)_+\)。因此
\[
 \frac1{2a_{{\rm H},1}}<\xi\le\frac1{2a_\infty}
   \quad\Longrightarrow\quad d_N\longrightarrow2
   \qquad\hbox{用固定三窗组。}
 \tag{13}
\]
对任意固定 \(\xi>1/(2a_{{\rm H},\infty})\) 且 \(\xi\le1/(2a_\infty)\)，可取充分大的固定 \(L\) 使 \(a_{{\rm H},L}\xi>1/2\)，同理得满距离。连同 #387，当前证明的区分区间扩到
\[
 \boxed{\quad \frac1{2a_{{\rm H},\infty}}<\xi<\frac1{2a_\nu}
 \quad\Longrightarrow\quad d_N\longrightarrow2,\qquad
    \sum_j(1-\mathsf F_{\rm one,j})<\infty .\quad}
 \tag{14}
\]
逐窗结论沿用 #381，同一批边缘的独立乘积仍有正忠实度下界。加入原标签 \(Y\) 的联合输出由边缘化继承判别下界。

## 5. 数对角读出对照与剩余问题

给定固定真空邻域，对任意可读的目标数对角效果 \(F_j\)，其保留数态和溢出结果的总权重记作 \(t_j\)。由 #387 条件数分布的系数下界，每个可读数态及溢出结果的参照概率均至少 \(c_L K_j^{-1/2}r_{P,L}^{K_j}\)。故 \(a_j\ge c_L t_j K_j^{-1/2}r_{P,L}^{K_j}\)。在双方原噪声下，\(m_j\ge (1-p_j)\pi_j a_j\)，且 \(|m_j-a_j|\le C_L p_j\|F_j\|\)。使用 \(\|F_j\|^2\le t_j\)，得到逐块平方证据上界 \(C_L p_j^2\sqrt{K_j}\,r_{P,L}^{-K_j}\)（零效果取零）。只要 \(\xi<1/(2a_\infty)\)，该上界可和。此比较包括把式 (5) 的相干项删去后的效果。它检验同一单块预算，数对角多块的最优联合判别仍有独立的证明义务。

内部复算核查了式 (4) 的有理矩常数、式 (6) 的 Gaussian 多项式与范数、式 (7) 的符号系数，以及式 (11) 的三窗严格裕量。另在原 bump 的两个求积分辨率比较三窗与较长邻域的协方差及指数排序。解析证明覆盖同一热浴和原有限带输出。BRK 当前未提供 BL-01 的可验收契约，尚无形式验收或独立同行复核。新端点 \(1/(2a_{{\rm H},\infty})\)、任意联合测量的最优阈值、完整 Type III 浴、原 §5.4 命题 4、#162 的原未来探针及可逆交接的有限 Weyl 实现仍开放。后继可求式 (5) 在整个翻转热态中的精确指数与前因子，直接检验是否还能推进区分端。
