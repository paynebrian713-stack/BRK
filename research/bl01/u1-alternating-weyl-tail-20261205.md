# BL-01｜交错调和 Weyl 位移的评分响应与均方截断

2026-12-05（Asia/Shanghai）。主线基准 ff52d0f9324b3119dc5ac2a41506e22d50c6678f。固定 \(d_\ell=\alpha(-1)^{\ell-1}/\ell\)，\(\alpha>0\)。在原定向脉冲中，这个尾项不能在全部条件历史上统一消去，但实际评分律的零脉冲一阶响应有统一截断界。再构造一个保留最近窗定向反馈、远窗采用对称分支的实际协议，对任意平方可和尾给出固定正脉冲强度下的统一界。[上轮绝对可和界及其实际仪器](https://github.com/paynebrian713-stack/BRK/blob/d7f141a2d4afdd8b4c12fc8e69a3883f598f2690/research/bl01/u1-summable-weyl-tail-rolling-stability-20261205.md)

## 1. 原定向脉冲的条件历史

沿用原零荷 \(U(1)\) 热态、\(\beta=2\pi\)、\(\nu=1/2\) 与 \(N=24\)。写 \(T_j=\lambda X_j\)、\(\psi(t)=\sin(2P_{24}(\nu\sin t))\)。原共同谱的 \(T_j\) 为中心单位方差 Gaussian。函数 \(\psi\) 为奇函数，\(|\psi|\le\nu\)、\(|\psi'|\le\nu\)，且 \(\psi''\) 有界。固定截断 \(M\)，已经写入的 \(Y_j\) 控制 Weyl 位移方向。沿用真实 Kraus 顺序，给定 \(T\) 的第 \(i\) 次读出平均值为

\[
 \psi\!\left(T_i+\sum_{\ell=1}^{\min(M,i)}d_\ell B_{i-\ell}\right),
 \qquad B_j=Z_jY_j,\quad
 \mathbb P(Z_j=1\mid T,Y_{\le j},Z_{<j})=p_j .
\tag{1}
\]

若所有 \(p_j\) 都是同一个 \(0<p<1\)，任意有限的指定 \((Y,Z)\) 组合都有正条件概率，因为各输出概率至少 \((1-\nu)/2\)。令 \(L>M\) 最小地满足 \(\alpha\sum_{\ell=M+1}^{L}1/\ell\ge\pi/2\)，观察窗 \(i=L\)。取 \(B_{i-\ell}=0\) 对 \(1\le\ell\le M\)，且 \(B_{i-\ell}=\operatorname{sign}(d_\ell)\) 对 \(M<\ell\le L\)。在这条兼容历史上，长截断的相移落在 \([\pi/2,\pi/2+\alpha/(M+1)]\)，短截断的相移为零。充分大的 \(M\) 使这个区间包含在 \([\pi/2,2\pi/3]\)。在 \(T_i=0\) 的邻域，两种条件输出概率之差有统一正下界，由该区间上 \(\psi>0\) 和连续性得到。

共同谱的这个邻域概率为正，历史在两种截断中均可发生。该构造给出的是**逐条条件历史**的截断误差下界。该历史的概率随前缀增长可能很小，实际评分边缘还要在历史分布上取平均。

## 2. 原定向脉冲的零点一阶评分界

固定整数 \(w\ge1\)。对任意预先指定的非空评分窗集 \(I\)，设 \(a=\min I,\ b=\max I\)，并要求 \(b-a+1\le w\)。取原定向脉冲日程 \(p_j=t v_j\)，\(v_j\in[0,1]\) 预定，\(0\le t\le1\)。令 \(P_I^{(M)}(t)\) 为从同一初态完整顺序执行后得到的输出边缘。对所有 \(L\ge M\ge w\)，设 \(R=M-w+1\)。存在只依赖原模型与 \(w\) 的常数 \(C_w\)，使

\[
 \left\|\left.\frac{d}{dt}
       \big(P_I^{(L)}(t)-P_I^{(M)}(t)\big)\right|_{0+}\right\|_{\rm TV}
 \le C_w\frac{|\alpha|\,\chi^{R}+\alpha^2}{R},
 \qquad \chi=e^{-2}.
\tag{2}
\]

这里有符号律的 TV 范数为半个绝对质量和。量词覆盖全部有限轮数、全部这些 \(I,v_j,M,L\)。三窗滚动评分所用的两种集合都满足 \(w=4\)。

### 证明

有限前缀中，\(Z_j\) 的权重 \(p_j\) 预定。对每个 \(Z\) 串，顺序读取的条件概率因子由 (1) 给出，所以输出律是 \(t\) 的有限多项式。在 \(t=0+\) 求导，只有零激活和单激活分支贡献。两个截断相减后，零激活项相消。第 \(j\) 个单激活项仅当 \(j\le b-M-1\) 才可能留下差异；因 \(M\ge w\)，这些 \(j<a\)，且 \(a-j\ge R+1\)。

固定一个这样的 \(j\) 和评分符号 \(y_I\)。在单激活历史上，给定 \(T\)，第 \(j\) 项的符号 \(u\) 均值为 \(\psi(T_j)\)。各评分点的条件概率乘积为

\[
 \prod_{i\in I}F_i(T_i+u d^{(L)}_{i-j}),
 \qquad F_i(x)=\frac{1+y_i\psi(x)}2
\]

或相应的短截断乘积。以所有位移为零作一阶 Taylor 展开。平均 \(u\) 后，线性差由
\(\mathbb E[\psi(T_j) F_i'(T_i)\prod_{k\ne i}F_k(T_k)]\)
乘各位移差组成。由原分离热核，存在 \(C_0\) 使 \(|\operatorname{Cov}(T_j,T_i)|\le C_0\chi^{i-j}\) 对所有 \(i>j\) 成立。所选 \(T_I\) 的协方差矩阵的最小特征值，可用只依赖 \(w\) 的 \(c_w>0\) 一致下界。这由固定宽度下相对位置的有限性和各有限 Gaussian 向量的正定性给出。正定性来自谱方差对非零涂抹函数严格为正，以及原 \(f_j\) 支撑不交。[原热核的几何衰减](https://github.com/paynebrian713-stack/BRK/blob/2816617c2753670a022aca7e28afc47be47165f6/research/bl01/u1-fixed-capacity-update-20261202.md#L57-L66)

Gaussian 回归写 \(T_j=m_j(T_I)+\xi_j\)，残差 \(\xi_j\) 中心且独立于 \(T_I\)，\(\|m_j\|_2\le C_0\sqrt{w/c_w}\,\chi^{a-j}\)。由 \(\psi\) 的奇性与 Lipschitz 界，\(\mathbb E|\mathbb E[\psi(T_j)\mid T_I]|\le \nu\|m_j\|_2\)。线性差因而至多为常数乘 \(|\alpha|\chi^{a-j}/(a-j)\)。

乘积的二阶方向导数至多为 \(C(\sum_{i\in I}|d_{i-j}|)^2\)。这里可用 \(C=\max\{\|\psi''\|_\infty/2,\nu^2/4\}\)，分别控制落在同一因子和不同因子的导数。两个截断的 Taylor 余项之和至多 \(C w^2\alpha^2/(a-j)^2\)。乘 \(v_j\le1\)，对 \(a-j\ge R+1\) 求和，再对至多 \(2^w\) 个评分符号取半个绝对和，得到 (2)。具体可用 \(C_w=2^{w-1}\max\{w\nu^2 C_0\sqrt{w/c_w}/[2(1-\chi)],Cw^2\}\)。

式 (2) 的量词涉及 \(t=0+\) 的导数。原定向尾在固定正 \(t\) 的一致估计还需控制多次激活项。

## 3. 保留最近窗反馈的对称远端控制

保持最近窗的位移 \(\gamma=\alpha\) 由 \(Y_j\) 控制。远端 \(\ell\ge2\) 的位移取 \(d_\ell\) 或 \(-d_\ell\)，同一次脉冲使用同一个未读符号，两个符号权重各为 \(p_j/2\)。

对有限截断 \(M\ge1\)，令 \(g_j^{(1)}=\gamma f'_{j+1}/(\lambda\int |f'|^2)\)、\(g_j^{(T,M)}=\sum_{\ell=2}^M d_\ell f'_{j+\ell}/(\lambda\int |f'|^2)\)。在读到 \(Y_j=y\) 后，对三能级辅助系统的 \(|0\rangle,|+\rangle,|-\rangle\) 定义

\[
 A_{j,y}=\frac1{\sqrt2}\sum_{s=\pm1}|s\rangle\langle0|\otimes
                W(y g_j^{(1)}+s g_j^{(T,M)}),\qquad
 S_{j,y}=A_{j,y}+A_{j,y}^* .
\tag{3}
\]

\(A_{j,y}\) 在 \(|0\rangle\) 子空间是等距嵌入，像空间与该子空间正交，故 \(S_{j,y}\) 自伴且范数为 1。在初始 \(|0\rangle\) 上施加 \(\exp(-i\theta_jS_{j,y})\) 再丢弃辅助位，得到恒等与两个共轭的权重 \(1-p_j,p_j/2,p_j/2\)，其中 \(p_j=\sin^2\theta_j,\ \theta_j\in[0,\pi/2]\)。局域区间包含 \(I_{j+1},\ldots,I_{j+M}\)。该操作只有一次附加脉冲，保留第一个后继窗的定向控制。[原 Weyl 关系与热态](https://arxiv.org/html/1109.2064v3)

用 \(C_j\in\{0,\pm1\}\) 标记未读的分支，\(B_j=\mathbf1_{C_j\ne0}Y_j\)。和原来一样，对实际 Weyl–Kraus 乘积逐项共轭并在分支概率中消去单位因子，给定共同谱后的真实输出均值是

\[
 \mathbb E[Y_i\mid T,Y_{<i},C_{<i}]
  =\psi\!\left(T_i+\gamma B_{i-1}
                        +\sum_{\ell=2}^{\min(M,i)}d_\ell C_{i-\ell}\right).
\tag{4}
\]

在第 \(i\) 窗读出后，\(C_i=0,\pm1\) 的概率恒为 \(1-p_i,p_i/2,p_i/2\)，不依赖 \(T\)、过去或本次读出。故给定 \(T\)，\(C_i\) 跨窗独立、中心、方差 \(p_i\)。近窗载体 \(B_i\) 仍由实际结果决定。原谱的相关性始终留在共同 \(T\) 上，物理浴始终继承其条件历史。

## 4. 实际截断、平方风险和资源

取同一 \(p_i\le\bar p\le1\)，并设 \(\kappa=\bar p\,\nu\min(1,|\gamma|)<1\)。比较 (4) 的两个有限截断 \(L\ge M\ge1\)。在同一 \(T\) 上用共同的 \(C_i\)，并用共同均匀数耦合同窗的两个读出。设 \(u_i\) 是给定 \(T\) 时第 \(i\) 窗的分歧概率。\(C_{i-1}\) 在两边前一窗读出之后共同抽取，与两个读出均独立，所以近窗载体分歧概率是 \(p_{i-1}u_{i-1}\)。远端相移差的条件二阶矩恰为

\[
 \mathbb E\!\left[\left(\sum_{\ell=M+1}^{\min(L,i)}
                     d_\ell C_{i-\ell}\right)^2\Bigm|T\right]
         =\sum_{\ell=M+1}^{\min(L,i)} p_{i-\ell}d_\ell^2.
\tag{5}
\]

用读出 Lipschitz 界和 Cauchy–Schwarz，得到
\(u_i\le \kappa u_{i-1}+\frac{\nu}{2}\sqrt{\bar p}(\sum_{\ell>M}d_\ell^2)^{1/2}\)，其中 \(u_0=0\)。按指定的有限窗集 \(I\) 求和并还原共同谱，得

\[
 \|P_{I,\mathrm{sym}}^{(L)}-P_{I,\mathrm{sym}}^{(M)}\|_{\rm TV}
 \le\frac{|I|\nu\sqrt{\bar p}}{2(1-\kappa)}
          \left(\sum_{\ell>M}d_\ell^2\right)^{1/2}.
\tag{6}
\]

这覆盖任意固定平方可和尾和全部有限轮数。对交错调和尾，\((\sum_{\ell>M}d_\ell^2)^{1/2}\le|\alpha|/\sqrt{M}\)。任意固定评分窗数和 TV 容差 \(\varepsilon>0\) 下，可由 (6) 选定一个与总轮数无关的有限 \(M\)，所需空间包络长度 \(2M-1/2\) 为 \(O(\varepsilon^{-2})\)。该前件要求在下一次读出前能控制整个有限区间。

再比较无位移的原理想角度参考。设 \(D_2=(\sum_{\ell\ge2}d_\ell^2)^{1/2}\)，且 \(N=24\)。逐窗耦合同一 \(T\) 上的报告目标，用 \(\mathbb E|B_j|=p_j\) 和 (5)，任何指定 \(I\) 的边缘 TV 误差至多

\[
 |I|\left[\delta_{24}+
          \tfrac\nu2\big(|\gamma|\bar p+\sqrt{\bar p}D_2\big)\right],
 \qquad \delta_{24}=\frac1{3\cdot2^{50}} .
\tag{7}
\]

原相对最新位的名义增益为 \(H=(q-r^2)^2/(1-r^2)>g_*=(4096\cdot3^{18})^{-1}\)，且留旧对的名义净替代收益 \(G-D>H\)。当报告的参考均方校准误差 \(s\le H/32\)、\(|\gamma|\bar p+\sqrt{\bar p}D_2\le H/16\) 时，两条三窗预算和 \(24\delta_{24}<g_*/32\) 使相应扣减小于 \(H/2\)。因此**对称远端协议的全部有限截断、全部有限轮数**中，两位报告相对可读旧对和只读最新一位的实际最优报告，都至少降低 \(H/2\) 的期望平方风险。比较器使用同一实际浴的评分输出。[原正风险余量与有限控制](https://github.com/paynebrian713-stack/BRK/blob/625ee6bca101131592dded56c2eba847245f4718/research/bl01/u1-rolling-two-bit-20261202.md#L59-L104) · [两条风险不等式](https://github.com/paynebrian713-stack/BRK/blob/25f541adcfd9940dcca05de08038ac26ef1e23b8/research/bl01/bl01-rolling-prediction-condition-20261205.md#L12-L40)

资源变动是每次附加脉冲使用一个三能级辅助系统，初始化并随后丢弃。持久预测仍占两位。预热后做 \(J\) 个评分窗并写入末窗，至多用 \(J+1\) 次附加控制，总生成元积分范数至多 \((J+2)\pi/12+\sum_{j=0}^J\theta_j\)。原定向控制的结论是第 1、2 节，第 3、4 节的实际保证使用 (3) 的对称分支。

## 5. 证据与接续

证据为原热谱回归、有限前缀微分、显式三能级局域控制、同历史分支消去和均方耦合。用有理分段响应做诊断，复核了 8 组对称分支时序、150 组三窗以内的均方及参考误差界、5 组无偏载体方差和 4 组单激活微分分解。BRK 本轮未开放 BL-01 的契约和前沿，独立形式验收、装置实验及完整文献比较待完成。接续可先冻结原定向日程 \(p_j=t v_j\) 的二阶响应，检查跨两次激活的项是否也能对截断长度一致求和。非交换量子评分与原 §5.4 仍为独立义务。
