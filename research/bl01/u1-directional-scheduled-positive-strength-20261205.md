# BL-01｜固定正强度的原定向滚动协议与绝对求和障碍

2026-12-05（Asia/Shanghai）。接手主线 2725b743041bf08b5df4130881c052c64ab5edce，提交基准 018413538aae9eb17ef8580f644fefda01ca859a。按 PR #253 的风险目标推进。在原定向交错调和 Weyl 仪器上，直接控制一类有统一加权上界的预定激活日程，得到实际的固定正强度、截断范围和两条平方风险余量。对于任意日程的全阶路线，证明逐图取绝对值所需的系数已有阶乘增长。[正强度目标与充分引理](https://github.com/paynebrian713-stack/BRK/blob/a8ee6784df7ffd7599e212788762befc6c068be2/research/bl01/bl01-stability-research-direction-20261205.md)

## 1. 原操作和日程条件

保持原零荷 \(U(1)\) 浴、\(\beta=2\pi,\nu=1/2,N=24\)，及原两位预测、擦除和写入。位移 \(d_\ell=\alpha(-1)^{\ell-1}/\ell\)，\(\alpha>0\)。有限截断 \(M\) 的共同谱条件律仍是

\[
 \mathbb E[Y_i\mid T,Y_{<i},Z_{<i}]
   =\psi\!\left(T_i+\sum_{\ell=1}^{\min(i,M)}d_\ell B_{i-\ell}\right),
 \qquad B_j=Z_jY_j,\quad \mathbb P(Z_j=1\mid T,Y_{\le j},Z_{<j})=t v_j .
\]

