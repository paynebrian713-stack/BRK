# BL-01｜旧相位的周期回绕与逐窗恢复

2026-12-06（Asia/Shanghai），接手主线基准 85ac862bb0d20d3ee1a27e8913fb66b1efb3a123。承接 PR #260。在原同一浴历史上，把旧相移拆成相位主值和整数周数。得到可直接接回原固定报告表的逐窗判据，并证明有限扰动回到原周数与净跨过一圈具有不同的恢复尺度。[旧相移浓缩、有限时域和逐窗余项](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md)

## 1. 原协议与记号

沿用零荷 \(U(1)\) 热浴、\(\beta=2\pi,\nu=1/2,N=24\) 和原每窗等概率 \(p>0\) 的定向 Weyl 脉冲，位移参数 \(\alpha>0\) 固定，物理截断 \(M\ge1\) 有限。去交错后 \(L_j=Z_jY'_j\)，其中 \(Z_j\) 为独立 Bernoulli\((p)\) 激活位，\(Y'_j\) 按均值 \(\psi(W_j+h_j)\) 读出，\(\psi=\psi_{24}\) 以 \(2\pi\) 为周期。所有历史从同一热态开始，沿原仪器的实际条件演化。负指标延拓为零。

取原证明中拆分相移的长滞后 \(K\ge1\)，令 \(A_M(z)=\sum_{1\le\ell\le M}z^\ell/\ell\)，\(A_{\rm old}(z)=\sum_{K<\ell\le M}z^\ell/\ell\)，\(A_{\rm rec}=A_M-A_{\rm old}\)。和项 \(x_i=-\alpha(A_{\rm old}*L)_i\) 为旧相移，\(r_i=-\alpha(A_{\rm rec}*L)_i\)，\(h_i=x_i+r_i\)。令 \(c=\mathbb E\psi'(W_i)>1/4,\ \gamma=\alpha p c\)，并使用

\[
 \gamma\le1/120,\qquad \gamma\mathcal H_K\le1/60,\qquad
 \mathcal H_K=\sum_{\ell=1}^K\ell^{-1}.
\]

本文的归一化核及其逆为

\[
 q(z)=\frac{\gamma A_{\rm old}(z)}{1+\gamma A_{\rm old}(z)},\quad
 S(z)=1-q(z)=(1+\gamma A_{\rm old}(z))^{-1}.
\]

记系数为 \(q_\ell\)，\(q_0=0\)；\(\lambda_M=S(1)=[1+\gamma\sum_{K<\ell\le M}\ell^{-1}]^{-1}\)，\(\tau_M(D)=\sum_{\ell>D}|q_\ell|\)。把 \(x_i\) 写为

\[
 x_i=v_i+2\pi n_i,\qquad n_i=\left\lfloor\frac{x_i+\pi}{2\pi}\right\rfloor,\qquad
 v_i\in[-\pi,\pi),\qquad \Delta n_i=n_i-n_{i-1}.
\]

风险使用 \(\sin^2 x_i=\sin^2 v_i\)。\(K,v_i,n_i\) 都是分析变量。原固定表从当前两位取值，名义均方标定误差至多 \(H/32\)，其中 \(H>0\) 为原无脉冲理想律中两位相对最新一位的增益。每窗资源沿用原局域测量 \(\pi/12\) 的范数作用量与单个可弃辅助位的原脉冲 \(\arcsin\sqrt p\)。[原装置和因果律](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L5-L53) · [原局域控制范围与资源](https://github.com/paynebrian713-stack/BRK/blob/2c3a6fb34a63e55b7e7d2bda8292bf5b39a839d2/research/bl01/u1-directional-scheduled-positive-strength-20261205.md#L63-L73)

## 2. 旧滞后核的系数和绝对尾

对所有有限 \(M\) 及 \(D\ge0\)，存在绝对常数 \(C\)，使

\[
 |q_\ell|\le\frac C\ell\quad(\ell\ge1),\qquad
 \tau_M(D)\le\frac C{1+\gamma\log(1+D)}.                                    \tag{1}
\]

当 \(M\le K\) 时两式直接成立。对第一式，\(A'_{\rm old}(z)=(z^K-z^M)/(1-z)\)，故在单位圆 \(|A'_{\rm old}(e^{it})|\le C\min(M,|t|^{-1})\)。对 \(U=\min(M,\lfloor1/|t|\rfloor)\)，把余弦级数拆成 \(K<\ell\le U\) 和剩余段。前者余弦至少 \(1/2\)，后者由 Abel 求和支付至多 \(\pi\)。若 \(U\le K\)，在出现非空剩余段时其首项满足同一个 Abel 界。因此 \(\Re A_{\rm old}\ge(\mathcal H_U-\mathcal H_K)_+/2-\pi\)，其中 \(\mathcal H_0=0\)。从 \(\mathcal H_U-\mathcal H_K\ge\log((U+1)/(K+1))\) 在 \(U>K\) 时成立，及 \(1-\pi\gamma\ge1/2\)，得到

\[
 |1+\gamma A_{\rm old}(e^{it})|
 \ge\tfrac12[1+\gamma\log_+((U+1)/(K+1))].
\]

这里 \(\log_+(z)=\max(0,\log z)\) 对 \(z>0\)。用 \(\ell|q_\ell|\le (2\pi)^{-1}\int|q'(e^{it})|\,dt\)，并用 \(q'=\gamma A'_{\rm old}/(1+\gamma A_{\rm old})^2\)。对正角度，从 \(0\) 到 \(1/M\) 的积分至多 \(C\gamma\)。从 \(1/M\) 到 \(1/(K+1)\) 支付
\(\displaystyle C\gamma\int\frac{dt}{t[1+\gamma\log(1/((K+1)t))]^2}\le C\)；
余下至多 \(C\gamma\log(\pi(K+1))\le C\)。已用到 \(M\ge K+1\) 和 \(\gamma\log(K+1)\le\gamma\mathcal H_K\)。

对第二式，先考察全核 \(q_M^{\rm full}=\gamma A_M/(1+\gamma A_M)\)，\(S_M^{\rm full}=1-q_M^{\rm full}\)。PR #256 给出无限全核的非负系数和尾量 \(F(D)\le C/[1+\gamma\log(1+D)]\)，固定 \(\gamma\) 时 \(F(D)\sim1/(\gamma\log D)\)。满截断前 \(M\) 系数一致。截断外，PR #256 在半径 \(R=1+1/M\) 上的加权 \(\ell^2\) 估计给出两个界。对 \(D\ge M\)，\(\sum_{\ell>D}|q_M^{\rm full}(\ell)|\le C\gamma e^{-D/(2M)}\)；取 \(D=M\) 另有细化界 \(C\gamma[(1+\gamma\log M)^{-2}+M^{-1/4}]\)。前者由 \(\sum_{\ell>D}(R^\ell-1)^{-2}\le C M e^{-D/M}\) 和加权系数的 Cauchy–Schwarz 得到。分 \(M\ge D\)、\(\sqrt D\le M<D\)、\(M<\sqrt D\)，可将全核绝对尾统一界在 \(C/[1+\gamma\log(1+D)]\) 内。[全核的正系数、尾量和扩圈估计](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L24-L83)

再用 \(S=S_M^{\rm full}*V\)，其中 \(B=\gamma A_{\rm rec}*S_M^{\rm full}\)，\(V=\sum_{r\ge0}B^{*r}\)。由原全核绝对和，\(\|S_M^{\rm full}\|_1\le5/2,\ \|B\|_1\le1/24\)。当 \(D\ge4(K+1)^2\) 且 \(1\le r\le\sqrt D\)，卷积项的绝对尾至多

\[
 \big\|\mathbf1_{\ell>D}B^{*r}\big\|_1
 \le r\|B\|_1^{r-1}\big\|\mathbf1_{\ell>D/r}B\big\|_1
 \le \frac{C r\|B\|_1^{r-1}}{1+\gamma\log(1+D)}.
\]

第一界因为超过 \(D\) 的滞后总和中至少一个超过 \(D/r\)。第二界把至多 \(K\) 的平移从 \(D/r\) 中扣掉，留下至少 \(\sqrt D/2\)，再应用全核绝对尾。\(r>\sqrt D\) 由几何级数支付。\(D<4(K+1)^2\) 时分母有绝对上界，直接用 \(\|V\|_1\)。这样 \(V\) 有同阶绝对尾，与 \(S_M^{\rm full}\) 卷积时分别支付两个超过 \(D/2\) 的尾，得到 (1)。

同一扩圈法直接用于旧核，还给出固定有限 \(M\) 时的 \(\tau_M(D)\le C\gamma e^{-D/(2M)}\) 对 \(D\ge M\)。在 \(R=1+1/M\) 上，\(A_{\rm old}(R e^{it})-A_{\rm old}(e^{it})\) 的系数绝对值至多 \(e/M\)，总和至多 \(e\)，其圆周 \(L^2\) 范数至多 \(e/\sqrt M\)。两个分母的实部都至少 \(1-\gamma(\pi+e)>1/2\)。用分式差和 Parseval 得 \(\big(\sum_{\ell\ge1}|(R^\ell-1)q_\ell|^2\big)^{1/2}\le4\gamma e/\sqrt M\)，再按上面的几何尾求和即可。

## 3. 阶跃响应的精确长期尺度

定义整数周数的阶跃响应

\[
 \sigma_M(D)=1-\sum_{\ell=1}^D q_\ell
            =\lambda_M+\sum_{\ell>D}q_\ell .
\]

因此对任意有限 \(M\)，\(|\sigma_M(D)-\lambda_M|\le\tau_M(D)\)，常值残留 \(\lambda_M\) 明确依赖截断。固定 \(K,\gamma\) 并仅对核取 \(M=\infty\)，则

\[
 \sigma_\infty(D)\sim\frac1{\gamma\log D}\quad(D\to\infty).                 \tag{2}
\]

证明使用上一节的卷积，但保留符号。无限全核的阶跃响应正是其正系数尾 \(F(D)\)，\(\sum V_\ell=1\)，因为 \(S_\infty^{\rm full}(1)=0\) 且近段为有限多项式。令 \(\widetilde B=\gamma A_{\rm rec}*|S_\infty^{\rm full}|\)，\(\widetilde V=\sum_{r\ge0}\widetilde B^{*r}\)，绝对值逐系数支配。对 \(K\ge1\)，\(\widetilde B\) 的总质量 \(b=2\gamma\mathcal H_K\in(0,1)\)，归一化后尾量 \(\overline F(D)\sim1/(2\gamma\log D)\)。固定 \(r\) 个独立取值的和超过 \(D\) 的概率，界在 \(1-(1-\overline F(D))^r\) 与 \(r\overline F(D/r)\) 之间，因此渐近为 \(r\overline F(D)\)。和 \(r\) 时，\(r\le\sqrt D\) 可用 \(C r b^r/\log D\) 支配，较大的 \(r\) 贡献为几何尾。故 \(\sum_{\ell>D}\widetilde V_\ell\sim b\overline F(D)/(1-b)^2\)，进而 \(\sum_{D/2<\ell\le D}|V_\ell|=o(1/\log D)\)。在 \(\sigma_\infty(D)=(V*F)_D\) 中，\(\ell\le D/2\) 的因子 \(F(D-\ell)\) 一致渐近于 \(F(D)\)，其余由刚才的区间尾支付，完成证明。

在 \(D\le M\) 时，有限与无限旧核的系数直到 \(D\) 都相等，所以 (2) 也给每个等待长度 \(D\) 上取任意有限 \(M\ge D\) 的同一个阶跃值。这是滤波响应的锐阶，物理始终使用有限 \(M\)。

## 4. 实际主值方程和逐窗风险充分条件

令 \(\mu_j=\mathbb E[W_j\mid W_{<j}]\)，\(\sigma_j^2=1-\operatorname{Var}(\mu_j)\)，\(F_{\sigma_j}(y)=\mathbb E\psi(y+\sigma_jG)\)。这里 \(\sigma_j\) 是热谱条件标准差，\(\sigma_M(D)\) 是上节阶跃响应。保留 PR #260 中的创新 \(\xi_j=L_j-pF_{\sigma_j}(\mu_j+h_j)\) 与 \(b_j=F_{\sigma_j}(\mu_j)\)。周期性给

\[
 \eta_j^\circ=F_{\sigma_j}(\mu_j+v_j+r_j)-F_{\sigma_j}(\mu_j+v_j),\qquad
 e_j^\circ=F_{\sigma_j}(\mu_j+v_j)-b_j-cv_j .
\]

由 \(L=\xi+p(b+c v+\eta^\circ+e^\circ)\) 和 \(x=-\alpha A_{\rm old}*L\) 得到准确方程，\(k=q/\gamma\)，

\[
 v=-\alpha k*(\xi+p b+p\eta^\circ+p e^\circ)-2\pi S*n,\qquad
 (S*n)_i=\sum_{j\le i}\sigma_M(i-j)\Delta n_j .                            \tag{3}
\]

例如 \(\sum_{j\le i}\sigma_M(i-j)\Delta n_j\) 来自 \(n\) 是增量与单位阶跃的卷积。另一有用形式为

\[
 (S*n)_i=\lambda_M n_i+\sum_{\ell\ge1}q_\ell(n_i-n_{i-\ell}).               \tag{4}
\]

现在 \(|e_j^\circ|\le B_e:=2\nu+c\pi\)。在 \(|v_j|\le d\le1/4\) 上，PR #260 的三次余项公式原样适用，只将 \(x_j\) 换为 \(v_j\)。用 \(e^{>} = e^\circ\mathbf1_{\{|v|>d\}}\) 表示另一部分。取 PR #260 的小强度和长 \(K\)，包括 \(\alpha p\mathcal H_K\le d/64\)。它的四个集中事件在单个任意窗 \(i\) 的例外率至多 \(6e^{-c_0K}\)。创新与未移相热谱保持原定义，并且 \(|\eta_j^\circ|\le\nu\alpha(A_{\rm rec}*Z)_j\)，足以复用这四项界。它们支付 (3) 的其余部分至多 \(5d/8\)，其中小主值余项至多 \(d/4\)。于是对每个有限实际前缀中的窗 \(i\) 有

\[
 \mathbb P(|v_i|>d)\le 6e^{-c_0K}
 +\mathbb P\left(\left|c^{-1}(q*e^{>})_i+2\pi(S*n)_i\right|>3d/8\right).
                                                                            \tag{5}
\]

它把历史影响归到有界的主值余项和保留符号的整数周数卷积，两者可以联合估计。[四项集中与旧余项预算](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L51-L115)

设 \(D\ge1\)，在 \(i\) 前连续 \(D\) 个窗都有 \(|v|\le d\)，且所有此前 \(|n_j|\le B_0\)。取 \(K\) 足够大使 \(2\alpha/(K+1)\le d\)。谐和系数差的绝对和给 \(|x_{j+1}-x_j|\le2\alpha/(K+1)\)，所以这个小主值窗段的周数相同，并且 \(n_i=m=n_{i-1}\)。由 (4) 和 (1)，(5) 中未知驱动的绝对值至多

\[
 2\pi\lambda_M|m|+(B_e/c+4\pi B_0)\tau_M(D).                             \tag{6}
\]

若这段历史条件与 (6) 不超过 \(3d/8\) 的条件合称 \(\mathcal E_i\)，则
\(\mathbb P(|v_i|>d)\le6e^{-c_0K}+\mathbb P(\mathcal E_i^{\rm c})\)。
例如先使 \(2\pi\lambda_M|m|\le d/8\)，再取 \(1+\gamma\log(1+D)\ge 4C(B_e/c+4\pi B_0)/d\)，就足以支付 (6)。在原周数 \(m=0\) 时，这个等待长度对全部有限截断统一。

为接回原固定表，令 \(u_{\rm safe}>0\) 为 PR #259 的阈值，和 PR #260 一样取 \(d=\min(1/4,\sqrt{u_{\rm safe}}/4)\)；同时取 \(p\) 使 \(6e^{-c_0K}\le d^2/2\)。在评分窗的锚点 \(s=i-3\)，若 \(\mathbb P(\mathcal E_s^{\rm c})\le d^2/2\)，则 \(\mathbb E\sin^2x_s\le2d^2\)。把长 \(K\) 旧相移换成四窗耦合用的短滞后旧相位 \(\Theta_s\)，仍支付 PR #260 的 \(\|\Theta_s-x_s\|_2\le9d/64\)。这样 \(\mathbb E\sin^2\Theta_s\le(\sqrt2d+9d/64)^2<u_{\rm safe}\)。在原短滞后误差 \(\varepsilon\le H/128\) 下，该评分窗在同一实际律上的两条平方风险改善都至少为 \(H/2\)。这个判据可以在任意轮数的前缀使用，所需概率估计只绑定到评分锚点。[原固定表的风险阈值](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L145-L163) · [长短滞后之间的真实相位桥](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L100-L130)

对任意固定锚点 \(t\)，若 \(\mathcal E_t\) 成立且从 \(t\) 到 \(t+L\) 的四项集中事件逐窗成立，则由上述确定性界归纳可得这一整段 \(|v_j|\le d\)，周数始终是 \(n_{t-1}\)，于是每一步的最近 \(D\) 窗条件持续成立。因此

\[
 \mathbb P\!\left(\max_{t\le j\le t+L}|v_j|>d\right)
 \le \mathbb P(\mathcal E_t^{\rm c})+6(L+1)e^{-c_0K}.
\]

若右端至多 \(d^2\)，这一整段评分锚点都享有原两项 \(H/2\) 保证。由此可在任意固定锚点重新接续一个有限时域的风险证明，历史进入条件由 \(\mathcal E_t\) 给定，原浴和仪器连续运行。

## 5. 有限扰动和净绕圈

对已知的一段长度 \(L\) 的扰动，考察它对右侧卷积的贡献，目标隔该段至少 \(D+1\) 窗。若主值余项的变动及周数的变动都只支撑在这段上，并分别界在 \(B_1,B_0\)，则由 (1) 得

\[
 \left|c^{-1}(q*\delta e^{>})_i+2\pi(S*\delta n)_i\right|
 \le C (B_1/c+2\pi B_0)\frac{L}{D+1}.
\]

因为在目标窗 \(\delta n_i=0\)，旧周数变动经 \(-q\) 进入。这个有限段比较可以用于返回原周数的扰动，无需保留整段逐时记录来界其剩余贡献。

若周数有一个在 \(\tau\) 时发生的单位净变化，并把这一变化的阶跃贡献单独提出，则它在 \(\tau+D\) 的输入绝对值恰为 \(2\pi|\sigma_M(D)|\)。有限截断的长期常值为 \(2\pi\lambda_M\)。在 \(M\ge D\) 时，随着 \(D\) 增大，(2) 给 \(2\pi/(\gamma\log D)\) 的锐阶。这个精确响应解释为何用绝对绕圈次数的期望直接对所有历史求和会留下发散尾。对真实过程的全轮估计还需支付正负变化的相关性，或证明 (6) 所需的逐窗历史概率。阶跃响应是对源项的结论，真实轨道怎样进入和离开该源项的情形由 (3) 联结。

## 6. 证据和接续

本轮给出旧核绝对尾和绕圈阶跃锐阶的解析证明，及同一实际律上的逐窗风险充分条件。有限有理复算覆盖 65 组截断核的前 64 阶和 11310 个阶跃或有限段卷积恒等式。另取周期为 2 的奇三角读出，主值 \(w\in[-1,1)\) 上的响应为 \(\operatorname{sgn}(w)\min(|w|,1-|w|)/2\)，驱动为 \(W_j=S_j+S_{j-1}/4\)，其中独立对称 \(S_j=\pm1/4,\ S_{-1}=0\)。取 \(\alpha=4,p=1/256,c=1/2\)，在 \((K,M)=(1,2),(1,3),(2,4)\) 各枚举五窗。复算 14043 个前缀恒等式，其中 8064 个前缀出现非零周数变化，完成分支共 98304 条。原浴的恢复尺度及风险桥由上述解析证明给出。BRK 本轮未返回 BL-01 契约与证明前沿。独立形式验收、装置实验与完整文献比较待完成。

下一项是沿真实递推估计 (4) 的有符号绕圈差和近期主值越界占用，检验是否能对全部有限评分轮与截断支付 (5) 的概率预算。原固定强度的全轮双比较、原 §5.4、双方实际截断间的概率律收敛及一般非交换评分仍有独立证明义务。
