# BL-01｜首次超阈时间与较短的可见接续

2026-12-08（Asia/Shanghai）。接手主线 84dd4802f7ae3157d7d20749454d764c14ed707b。接续 #334，保持原 \(U(1)\) 定向回写、全 \(N=24\) 评分、固定原表和最近两位。证明在任意可见旧历史后都可以用比原完整跨度更短的接续触发超阈，并收紧首次超阈的双侧时间界。[原逐窗概率和长期复现 #334](https://github.com/paynebrian713-stack/BRK/blob/8d23a4a399136e1fa81f61efa9a04c93c5d63b38/research/bl01/u1-directional-prefix-exceedance-probability-20261208.md)

## 1. 固定协议与结论

固定 \(p=1/16,\ 0<\alpha\le1/500\)，\(D_s=\alpha\sum_{\ell=1}^s1/\ell\)，实际回写跨度为 \(M\)。原表在 评分窗 \(t\ge3\) 的条件超额平方风险为 \((\widehat f(Y_{t-2},Y_{t-1})-\mu_p(H_t))^2\)，其中 \(\mu_p(H_t)\) 是同一实际评分输出在全可见前缀 \(H_t\) 下的条件均值。令 \(E_t\) 为该超额风险大于 \(1/72900\) 的事件，\(\tau=\inf\{t\ge3:E_t\}\)。

**等待下界。** 假设 \(D_M\le3/4\)。对任意整数 \(K\ge1\) 满足 \(D_K\le1/40\)，令 \(B_K=15K/(128000000\alpha^2)\)。则 \(\tau>K\) 逐前缀成立，且对任意整数 \(n\ge3\)，
\[
 \mathbb P_p(\tau\le n)\le 2(n-2)e^{-B_K}.
 \tag{1}
\]
\(K=65536\) 对全部所述 \(\alpha\) 可用，且 \(B_K\ge1920\)。

**等待上界。** 若 \(7/20\le D_M\le3/4\)，令 \(L=\min\{s:D_s\ge7/20\}\)，因此 \(L\le M\)。对任意 \(t\ge L\) 和任何旧可见前缀 \(H_{t-L}\)，
\[
 \mathbb P_p(E_t\mid H_{t-L})\ge a_L,\qquad a_L=4(12/25)^L.
 \tag{2}
\]
于是 \(\mathbb P_p(\tau>nL)\le(1-a_L)^n\)（\(n\ge0\)）。当 \(\alpha=1/500\)，\(e^{174}\le L<e^{175}\)。在 #332 所用达到 \(D_M\ge7/10\) 的最小物理跨度中，\(e^{349}\le M<e^{350}\)。新的 \(L\) 只规定见证需要多长的可见接续，装置仍执行原物理跨度 \(M\) 的回写。[原完整跨度见证 #332](https://github.com/paynebrian713-stack/BRK/blob/f15c437d14c1a9b2ed63a42a816ff450f46cb12f/research/bl01/u1-directional-visible-prefix-span-failure-20261208.md)

## 2. 精化后验预算与首次超阈的下界