其中 \(T_i=\lambda X_i\) 为原热谱，\(\psi=\psi_{24}\) 满足 \(|\psi'|\le\nu\)，\(v_j\in[0,1]\) 是预定的日程。一次激活的方向依然由刚写入的 \(Y_j\) 决定，同一次 Weyl 共轭对所有覆盖窗起作用。比较实际律时保持一个共同初态与实际时序。[承接的原定向概率律](https://github.com/paynebrian713-stack/BRK/blob/dc9c1221f4d8257fa15250466e057eb195f17d72/research/bl01/u1-directional-weyl-second-response-20261205.md#L5-L17)

定义日程的加权占用量及尾量

\[
 B=\sup_{i\ge0}\sum_{\ell=1}^{i}\frac{v_{i-\ell}}{\ell},
 \qquad D_M=\sup_{i\ge0}\sum_{\ell=M+1}^{i}\frac{v_{i-\ell}}{\ell}.
\tag{1}
\]

可对任意日程族使用同样的统一上界 \(B,D_M\)。这里考察的是每一评分前缀所实际接触的脉冲，而位移序列本身仍非绝对可和。

## 2. 完整概率律的固定强度估计

**命题。** 若 \(B<\infty\)，取 \(t\in[0,1]\) 使 \(\kappa=\nu\alpha t B<1\)。则对同一日程的任意有限两个截断 \(L\ge M\ge1\)、任意有限历史及任意预先指定的结果集 \(I\)，实际评分边缘满足

\[
 \|P_I^{(L)}(t)-P_I^{(M)}(t)\|_{\rm TV}
       \le\frac{|I|\nu\alpha t D_M}{2(1-\kappa)} .
\tag{2}
\]

若 \(D_M\to0\)，任意有界个数的评分输出都能用一个与总轮数及评分位置无关的有限截断逼近。另与原理想无脉冲律 \(\bar P_I\) 比较，同样对任意 \(M\) 有

\[
 \|P_I^{(M)}(t)-\bar P_I\|_{\rm TV}
       \le |I|\left(\delta_{24}+\frac{\nu\alpha t B}{2}\right),
 \qquad \delta_{24}=2^{-50}/3 .
\tag{3}
\]

**证明。** 固定共同谱 \(T\)，在每窗用同一个均匀变量抽取两次读出，用另一个共同变量抽取 \(Z_j\)。若第 \(j\) 次读出分歧概率为 \(u_j\)，该次 \(Z_j\) 独立于这两个已经产生的读出，故 \(\mathbb E[|B_j-\tilde B_j|\mid T]=2t v_j u_j\)。新增的尾部相移按 \(\mathbb E[|\tilde B_j|\mid T]=t v_j\) 估计。二值输出概率的 Lipschitz 常数为 \(\nu/2\)，于是

\[
 u_i\le\frac{\nu\alpha t D_M}{2}
                +\nu\alpha t\sum_{\ell=1}^i \frac{v_{i-\ell}}{\ell}\,u_{i-\ell}.
\]

在任意有限前缀对 \(u_i\) 取最大即得 (2) 的单窗界，对 \(I\) 中的分歧取并集并积分共同谱。比较无脉冲参考时，它的读出只用 \(T_i\)，直接支付实际相移绝对均值的上界 \(\alpha t B\) 和有限角度误差 \(\delta_{24}\)，即得 (3)。这两个比较都使用完整的实际有限概率律。推导只用到共同谱条件下的实际顺序公式、读出 Lipschitz 界和 \(|d_\ell|\le\alpha/\ell\)，这个日程判据可在具备相同三项条件的模型中使用。

### 资源和两条风险余量

取 \(j=m^2,\ m=0,1,\ldots\) 为脉冲窗，令这些窗 \(v_j=1\)，其余窗 \(v_j=0\)。每个长度为 \(h\ge1\) 的整数区间含平方时刻至多 \(1+\sqrt h\le2\sqrt h\)。在 (1) 中对滞后作二进分段，得

\[
 B\le \frac2{1-2^{-1/2}}<7,\qquad D_M\le\frac7{\sqrt M}\quad(M\ge1).
\tag{4}
\]

在所有这些安排脉冲的窗使用同一个正激活强度

\[
 t_*=\min\left\{\tfrac12,\frac{g_*}{112\alpha}\right\}>0,
 \qquad g_*=\frac1{4096\cdot3^{18}} .
\tag{5}
\]

原两项名义风险余量满足 \(G-D>H>g_*\)，其中 \(H\) 是相对只读最新一位的平方风险改善。由 (4)、(5)，\(\alpha t_* B\le H/16\)，故 \(\kappa<1\)。实际两组三窗边缘都由 (3) 给 \(e^\pm\le3(\delta_{24}+\nu\alpha t_* B/2)\)。沿用原报告校准 \(s\le H/32\) 和 \(24\delta_{24}<g_*/32\)，两个风险扣减均满足

\[
 4(e^-+e^+)+s,\quad 8e^++s
 \ \le\ 24\delta_{24}+6\alpha t_*B+s
 \ <\ H/2 .
\]

因此在任意有限截断和任意有限轮中，**每次滚动更新后的两位报告，相对保留旧两位、相对只读最新位的实际最优报告，都至少降低 \(H/2\) 的期望平方风险**。每个原评分窗都继续报告和写入。保证适用于这一预定的平方时刻脉冲日程。[原准确的风险比较](https://github.com/paynebrian713-stack/BRK/blob/25f541adcfd9940dcca05de08038ac26ef1e23b8/research/bl01/bl01-rolling-prediction-condition-20261205.md#L12-L40) · [原名义增益和有限角度余量](https://github.com/paynebrian713-stack/BRK/blob/625ee6bca101131592dded56c2eba847245f4718/research/bl01/u1-rolling-two-bit-20261202.md#L98-L104)

给定评分精度，由 (2)、(4) 可一次选定有限 \(M\)。资源前件是能在下一次读出前控制覆盖这 \(M\) 个后继窗的局域区域。预热后做 \(J\) 个评分窗并在末窗写入后结束，原读出为 \(J+2\) 次，复位为 \(J\) 次，附加脉冲至多 \(\lfloor\sqrt J\rfloor+1\) 次。每次附加脉冲使用一只随后丢弃的辅助位，积分生成元范数至多 \(\arcsin\sqrt{t_*}\)。两位预测记录是全部持久记录。

### 删减日程条件时这条估计的边界

由 \(B<\infty\) 可得任意长为 \(n\) 的窗段的平均 \(v\) 至多 \(2B/\mathcal H_n\)，\(\mathcal H_n=\sum_{\ell=1}^n1/\ell\)。对这段中每个 \(v_j\)，累计随后的 \(n\) 个窗的加权贡献，至少得到 \(v_j\mathcal H_n\)；整个累计覆盖至多 \(2n\) 行，每行至多 \(B\)。所以 (1) 这条绝对估计排除了正密度的激活日程，特别是 \(v_j\equiv1\)。

\(D_M\to0\) 也确实是额外的尾条件。可取一列长度 \(L_k\to\infty\) 的间隔块，每块的 \(v_j\) 均为 \(1/\mathcal H_{L_k}\)，块间为零。将新块放得足够远，使所有旧块的总质量除以到最近旧块的距离至多 1。这样在新块开始到下一块开始前，旧块贡献至多 1，当前块贡献也至多 1，所以 \(B\le2\)。但对每个固定 \(M\)，当 \(L_k>M\) 时，在第 \(k\) 块刚结束的窗口中，其滞后超过 \(M\) 的贡献为 \(1-\mathcal H_M/\mathcal H_{L_k}\to1\)。这个例子说明加权总量和统一尾部的证明职责不同。

## 3. 原定向全阶路线的一个具体障碍

考虑原定向协议的相邻输出相关 \(\mathbb E[Y_aY_{a+1}]\)，取全部 \(v_j=1\)。在零点 Taylor 的 \(r\) 阶**系数**中，每个严格有序的 \(r\) 脉冲集合只出现一次。对这个系数按 PR #252 的奇偶图展开。记 \(\mathcal A_r\) 为对各图的热态期望分别取绝对值后求和，再对全部有限前缀、截断和相邻评分时刻取上确界。

对 \(r\ge2\)，选定一类图。令 \(j_1<\cdots<j_r<a\)，边为 \(1\to2\to\cdots\to r\) 的 \(r-1\) 条连续奇边，以及 \(1\to I,r\to I\) 两条奇边，其中 \(I=\{a,a+1\}\)。记 \(n_i=j_{i+1}-j_i\) 对 \(1\le i<r\)，\(n_r=a-j_r\)，\(N_\Sigma=\sum_i n_i\)，用足够大的实际有限截断覆盖各边。这个图的热态项恰为

\[
 \mathbb E\!\left[\prod_{i=2}^r
       (O_{d_{n_{i-1}}}\psi)(T_{j_i})\,
       (O_{\mathbf s}O_{\mathbf u}F)(T_a,T_{a+1})\right],
\quad
 \mathbf s=(d_{N_\Sigma},d_{N_\Sigma+1}),\
 \mathbf u=(d_{n_r},d_{n_r+1}),\
 F(x,y)=\psi(x)\psi(y).
\tag{6}
\]

第一脉冲的两个外出奇边在读数求和后给因子 1。后续每个脉冲都带一次实际因果方向的奇差。这里 \(O_h f(x)=[f(x+h)-f(x-h)]/2\)。[任意固定阶的图展开与三阶实例](https://github.com/paynebrian713-stack/BRK/blob/36df0faeb3847c339394820ed12a7c483ac1a853/research/bl01/u1-directional-weyl-third-response-20261205.md)

### 同号项的阶乘级下界

把 (6) 的每个标量奇差除以其位移，把评分的二重奇差除以 \(d_{N_\Sigma}d_{n_r}\)。归一化标量因子的幅度至多 \(\nu\)，Lipschitz 常数至多 \(\|\psi''\|_\infty\)。其均值在滞后趋于无穷时趋于 \(\mu=\mathbb E[\psi'(T_0)]>0\)。归一化评分因子一致有界，均值趋于 \(D=\mathbb E[(\partial_x-\partial_y)^2F(T_0,T_1)]<0\)。这两个严格符号及有限角度界已在相邻评分模型上核对。[有限角度下的响应符号](https://github.com/paynebrian713-stack/BRK/blob/dc9c1221f4d8257fa15250466e057eb195f17d72/research/bl01/u1-directional-weyl-second-response-20261205.md#L123-L142)

取所有 \(n_i\ge B_r\)，使标量边的均值至少 \(\mu/2\) 且评分因子的均值至多 \(D/2\)。还可令 \(B_r\le C_\alpha(r+1)\)，使归一化**联合**期望至多 \(-|D|(\mu/2)^{r-1}/4\)。理由如下。对 \(\{T_{j_2}\},\ldots,\{T_{j_r}\},\{T_a,T_{a+1}\}\) 分组。跨组 Gaussian 协方差有几何衰减。每行跨组绝对和至多 \(C\chi^{B_r}/(1-\chi^{B_r})\)，其中 \(\chi=e^{-2}\)，因为跨过第 \(k\) 个组至少相隔 \(kB_r\)，每组最多两项。若 \(B_r\) 超过固定常数，完整矩阵及其各主子矩阵的最小特征值因此由评分块与单点块的最小特征值统一下界。逐个将单点因子用 Gaussian 回归与后续组解耦，每步误差至多 \(C'\chi^{B_r}\)，常数与 \(r\) 无关。这里用的是跨块回归行的 \(\ell^2\) 界 \(O(\chi^{B_r})\)、单点因子的统一 Lipschitz 界，以及其余归一化标量因子幅度至多 \(\nu\le1\)。总误差 \(C'r\chi^{B_r}\) 能用线性增长的 \(B_r\) 压到 \(|D|(\mu/2)^{r-1}/4\) 以下。

在这族间隔中，位移积的符号始终为 \((-1)^{r+1}\)，绝对值为 \(\alpha^{r+1}/(N_\Sigma n_1\cdots n_r)\)。因此 (6) 的符号为 \((-1)^r\)，且有限前缀取上确界后有

\[
 \mathcal A_r\ \ge\
 \frac{|D|}{4}\left(\frac{\mu}{2}\right)^{r-1}\alpha^{r+1}
       \sum_{n_1,\ldots,n_r\ge B_r}
            \frac{1}{(n_1+\cdots+n_r)n_1\cdots n_r}.
\]

每组有限间隔可在评分位置足够晚、局域截断足够长的实际协议中实现。对这组正权重，用

\[
 \begin{aligned}
 \sum_{n_1,\ldots,n_r\ge B}
       \frac{1}{(n_1+\cdots+n_r)n_1\cdots n_r}
  &=\int_0^\infty \left(\sum_{n\ge B}\frac{e^{-s n}}n\right)^r ds\\
  &\ge e^{-r}\int_0^{1/B}\left(\log\frac1{B s}\right)^r ds
    =\frac{e^{-r}r!}{B}
 \end{aligned}
\tag{7}
\]

得严格下界。第二行只在 \(n\le\lfloor1/s\rfloor\) 求和，再用谐和积分下界。故存在固定 \(c_\alpha,C_\alpha>0\)，使 \(\mathcal A_r\ge C_\alpha c_\alpha^r r!/(r+1)\)。对任意 \(\tau>0\)，\(\sum_r\mathcal A_r\tau^r\) 发散。此处支付的是逐图绝对值；PR #253 中实际有符号系数的绝对值在图相加之后才取。要控制后者，须利用图间消去或直接估计完整概率律。

## 4. 证据和接续

完成了原定向仪器的完整律耦合、平方时刻日程的固定正强度风险保证和全阶逐图绝对求和障碍。准确风险下界绑定同一评分任务、原两位报告及原留旧对和最新位基准。本轮的实际正强度保证以 (1) 的日程范围为前件。\(v_j\equiv1\) 的统一风险，及 PR #253 的有符号全阶系数界仍待证明。

解析自审之外，用有理诊断核对 328 组实际分支形式的边缘差、18,000 个平方时刻区间计数、1,500 个加权行、12 个链项生成积分系数和 220 个符号积。独立形式验收、装置实验与完整文献比较待完成，BRK 本轮未返回 BL-01 契约和前沿。下一项可先在恒强度日程核查交错位移去交错后的有符号响应，直接估计其低频反馈及共同余项。非交换量子评分和原 §5.4 仍有独立义务。
