# BL-01｜两位擦除的超阈概率与长期复现

2026-12-08（Asia/Shanghai）。接手主线 b7ef0428fdeab01a6945c2ccad91c460dd3c6e9a。接续 #332，把实际可见前缀上的反例接到同一协议的超阈概率。固定最近两位、原 \(N=24\) 评分探针和 \(1/72900\) 的条件超额平方风险容差，证明逐窗概率上界、任意旧前缀后的条件下界，以及由此产生的有限时域和无限滚动结论。[长跨度的可见前缀见证 #332](https://github.com/paynebrian713-stack/BRK/blob/f15c437d14c1a9b2ed63a42a816ff450f46cb12f/research/bl01/u1-directional-visible-prefix-span-failure-20261208.md)

## 1. 固定协议与结论

沿用原零荷 \(U(1)\) 热浴、\(\beta=2\pi,\nu=1/2\)，全部窗口固定 \(N=24\)。定向 Weyl 位移 \(d_\ell=\alpha(-1)^{\ell-1}/\ell\) 截到 \(1\le\ell\le M\)，每窗回写概率 \(p=1/16\)。固定 \(0<\alpha\le1/500\)，令 \(D_M=\alpha\sum_{\ell\le M}1/\ell\)。评分窗 \(t\ge3\) 的可见前缀为 \(H_t=(Y_0,\ldots,Y_{t-1})\)。记实际条件均值 \(\mu_p(H_t)=\mathbb E_p[Y_t\mid H_t]\)，沿用原四项报告 \(\widehat f(Y_{t-2},Y_{t-1})\)。定义超阈事件
\[
 E_t=\left\{\big(\widehat f(Y_{t-2},Y_{t-1})-\mu_p(H_t)\big)^2>1/72900\right\}.
\]
平方损失的正交分解使括号平方恰为同一实际评分、同一前缀下相对全史最优报告的条件超额风险。[原表与风险口径 #327](https://github.com/paynebrian713-stack/BRK/blob/63f3f243b291e7afa9d0d59e4fd6113c2ea4fb49/research/bl01/bl01-causal-erase-certificate-20261208.md)

**上界。** 当 \(D_M\le3/4\)，任取整数 \(K\ge1\) 满足 \(\alpha\sum_{\ell=1}^K1/\ell\le11/1000\)。对每个有限评分窗 \(t\ge3\)，有
\[
 \mathbb P_p(E_t)\le
 2\exp\left(-\frac{135K}{128000000\,\alpha^2}\right).
 \tag{1}
\]
\(K=128\) 对整个参数范围可用，因此逐窗概率至多 \(2e^{-135/4}<10^{-14}\)。任何预先指定的 \(n\) 个评分窗中至少一次超阈的概率至多 (1) 右侧乘 \(n\)。

**下界。** 当 \(7/10\le D_M\le3/4\)，每个 \(t\ge M\) 及每条实际可见旧前缀 \(H_{t-M}=h_0\) 都满足
\[
 \mathbb P_p(E_t\mid H_{t-M}=h_0)\ge 4^{\,1-M}.
 \tag{2}
\]
在固定有限 \(M\) 的一致无限顺序律下，事件 \(E_{jM}\) 几乎必然发生无穷多次。两个估计使用同一原表和原可见历史。比较的是条件超额风险超过阈值的概率。

## 2. 原表的零回写余量

令 \(\mu_0(h)\) 为在相同可见字串上评价的无回写均值函数，供证明估计使用。以 \(r_k\) 记原无回写 \(N=24\) 输出的滞后 \(k\) 二点矩。原标量包围给 \(|C(2)|>3/2000,\ v<7/50\)，故热谱的一步相关 \(|\rho_1|>3/280\)，并仍有 \(|\rho_j|\le(1/50)(1/7)^{j-1}\)。实际有限响应的二点矩离 \((4e)^{-1}\sinh\rho_k\) 至多 \(\epsilon_{24}=1/(3\cdot2^{49})\)。因此
\[
 r_1<r_2<0,\qquad
 1/1050<|r_1|\le1/440,\qquad |r_2|\le1/3000.
\]
这里 \(|r_1|>3/3080-\epsilon_{24}>1/1050\) 用到 \(e<11/4\)。符号、上界和零回写删旧误差 \(1/3800\) 沿用 #327 的全 \(24\) 阶情形。[带保护的原标量协方差包围 #180](https://github.com/paynebrian713-stack/BRK/blob/977937dbfe1ddd7a1f5027ba88890989172026f4/research/bl01/u1-independent-score-20261202.md#L53) · [名义均值及删旧项](https://github.com/paynebrian713-stack/BRK/blob/63f3f243b291e7afa9d0d59e4fd6113c2ea4fb49/research/bl01/bl01-causal-erase-certificate-20261208.md#L40)

零回写时最近两位 \((b,c)\) 的均值为 \((r_2b+r_1c)/(1+r_1bc)\)。它与原表逐格同号。同号位格的均值绝对值在 \([1/1050,(1/440+1/3000)/(1-1/440)]\) 内，异号位格在 \([(1/1050-1/3000)/(1+1/440),1/440]\) 内。两类区间上端各低于原表对应绝对值 \(1735/524288,\ 647/262144\)。所以比较零回写全史均值与原表时，可用有理式
\[
 \begin{split}
 |\mu_0(h)-\widehat f(b,c)|\le\frac1{3800}+
 \max\left\{\frac{1735}{524288}-\frac1{1050},
    \frac{647}{262144}-\frac{1/1050-1/3000}{1+1/440}\right\}
 <\frac1{270}-\frac1{1000}.
 \end{split}
 \tag{3}
\]
此界对任意有限 \(t\) 的每条字串成立。\(1/1000\) 留给实际回写引起的条件均值变化。

## 3. 实际载体的加权集中

在去交错记号中 \(U_i=(-1)^iY_i,\ G_i=(-1)^iW_i\)，令 \(L_i=Z_iU_i\)，其中 \(Z_i\) 表示每窗回写的独立未读分支，产生该分支的辅助位在当窗弃置。相位 \(\phi_i=-\sum_{\ell=1}^{\min(i,M)}(\alpha/\ell)L_{i-\ell}\)。给定完整共同高斯谱 \(G\)，载体 \(L_i\) 在 \(\{-1,0,1\}\) 中按实际时序生成：
\[
 \mathbb P(L_i=0\mid G,L_{<i})=1-p,\qquad
 \mathbb P(L_i=u\mid G,L_{<i})=\tfrac p2[1+u\psi_{24}(G_i+\phi_i)]
 \quad(u=\pm1).
\]
全部读出固定为 \(24\) 阶，所以当 \(Z_i=0\) 时，未进入载体的可见符号不会再改变后续的采样规则。记 \(b_\ell=p\nu\alpha/\ell\) 对 \(1\le\ell\le M\)，其余为零。\(\kappa=\sum_\ell b_\ell=p\nu D_M\le3/128\)，并令 \(J=\sum_{n\ge0}b^{*n}\)，含零滞后的单位项。则 \(\|J\|_1=(1-\kappa)^{-1}\)。[实际顺序律和有符号回写](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5-L18)

**引理。** 对任意有限确定权重 \(w\) 和 \(S_w=\sum_i w_i L_i\)，有
\[
 \mathbb E e^{\lambda S_w}
 \le \exp\left(\tfrac{\lambda^2}{2}\tfrac{16}{15}\|w\|_2^2\right)
 \qquad(\lambda\in\mathbb R).
 \tag{4}
\]
先固定 \(G\)。对相同未来驱动，用同一 Bernoulli 变量与同一均匀量耦合两个载体过程。若某窗的两条件输入相差 \(u-u'\)，当窗两个载体的期望绝对差至多 \(p|\psi_{24}(u)-\psi_{24}(u')|\le p\nu|u-u'|\)。因此只在窗 \(k\) 的载体初值 \(v,v'\) 不同，后续第 \(i\ge k\) 窗的期望绝对差至多 \(|v-v'|J_{i-k}\)。逐次揭示载体时，条件下的加权未来均值在 \(L_k\) 的各个可能值间振幅至多 \(2d_k\)，其中 \(d_k=\sum_{i\ge k}|w_i|J_{i-k}\)。Doob 增量用 Hoeffding 引理给条件矩母函数上界 \(e^{\lambda^2d_k^2/2}\)。逐窗迭代，再用 \(\sum_k d_k^2\le\|J\|_1^2\|w\|_2^2\)，得到围绕 \(m(G)=\mathbb E[S_w\mid G]\) 的同尺度条件界。[弱依赖序列的鞅方法背景](https://arxiv.org/abs/math/0609835)

再用同样的耦合比较 \(G,G'\)。把每窗新增的输入差 \(p\nu|G_i-G_i'|\) 放进同一递推，得到
\[
 |m(G)-m(G')|
 \le p\nu\|J\|_1\|w\|_2\|G-G'\|_2.
\]
\(\psi_{24}\) 的奇性和整段反号对称性给 \(\mathbb E m(G)=0\)。热谱协方差的算子上界是 \(157/150\)，由绝对非对角行和至多 \(7/150\) 得到。可用高斯旋转直接估计指数矩。对标准高斯 \(X,Y\) 的独立副本，先用 Jensen 把中心化矩母函数界在 \(F(X)-F(Y)\) 下。沿 \(X\cos\theta+Y\sin\theta\) 积分导数，对 \([0,\pi/2]\) 再用 Jensen。每个旋转位置与速度是独立标准高斯，故对 Lipschitz 常数 \(L\) 的 \(F\)，指数矩至多 \(e^{\lambda^2\pi^2 L^2/8}\)。应用到 \(m\) 与热谱协方差平方根的复合，\(\pi^2/4<3\) 给附加的方差系数至多 \(3(p\nu)^2(157/150)\|J\|_1^2\|w\|_2^2\)。与条件指数矩相乘积分后，总系数满足
\[
 \frac{1+3(p\nu)^2(157/150)}{(1-\kappa)^2}
 \le\frac{1+3(1/32)^2(157/150)}{(1-3/128)^2}<\frac{16}{15}.
\]
即得 (4)。引理在原载体律上成立，热谱、读出与回写均保留其耦合。

## 4. 从实际相位转到可见条件风险

给定任意可见前缀 \(H_t=h\)，#332 的后验上界给每个 \(j<t\) 的 \(\mathbb P(Z_j=1\mid h)\le q_+\le17/137\)，其中 \(q_+=pe^{D_M}/(1-p+pe^{D_M})\)。从 #331 的逐字串相移比较和 #332 的单侧卷积质量界得到
\[
 |\mu_p(h)-\mu_0(h)|
 \le \frac13\mathbb E[|\phi_t|\mid h]
      +\frac5{12}\sum_{i<t}P_{ti}\mathbb E[|\phi_i|\mid h],
 \qquad \sum_{i<t}P_{ti}\le7/265.
 \tag{5}
\]
这里 \(P=A(I-\tfrac52 A)^{-1}\)，\(A\) 取当前有限热谱的非对角协方差绝对值，原对称卷积包络给单侧质量。去交错后的均值差绝对值相同。(5) 的权重总量至多 \(C=1/3+(5/12)(7/265)=73/212\)。[原可见旗标与相移比较 #331](https://github.com/paynebrian713-stack/BRK/blob/dc7b7d07a39fe6904f3ae549532918fc39096b81/research/bl01/u1-directional-backaction-prefix-erase-20261208.md#L54) · [实际可见后验与单侧传递 #332](https://github.com/paynebrian713-stack/BRK/blob/f15c437d14c1a9b2ed63a42a816ff450f46cb12f/research/bl01/u1-directional-visible-prefix-span-failure-20261208.md#L18)

把相位拆成滞后 \(\ell\le K\) 与 \(\ell>K\) 两段。前段的条件绝对均值至多 \(q_+\alpha\sum_{\ell\le K}1/\ell\le (17/137)(11/1000)\)。后段 \(T_i=-\sum_{K<\ell\le\min(i,M)}(\alpha/\ell)L_{i-\ell}\) 的权重平方和至多 \(\alpha^2/K\)。把 (5) 的权重除以 \(C\) 并在零处补足至一，记 \(X_t\) 为对 \(\mathbb E[|T_i|\mid H_t]\) 取此凸组合。使用条件 Jensen，再对确定的坐标权重取 Jensen，由 (4) 给
\[
 \mathbb E e^{\lambda X_t}
 \le 2\exp\left(\tfrac{\lambda^2}{2}\tfrac{16}{15}
                   \frac{\alpha^2}{K}\right)
 \qquad(\lambda\ge0).
\]
这一步将不可见的实际相位转为可见前缀下的条件期望。在 \(X_t\le3/2000\) 时，有
\[
 C\left(\frac{17}{137}\frac{11}{1000}+\frac3{2000}\right)<\frac1{1000}.
\]
结合 (3)，原表通过容差。对 \(X_t>3/2000\) 作指数 Markov 并优化 \(\lambda\)，给 (1)。短滞后切分只用于证明，实际仪器仍回写至给定跨度 \(M\)。

## 5. 任意旧前缀后的复现

固定 \(t\ge M\) 和任意 \(h_0=H_{t-M}\)。再固定任意一对最后两位 \(U_{t-2},U_{t-1}\)。考虑两种长度 \(M\) 的接续。对 \(\sigma=\pm1\)，令 \(U_i=-\sigma\) 对 \(t-M\le i\le t-3\)，并保留刚固定的最后两位。评分相位仍是 #332 的 \(\sigma S_{\mathrm{old}}+r\)，其中 \(S_{\mathrm{old}}=\sum_{\ell=3}^M(\alpha/\ell)Z_{t-\ell}\)，\(|r|\le\alpha Z_{t-1}+(\alpha/2)Z_{t-2}\)。更早的物理回写已在该评分窗的作用跨度之外。全前缀似然仍包含 \(h_0\)，由 #332 对任意完整前缀的后验赔率、热谱比较和零回写删旧项一并支付。#332 用于该间隔的每一项只需最后 \(M\) 位在目标相位的取值，以及对整个前缀似然的统一上界。具体地，取 \(q_-=p/[p+(1-p)e^{D_M}]\)，沿用 #332 的 \(13/50\) 移相响应下界，两条接续的实际条件均值间隔仍至少为
\[
 2\left[\frac{13}{50}q_-(D_M-\tfrac32\alpha)
     -\frac34\alpha q_+-\frac7{636}D_Mq_+-2\epsilon_{24}\right]
 -\frac1{1900}>\frac1{125}.
\]
这里 \(1/1900\) 是两条字串的零回写均值差上界。[两条接续的原均值间隔证明](https://github.com/paynebrian713-stack/BRK/blob/f15c437d14c1a9b2ed63a42a816ff450f46cb12f/research/bl01/u1-directional-visible-prefix-span-failure-20261208.md#L65)

任何同一最近两位报告在同一对接续上给同一个值，故至少一条接续的条件超额风险大于 \(1/62500\)。每步可见读出概率都至少 \(1/4\)，故给定 \(h_0\) 的每条指定接续有条件概率至少 \(4^{-M}\)。四个后缀格给四条互斥的超阈接续，得到 (2)。此下界也适用于依时钟变化的最近两位报告。

令 \(a_M=4^{1-M}\)。在任意连续 \(n\) 个长度 \(M\) 的块末，给定第一个块的前缀，连续没有超阈的条件概率至多 \((1-a_M)^n\)，逐块用塔式性质即可。取 \(n\to\infty\)，再对所有可能的最后超阈块编号取可数并，得到几乎必然无穷次超阈。原同一高斯谱与逐窗新供给定义这些一致的有限律和对应无限顺序律。

取 \(M(\alpha)\) 为首次达到 \(D_M\ge7/10\) 的跨度，并令 \(K(\alpha)\) 为满足 \(\alpha\sum_{\ell=1}^K1/\ell\le11/1000\) 的最大整数。由调和和的积分界，\(\log K(\alpha)=11/(1000\alpha)+O(1)\)，\(\log M(\alpha)=7/(10\alpha)+O(1)\)。结合 (1)、(2)，对任意随 \(\alpha\) 选定的有限 \(t_\alpha\ge M(\alpha)\)，
\[
 \frac{11}{1000}\ \le\
 \liminf_{\alpha\downarrow0}\alpha\log\log\frac1{\mathbb P_p(E_{t_\alpha})}
 \ \le\
 \limsup_{\alpha\downarrow0}\alpha\log\log\frac1{\mathbb P_p(E_{t_\alpha})}
 \ \le\ \frac7{10}.
\]
这给出了双指数尺度与两侧常数范围。精确指数仍待求。

## 6. 复核、资源和后续

有理数复核得到零回写余量大于 \(0.00108367\)，载体方差代理上界为 \(1.05179136<16/15\)，\(K=128\) 时显式指数至少 \(135/4\)。另在五窗有理响应替身上核对了 363 项条件均值振幅和 121 项条件方差比较。原 \(U(1)\) 结论由解析证明及 #180 的带保护标量协方差包围给出。BRK 未返回本任务的可读验收记录，独立形式验收与实测待做。

装置仍每窗先报告、复位老槽、实际读出并写入、再执行定向回写。只有两位持久预测记录，每窗使用一枚当窗弃置的回写辅助位，回写控制范围仍由 \(M\) 决定。逐窗概率证书由协议参数预先给出。判断当次是否超阈需要全史条件均值，装置当前只按原表运行。后续可求更贴近实际首个超阈时间的两侧界，或检验其他固定两位编码是否能减小长跨度失败概率。原 §5.4 义务保留。