用去交错记号 \(U_i=(-1)^iY_i,\ G_i=(-1)^iW_i\)，激活位 \(Z_i\) 未读，载体 \(V_i=Z_iU_i\)，相位 \(\phi_i=-\sum_{\ell\le\min(i,M)}(\alpha/\ell)V_{i-\ell}\)。去交错保持均值间隔的绝对值与平方评分。令 \(h\) 为完整可见字串。给定字串、共同谱和除 \(Z_j\) 之外的激活位，切换 \(Z_j\) 只改变后续似然中的相位。因子 \(\ell_u(x)=1+u\psi_{24}(x)\) 的对数一、二阶导数绝对值分别至多 \(3/5,5/4\)。于是激活赔率最多提高 \(e^{(3/5)D_M}\le e^{9/20}<8/5\) 倍，得到界 \(q=8/83\) 对每个激活条件概率适用。积分掉热谱与其他激活位后仍成立。若 \(j\ge t-L\)，向下比较所需的赔率因子只涉及至多 \(L-1\) 个后继窗，因此
\[
 \mathbb P(Z_j=1\mid h)\ge \frac1{1+15e^{(3/5)D_L}}\ge\frac4{79}
 \quad\text{当 } D_L\le 44/125.
 \tag{3}
\]
这里 \(e^{(3/5)(44/125)}<5/4\)。[原有限响应的对数导数与激活赔率 #272](https://github.com/paynebrian713-stack/BRK/blob/950c65ced62e60a8af405abef60eeb6a499b16ec/research/bl01/u1-directional-full-history-risk-20261206.md#L57)

此前的单坐标相移系数现在可直接取 \(3/4\)，由 \((3/5)\sqrt{3/2}<3/4\)。用 #331 的后验比较，可见均值变化仍由各相位条件绝对均值的加权和控制。此时目标窗系数为 \(1/3\)，其余系数为 \(P_{ti}/4\)，其中 \(A\) 是非对角协方差绝对值矩阵、\(P=A(I-\tfrac52 A)^{-1}\)，且 \(\sum_{i<t}P_{ti}\le7/265\)。记权重总量上界 \(C=1/3+(1/4)(7/265)\)。沿用 #334 的零回写表误差上界 \(1/270-1/1000\)。拆成 \(\ell\le K\) 和 \(\ell>K\) 的相位贡献时，前段对均值变化的支付最多 \(CqD_K\)。若后段条件绝对相位的归一化凸组合不超过 \(1/2000\)，则
\[
 C\left(q/40+1/2000\right)<1/1000
\]
使原表在该字串通过容差。[原相移传播 #331](https://github.com/paynebrian713-stack/BRK/blob/dc7b7d07a39fe6904f3ae549532918fc39096b81/research/bl01/u1-directional-backaction-prefix-erase-20261208.md#L58) · [原表余量与载体指数矩 #334](https://github.com/paynebrian713-stack/BRK/blob/8d23a4a399136e1fa81f61efa9a04c93c5d63b38/research/bl01/u1-directional-prefix-exceedance-probability-20261208.md#L30)

对于每个后段相位，权重平方和至多 \(\alpha^2/K\)。#334 的载体指数矩界、条件 Jensen 与指数 Markov 给上述凸组合越过 \(1/2000\) 的概率至多 \(2\exp[-(15/32)(1/2000)^2K/\alpha^2]=2e^{-B_K}\)。逐窗求并得 (1)。当 \(t\le K\) 时后段为空，所以这些评分窗逐前缀通过。若物理跨度 \(M\le K\)，同一理由覆盖全部有限评分窗。\(\sum_{\ell=1}^{65536}1/\ell\le1+16\log 2<1+16(7/10)\)，乘 \(\alpha\le1/500\) 得 \(D_{65536}<1/40\)，代入给出 \(B_K\ge1920\)。

同时，对每条字串的零回写均值，用全部似然的删除估计得 \(|\mu_0(h)|\le(1/4)(7/265)=7/1060\)。所以 \(|\mu_p(h)|\le7/1060+CqD_M<1/25\)，其中 \(\mu\) 可统一在原符号或去交错符号下取绝对值。每个下一可见符号的概率因此至少 \(12/25\)，这个下界也适用于前三次读出。[去掉前缀似然的原目标边缘比较 #332](https://github.com/paynebrian713-stack/BRK/blob/f15c437d14c1a9b2ed63a42a816ff450f46cb12f/research/bl01/u1-directional-visible-prefix-span-failure-20261208.md#L38)

## 3. 两条接续对旧载体后验的影响

固定 \(t\ge L\)，取前缀中的旧区 \(O=\{0,\ldots,t-L-1\}\) 与接续区 \(J=\{t-L,\ldots,t-1\}\)。考虑任意两条在 \(O\) 取相同可见字串的全前缀。它们对 \((G_{0:t},V_{0:t-1})\) 给出两个不同后验。以下比较旧区在**两份实际后验之间**的差异，保留先前已经写入浴的影响。

取最小化各坐标绝对距离总和的耦合，记热谱与载体坐标的期望绝对差为 \(d_G,d_V\)。耦合存在，因为有限后验有有限一阶矩。载体在 \(t\) 补零。记 \(\mathsf H\) 为系数 \(\alpha/\ell\)（\(1\le\ell\le M\)）的严格因果卷积矩阵，\(\|\mathsf H\|_{2\to2}\le D_M\)。令 \(B=A(I-A)^{-1}\)。固定两边其他坐标，重耦合单坐标的条件律，由最小性及 #272 的单坐标比较得
\[
 \begin{aligned}
 d_G &\le\tfrac32 B d_G+\tfrac34\mathsf H d_V+\tfrac32\mathbf1_J,\\
 d_V(i)&\le 2q &&(i\in J),\\
 d_V(i)&\le q\left[\tfrac54\,\big(\mathsf H^\top d_G+
                 \mathsf H^\top\mathsf H d_V\big)_i
                 +\tfrac65(\mathsf H^\top\mathbf1_J)_i\right] &&(i\in O).
 \end{aligned}
 \tag{4}
\]
第一行在不一样的可见符号处用删除并加入因子，费用 \(2(3/4)\)。第三行中 \(i\) 的载体支持在两边相同，可写成激活的 log-odds。后继窗比较一项形如 \(\log\ell_y(x-\delta)-\log\ell_y(x)\)，\(|\delta|=\alpha/(j-i)\)。由二阶界，改变 \(x\) 的系数至多 \((5/4)|\delta|\)。后继的可见符号 \(y\) 改变时该项再相差至多 \((6/5)|\delta|\)。从 log-odds 传到激活概率的导数在两端之间至多 \(q\)。这给出第三行并解释较旧载体如何受到新读出的反向取证。[原混合坐标比较 #272](https://github.com/paynebrian713-stack/BRK/blob/950c65ced62e60a8af405abef60eeb6a499b16ec/research/bl01/u1-directional-full-history-risk-20261206.md#L67) · [局部条件律比较背景](https://arxiv.org/abs/1308.4117)

将 (4) 取 \(\ell^2\) 范数。原 \(\|A\|_{2\to2}\le7/150\)，因此热谱解算子的范数至多 \(r=286/265\)。令 \(D=3/4,\ x_O=\|(d_V)_O\|_2/\sqrt L,\ x_G=\|d_G\|_2/\sqrt L\)，则
\[
 \begin{aligned}
 x_G&\le r[\tfrac34 D(2q+x_O)+\tfrac32],\\
 x_O&\le q[\tfrac54 Dx_G+\tfrac54D^2(2q+x_O)+\tfrac65D].
 \end{aligned}
\]
代入后 \(x_O\le a x_O+b\)，其中
\[
 a=q[\tfrac54 Dr\,\tfrac34 D+\tfrac54 D^2],\qquad
 b=2qa+q[\tfrac54 Dr\,\tfrac32+\tfrac65D].
\]
有 \(a<1,\ b/(1-a)<3/10\)。令 \(R^\pm\) 表示两种前缀在目标窗、从旧区留下的实际相位。旧区目标权重满足 \(\sum_{\ell>L}(\alpha/\ell)^2\le\alpha^2/L\)，从而
\[
 \mathbb E|R^+-R^-|\le(\alpha/\sqrt L)\,\|(d_V)_O\|_2<3\alpha/10.
 \tag{5}
\]
这条比较控制的是两个真实后验中的旧相移差，允许每条历史里的旧相移本身很大。

## 4. 较短接续触发超阈

仍固定旧字串 \(H_{t-L}\)。任选四种最近两位格中的一格，构造 \(h^\sigma\) 对 \(\sigma=\pm1\)。在接续区除最后两位外，令可见去交错符号全为 \(-\sigma\)，两条接续最后两位相同。评分相位可以写为
\[
 \phi_t^\sigma=R^\sigma+\sigma S^\sigma+u^\sigma,
 \qquad S^\sigma=\sum_{\ell=3}^{L}(\alpha/\ell)Z_{t-\ell},
 \quad |u^\sigma|\le\alpha Z_{t-1}+(\alpha/2)Z_{t-2}.
\]
由 \(L\) 的最小性，\(7/20\le D_L\le44/125\)。由 (3)，\(\mathbb E[S^\sigma\mid h^\sigma]\ge(4/79)(D_L-3\alpha/2)\)。最后两位产生的绝对相位期望至多 \((3\alpha/2)q\)。

给定完整可见字串 \(h\) 和所有前缀载体，记 \(F(s)\) 为固定其热谱后验后评价的目标响应 \(\mathbb E[\psi_{24}(G_t+s)\mid h,V]\)。其目标边缘离 \(N(0,1)\) 的 \(W_1\) 距离至多 \(21/1060\)，且 \(F\) 的 Lipschitz 常数至多 \(1/3\)，由目标坐标的条件高斯平滑得到。记 \(c=e^{-1/2}/2\)。理想正弦两移相之差对 \(G_t\) 的 Lipschitz 常数至多两移相差的一半。所以对 \(S\ge0\) 及任意 \(R,\sigma=\pm1\)，
\[
 \sigma[F(R+\sigma S)-F(R)]
 \ge\frac{29}{100}S-\frac{31}{200}S(|R|+S)^2-2\epsilon_{24}.
 \tag{6}
\]
这里 \(\int_R^{R+\sigma S}\cos v\,dv\) 用 \(\cos v\ge1-v^2/2\) 估计，\(c-21/2120>29/100,\ c<31/100\)，\(\epsilon_{24}=1/(3\cdot2^{49})\)。[原目标高斯边缘和有限响应误差](https://github.com/paynebrian713-stack/BRK/blob/f15c437d14c1a9b2ed63a42a816ff450f46cb12f/research/bl01/u1-directional-visible-prefix-span-failure-20261208.md#L38)

给定任意可见字串，每处激活位在给定其余位与热谱时的激活概率至多 \(q\)。依次取条件期望，任意 \(k\) 个不同激活位的联合矩至多 \(q^k\)。故对 \(T=\sum_{\ell\le\min(t,M)}(\alpha/\ell)Z_{t-\ell}\)，展开三次幂得
\[
 \mathbb E[T^3\mid h]\le (qD)^3+6q^2D\alpha^2+2q\alpha^3,
 \qquad D=3/4.
 \tag{7}
\]
用了 \(\sum_\ell(\alpha/\ell)^2\le2\alpha^2,\ \sum_\ell(\alpha/\ell)^3\le2\alpha^3\)。在 (6) 中 \(S(|R|+S)^2\le T^3\)，于是三次项按实际后验支付。最后两位的相位附项用 \(\|\psi'_{24}\|_\infty\le1/2\) 支付。

还需比较两边的 \(F^+(R^+)\) 与 \(F^-(R^-)\)。取 (4) 的耦合，由 \(F^+\) 的 Lipschitz 界及 (5)，两种旧相位的改变成本至多 \(\alpha/10\)。再在共同相位 \(R^-\) 上比较两边热谱后验。固定两边载体，过去因子的移相成本是 \((1/4)\sum_{i<t}P_{ti}|\phi_i^+-\phi_i^-|\)。符号差只发生在最近两位之前，其删加费用至多 \(1/1900\)，为原 \(1/3800\) 尾项的两倍。用两边各自的后验激活上界，得到
\[
 \big|\mathbb E[F^+(R^+)-F^-(R^-)]\big|
 \le\frac{\alpha}{10}+\frac7{530}qD+\frac1{1900}.
 \tag{8}
\]
该比较允许 \(R^-\) 随载体变化，目标平滑估计对共同评分相移统一。[原尾项与条件风险判据 #327](https://github.com/paynebrian713-stack/BRK/blob/63f3f243b291e7afa9d0d59e4fd6113c2ea4fb49/research/bl01/bl01-causal-erase-certificate-20261208.md#L40)

把两边 (6) 的有向变化相加，扣去 (7)、(8) 以及最后两位费用，实际预测均值间隔下界为
\[
 \frac{58}{100}\frac4{79}(D_L-\tfrac32\alpha)
 -\frac{31}{100}\big[(qD)^3+6q^2D\alpha^2+2q\alpha^3\big]
 -\tfrac32 q\alpha-\frac{\alpha}{10}-\frac7{530}qD-\frac1{1900}
 -4\epsilon_{24}
 >\frac1{125}.
\]
最后一个严格不等式用 \(D_L\ge7/20,\ \alpha\le1/500,\ q=8/83,\ D=3/4\)。两条字串最近两位相同，故任何只用这两位的同一时刻报告在其中至少一条上的条件超额风险大于 \(1/62500\)。每条指定接续在给定旧字串后至少有 \((12/25)^L\) 的概率。四个后缀格各给一条互斥的超阈接续，得 (2)。

## 5. 等待时间、资源和复核

对块末时刻 \(L,2L,\ldots\) 逐块应用 (2) 与条件期望的塔式性质，给出等待上界，适用于原普通启动的同一顺序律。对生存概率求和，(1)、(2) 特别给出
\[
 \frac{e^{B_K}}8-\frac12\ \le\ \mathbb E_p\tau\ \le\ \frac{L}{a_L}.
\]
取 \(K(\alpha)=\max\{s:D_s\le1/40\}\) 及最小接续长 \(L(\alpha)\)。对任意随 \(\alpha\) 变化的实际有限跨度，假定 \(7/20\le D_M\le3/4\)，则
\[
 \frac1{40}\le\liminf_{\alpha\downarrow0}\alpha\log\log\mathbb E_p\tau
 \le\limsup_{\alpha\downarrow0}\alpha\log\log\mathbb E_p\tau\le\frac7{20}.
\]
两边来自调和和的积分界 \(\log K=1/(40\alpha)+O(1)\)、\(\log L=7/(20\alpha)+O(1)\)。这些常数给双指数的等待尺度，精确等待分布仍待研究。

\(K,L\) 均为证明参数。实际协议按原时序使用两位持久记录与每窗当场弃置的一枚回写辅助位，脉冲依旧作用到给定物理跨度 \(M\)。\(\tau\) 按全可见历史下的条件风险定义，装置继续使用原两位表。

原标量协方差包围为解析输入。精确有理复核给 \(b/(1-a)<0.292543\)、接续均值间隔下界 \(>0.008102986\) 及 \(B_{65536}\ge1920\)。另用六窗有理响应替身枚举 64 条可见字串，核对旧相位分解及三次矩预算。实际仪器结论由解析证明给出。BRK 未返回本任务的可读验收记录，独立形式验收和实测待做。下一项可检验 \(1/40\) 与 \(7/20\) 之间的指数缺口来自原表余量还是接续形状，原 §5.4 义务保留。
