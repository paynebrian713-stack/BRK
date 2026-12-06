# BL-01｜有限记录相对全部已测历史的平方风险

2026-12-06（Asia/Shanghai）。接手主线为 81cd2693a825cd69e2da5e0d12bbb5195ee822f4。沿用零荷 \(U(1)\) 两窗构造的热态、分离涂抹、局域 \(N=24\) Weyl 多项式读出及滚动擦写。全历史基线得到全部已经揭示的读出，有限设备只持有最近 \(m\) 位。两者面对同一次后续测量所得的同一个 \(Y_t\)。另将这个比较用于原有带反作用的旋转量子位仪器。[原浴与实际有限读出](https://github.com/paynebrian713-stack/BRK/blob/2716e35578275e54f11cb1f017955781fa450bf5/research/bl01/u1-two-window-finite-memory-20261202.md) · [同历史滚动协议](https://github.com/paynebrian713-stack/BRK/blob/625ee6bca101131592dded56c2eba847245f4718/research/bl01/u1-rolling-two-bit-20261202.md) · [原非对易仪器](https://github.com/paynebrian713-stack/BRK/blob/cd73f299ebae106ef462a490180a8a45e624c02f/research/bl01/bl01-rolling-instrument-stability-20261205.md)

原来“两个最新位可以长期预测”的定理比较只知最新一位及留旧两位的报告。本轮增设对全部已测历史的比较，保留同一个评分量和生成这项评分的实际协议。第三个更早读数能严格改善预测，这给出了损失的下界，并提出了与轮数无关的上界问题。下面也检验非选择通道的收缩在新比较中能支付哪一项义务。[原交接的两条风险比较](https://github.com/paynebrian713-stack/BRK/blob/25f541adcfd9940dcca05de08038ac26ef1e23b8/research/bl01/bl01-rolling-prediction-condition-20261205.md#L11)

## 1. 比较量与结论

令 \(\mathcal H_t=\sigma(Y_0,\ldots,Y_{t-1})\)、\(\mathcal W_{t,m}=\sigma(Y_{t-m},\ldots,Y_{t-1})\)，其中 \(1\le m\le t\)。记

\[
 R_t^*(\mathcal G)=\mathbb E[(Y_t-\mathbb E[Y_t\mid\mathcal G])^2],\qquad
 \Delta_{t,m}=R_t^*(\mathcal W_{t,m})-R_t^*(\mathcal H_t)
 =\mathbb E[(\mathbb E[Y_t\mid\mathcal H_t]-\mathbb E[Y_t\mid\mathcal W_{t,m}])^2].
\tag{1}
\]

最后一式是条件期望的正交分解。若设备使用固定的 \(m\) 位报告 \(f\)，相对全历史最优报告的风险为 \(\Delta_{t,m}\) 加上 \(\mathbb E[(f-\mathbb E[Y_t\mid\mathcal W_{t,m}])^2]\)。在平稳的原 \(U(1)\) 协议中，\(m=2\) 的最优两位报告是一张与窗号无关的四项表。

**原 \(U(1)\) 结论。** 对任意整数 \(t\ge m\ge1\) 和每个已经发生的读出字串，两种条件均值之差的绝对值至多 \(3^{-m}/30\)，故

\[
 0\le\Delta_{t,m}\le\frac1{900\cdot9^m}.
\tag{2}
\]

采用已归档的 \(|\rho_1|<1/50\) 标量核区间后，两种均值之差至多 \(5^{-m}/152\)，风险上界相应为 \(1/(152^2\,25^m)\)。于是两位损失在全部有限评分窗上至多 \(1/14\,440\,000\)。式 (2) 使用完全解析的 \(|\rho_1|<1/16\) 输入，两位上界为 \(1/72\,900\)。对每个 \(t\ge3\)，实际有限读出还有严格下界 \(\Delta_{t,2}>r_3^2>0\)，其中 \(r_3=\mathbb E[Y_{t-3}Y_t]\)。下界和上界各自评价同一浴、同一个目标和同一个两位保留规则。[解析热谱行和界](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L34) · [更紧的标量核区间及其证据口径](https://github.com/paynebrian713-stack/BRK/blob/977937dbfe1ddd7a1f5027ba88890989172026f4/research/bl01/u1-independent-score-20261202.md#L53)

## 2. 同一浴上的后验比较

令 \(G_i=J(f_i)/\sqrt v\) 为单位方差的共同热谱。有限前缀的谱协方差为 \(\Sigma\)，对角为 1，滞后 \(k\ge1\) 的协方差 \(\rho_k<0\)。在分离核中把距离增加 2，\(\operatorname{csch}^2(s/2)\) 的比值小于 \(e^{-2}<1/7\)。因此可取 \(\chi=1/7\) 及 \(|\rho_k|\le a\chi^{k-1}\)，解析输入 \(a=1/16\)，标量区间输入 \(a=1/50\)。条件于同一有限热谱，实际记录的联合律为各窗二值因子之积，

\[
 \Pr(Y_i=y\mid G_i)=\tfrac12(1+y\psi(G_i)),\qquad
 \psi=\psi_{24},\quad
 |\psi|\le\tfrac12,\quad
 \epsilon=\|\psi-\tfrac12\sin\|_\infty\le 2^{-49}/3,\quad
 \|\psi'\|_\infty\le\tfrac12+2^{-28}.
\tag{3}
\]

这由对易 Kraus 的实际顺序律得到。记录槽的复位作用在槽上，后续浴沿用同一协议。对任一已知字串，后验给相应高斯坐标乘 \(1+y_i\psi(x_i)\) 再归一化。全史后验与后缀后验的唯一区别是 \(i<t-m\) 的这些因子，目标坐标 \(t\) 从未乘入读出因子。[热态 Weyl 特征函数](https://arxiv.org/html/1109.2064v3#S4.SS2) · [原分离核](https://github.com/paynebrian713-stack/BRK/blob/2716e35578275e54f11cb1f017955781fa450bf5/research/bl01/u1-two-window-finite-memory-20261202.md#L83) · [有限读出及其导数尾](https://github.com/paynebrian713-stack/BRK/blob/dc9c1221f4d8257fa15250466e057eb195f17d72/research/bl01/u1-directional-weyl-second-response-20261205.md#L127)

**单坐标估计。** 令 \(Q=\Sigma^{-1}\)。高斯坐标给定其余坐标时为 \(N(u_i,s_i)\)，\(s_i=1/Q_{ii}\)、\(u_i=-\sum_{j\ne i}Q_{ij}x_j/Q_{ii}\)。有 \(s_i\le1\)。任意有限块的非对角绝对行和至多 \(2a/(1-\chi)\le7/48\)，故 \(\Sigma\succeq(5/6)I\) 并有 \(s_i\ge5/6\)。

1. 固定方差 \(s\le1\)，固定该处的似然因子，移高斯均值 \(u\) 到 \(u'\)。两条件律的 \(W_1\) 距离至多 \((3/2)|u-u'|\)。证明是对任意 1-Lipschitz 的 \(h\) 求导，\(\partial_u\mathbb E_\ell h=\operatorname{Cov}_\ell(h,X)/s\)，而独立副本公式给 \(|\operatorname{Cov}_\ell(h,X)|\le\operatorname{Var}_\ell X\)。对理想因子 \(1+(y/2)\sin x\)，设 \(b=\frac12e^{-s/2}\)、\(w=(y/2)e^{-s/2}\sin u\)。归一化因子的对数二阶导数为 \(-(w+b^2)/(1+w)^2\)，在 \(|w|\le b\le1/2\) 上至多 \(b/(1-b)\)。故 \(\operatorname{Var}_\ell X/s\le1+s b/(1-b)\le16/11\)。最后一步用 \(s b/(1-b)\) 在 \([0,1]\) 上递增及 \(b(1)<5/16\)。实际有限因子相对理想因子的归一化密度比至多 \((1+2\epsilon)/(1-2\epsilon)\)。以理想后验的均值为中心取二次矩，乘此因子后仍至多 \((3/2)s\)。因子恒为 1 时方差恰为 \(s\)。
2. 固定 \(u,s\)，将因子 1 换为 \(1+y\psi\)。同样用独立副本协方差式，\(W_1\) 至多 \((1/2+2^{-28})s/(1-b(s)-\epsilon)\le3/4\)。分式中 \(s/(1-b(s)-\epsilon)\) 递增，故用 \(s=1\) 即得所列常数。
3. 目标的条件均值是 \(g_s(u)=\mathbb E[\psi(u+\sqrt{s}Z)]\)，其中 \(Z\) 为标准高斯，\(s=s_t\in[5/6,1]\)。其 Lipschitz 常数至多 \(\frac12e^{-5/12}+2\epsilon<1/3\)。理想项来自正弦的高斯平均，误差项由对高斯密度求导得到 \(\epsilon/\sqrt{s}\)。用 \(e^{5/12}>433/288\) 即可核对有理余量。

**从局部条件律到目标。** 记 \(A_{ij}=|\Sigma_{ij}|\)（\(i\ne j\)）、\(A_{ii}=0\)，令 \(B=A(I-A)^{-1}\)。Neumann 展开给 \(|Q_{ij}|\le B_{ij}\)（\(i\ne j\)），且 \(Q_{ii}\ge1\)。取全史与后缀后验之间使 \(\mathbb E\sum_i|x_i-\tilde x_i|\) 最小的耦合，记各项为 \(d_i\)。有限一阶矩、边缘紧性与代价下半连续给出最小耦合的存在。固定其余坐标，把第 \(i\) 对坐标换成相应一维后验的单调分位数耦合。两边的后验仍是原边缘，只改变第 \(i\) 项代价。最小性和前两条给出逐坐标不等式

\[
 d\le b_0+\tfrac32B d,\qquad
 (b_0)_i=\tfrac34\mathbf1_{\{i<t-m\}}.
\]

这里 \(B\) 是非负矩阵。\((5/2)\|A\|_{\infty}<1\)，故可迭代这个不等式。对目标只须比较未观测坐标的高斯条件均值。由第三条，绝对报告差至多 \((Bd)_t/3\)，因而至多

\[
 \tfrac14\sum_{j<t-m}\big[A(I-\tfrac52 A)^{-1}\big]_{tj}.
\tag{4}
\]

此为有限坐标上的 Dobrushin 比较，此处直接对已给出的同一历史似然作耦合，避免额外使用无限体积定理。[比较方法的文献背景](https://arxiv.org/abs/1308.4117)

**显式尾界。** 在整数线上令 \(a_0=0\)、\(a_k=a\chi^{|k|-1}\)（\(k\ne0\)）。(4) 的矩阵项由非负卷积核 \(P=\sum_{n\ge1}(5/2)^{n-1}a^{*n}\) 在相同滞后上的系数控制。此和在 \(\ell^1\) 收敛。记 \(\gamma=5/2\)、\(b=\chi+\gamma a\)、\(c=1+\chi^2+2\gamma a\chi\)、\(d_*=\sqrt{c^2-4b^2}\)，并取 \(0<\theta<1\) 满足 \(c=b(\theta+\theta^{-1})\)。直接求双边生成函数得

\[
 P(z)=\frac{a(z+z^{-1}-2\chi)}{c-b(z+z^{-1})},\qquad
 P_k=\frac{a(1+\theta^2-2\chi\theta)}{d_*}\theta^{k-1}\quad(k\ge1).
\]

分母的逆核是 \(\theta^{|k|}/d_*\)，可代入最近邻差分方程逐项核对。因此 (4) 至多

\[
 \frac{a(1+\theta^2-2\chi\theta)}{4d_*(1-\theta)}\,\theta^m .
\tag{5}
\]

解析输入 \(a=1/16\) 时，\(b<3/10\)、\(c>1\)，所以 \(\theta<1/3\)、\(d_*=c-2b\theta>4/5\)，前因子至多 \(25/768<1/30\)。标量区间输入 \(a=1/50\) 时，\(c>b(1/5+5)\)、\(c-2b/5>19/20\)，故 \(\theta<1/5\)。这时 \(1+\theta^2-2\chi\theta\le1\)，前因子至多 \(1/152\)。将 (5) 平方代入 (1) 得上界。它也逐字串控制使用后缀最优报告而非全史最优报告所增加的条件期望平方损失。

同一上界覆盖原初始局域 Weyl 准备 \(\varphi_d\)。该制备将第零窗高斯坐标平移固定量，保持协方差及所有其他坐标。单坐标估计对高斯均值一致，故证明适用于每个固定 \(d\)。在 \(t>m\) 时，后缀和目标均避开第零窗，后缀报告与 \(d\) 无关。如果初始状态是这些制备的任意概率混合，全史报告在给定全史后是各分量报告的条件凸组合，仍距同一个后缀报告至多 (5)。在 \(t=m\) 时两个信息集相同。[原初始 Weyl 位移](https://github.com/paynebrian713-stack/BRK/blob/2716e35578275e54f11cb1f017955781fa450bf5/research/bl01/u1-two-window-finite-memory-20261202.md#L316)

## 3. 两位的损失严格为正

取 \(A_0=Y_{t-3},B_0=Y_{t-2},C_0=Y_{t-1},Y=Y_t\)。记有限响应实际输出的滞后相关为 \(r_1,r_2,r_3\)。它们严格为负。将奇函数 \(\psi\) 按标准高斯的正交归一 Hermite 基展开，只有奇阶系数 \(c_k\)，而两个谱坐标上相同阶的一项给 \(c_k^2\rho_j^k\)。交叉阶为零，此式由高斯生成函数逐阶比较得到。因 \(\psi\) 非零，\(\sum_{k\ {\rm odd}}c_k^2\rho_j^k<0\) 对每个 \(j\ge1\) 成立。

整体反号对称使三窗条件均值 \(F(B_0,C_0)=\mathbb E[Y\mid B_0,C_0]\) 可写为 \(s_B B_0+s_C C_0\)，其中

\[
 s_B=\frac{r_2-r_1^2}{1-r_1^2}<0,\qquad
 s_C=\frac{r_1-r_1r_2}{1-r_1^2}<0 .
\]

所以 \(\mathbb E[A_0F]=s_Br_1+s_Cr_2>0\)，\(\mathbb E[A_0Y]=r_3<0\)。条件正交分解、\(\mathcal H_t\) 包含 \(A_0,B_0,C_0\) 及 Cauchy–Schwarz 给

\[
 \Delta_{t,2}\ge
 \mathbb E[(\mathbb E[Y\mid A_0,B_0,C_0]-F)^2]
 \ge|\mathbb E[A_0(Y-F)]|^2=(r_3-s_Br_1-s_Cr_2)^2>r_3^2 .
\tag{6}
\]

这给两个最新结果的保留规则一个真实全史下界。在上述初始位移或混合制备下，\(t\ge4\) 时所用四窗的边缘保持零荷热态的四窗边缘，因此也有这条下界。任何两位编码的最优性仍需比较其他更新规则。[原三窗风险与有限槽规则](https://github.com/paynebrian713-stack/BRK/blob/625ee6bca101131592dded56c2eba847245f4718/research/bl01/u1-rolling-two-bit-20261202.md#L39)

## 4. 有反作用时，观察结果后的遗忘

固定预先指定的仪器序列。每个结果 \(y\) 有一个 Kraus 算子 \(K_{j,y}\) 作用于同一个量子位，\(\sum_y K_{j,y}^\dagger K_{j,y}=I_2\)。后续评分条件均值为 \(\operatorname{Tr}(D_t\rho)\)，写 \(D_t=d_0I+d\cdot\sigma\)，评分值在 \([-1,1]\)。略去旧结果的条件态是对同一实际仪器的完整条件态作贝叶斯混合。设

\[
 q_j=\sum_y|\det K_{j,y}|\le1 .
\]

**结论。** 对任意有限前缀和 \(1\le m\le t\)，

\[
 \Delta_{t,m}\le\|d\|^2\prod_{j=t-m}^{t-1}q_j .
\tag{7}
\]

证明时记 \(z\) 为长度 \(m\) 的后缀，\(K_z\) 为该段的实际顺序乘积，\(\bar\rho\) 为段开始时混合过更早结果的状态。则 \(p_z=\operatorname{Tr}(K_z\bar\rho K_z^\dagger)\)、\(\sigma_z=K_z\bar\rho K_z^\dagger/p_z\)。给定 \(z\)，完整前缀产生一组以 \(\sigma_z\) 为平均的 Bloch 向量 \(w\)。若 \(\bar w_z\) 是 \(\sigma_z\) 的向量，则

\[
 \mathbb E[(d\cdot(w-\bar w_z))^2\mid z]
 \le\|d\|^2(1-|\bar w_z|^2)=4\|d\|^2\det\sigma_z .
\]

若 \(\det\bar\rho>0\)，对正概率后缀应用正二阶矩阵的迹至少为行列式平方根的两倍，即 \(p_z\ge2|\det K_z|\sqrt{\det\bar\rho}\)，得

\[
 \sum_z p_z\,4\det\sigma_z
 =4\det\bar\rho\sum_z\frac{|\det K_z|^2}{p_z}
 \le2\sqrt{\det\bar\rho}\sum_z|\det K_z|
 \le\prod_{j=t-m}^{t-1}q_j .
\]

若 \(\bar\rho\) 纯，所有正概率后缀态也纯，左端为零。零概率后缀不进入求和。结论量度已见后缀数据下态的平均纯化，且允许测量改变真实的后续状态。量子轨迹纯化和滤波稳定性可见相应文献。[Maassen–Kümmerer](https://arxiv.org/abs/quant-ph/0505084) · [van Handel](https://arxiv.org/abs/0709.2216)

在 PR #244 的同一旋转轴序列里，\(\eta=4/5\)，每个 Lüders 结果的 \(|\det K_{j,y}|=3/10\)，且 \(\|d\|^2=16/25\)。于是 \(\Delta_{t,m}\le(16/25)(3/5)^m\)。两位还能直接用原相邻相关 \(r=8/25\) 求和。四个后缀的概率为 \((1\pm r)/4\)，\(|\det K_z|=9/100\)，段开始的非条件态为 \(I_2/2\)。这给更紧的两位上界 \(\Delta_{t,2}\le(16/25)(3/5)^4/(1-r^2)=432/4675\)。[原旋转测量及相邻相关](https://github.com/paynebrian713-stack/BRK/blob/cd73f299ebae106ef462a490180a8a45e624c02f/research/bl01/bl01-rolling-instrument-stability-20261205.md#L74)

**非选择态的收缩可以与最大预测损失并存。** 在每个块开始时制备 \(|0\rangle\)。连续若干窗输出公平位 \(r\in\{0,1\}\)，仪器分支为 \(\mathcal I_r(\rho)=\frac12X^r\mathcal D_Z(\rho)X^r\)，其中 \(\mathcal D_Z\) 是 \(Z\) 基去相干。忽略结果后的通道把任意输入送到 \(I_2/2\)，给定结果时对角态按 \(r\) 翻转。块末测量 \(Z\) 的评分结果为 \(Y=(-1)^{\sum r_j}\)，评分仪器随后制备 \(|0\rangle\) 开始下一块。一套预定的递增块长 \(1,2,\ldots\) 保证对每个固定 \(m\) 都有任意晚的评分点，其中全史风险为 0，后缀遗失至少一枚独立公平位而风险为 1。整套仪器逐步的非选择收缩系数都是 0。这将 PR #244 所用的短窗边缘稳定条件与本稿的全史预测比较做成两个都可检验的命题。

## 5. 证据、资源和接续

上界与严格下界来自上述解析证明。名义 \(U(1)\) 读出在给定零荷热制备、原物理时钟和局域控制下运行。两个持久预测槽按先报告、再复位旧槽和写入的规则使用，每窗的读取、辅助供给、报告及废弃都按原协议计数。两种报告由同一组实际读出的信息集定义。量子位例沿用原仪器和原评分。

用有理算术检查了两组协方差包络中的 90 组有限矩阵尾界、旋转量子位的 45 组全史与后缀风险比较及 2046 条行列式递推，还有奇偶性反例的 36 组后缀比较。量子位用 \((\sqrt3\,x,z)\) 表示 \(xz\) 平面的非归一化 Bloch 向量，使逐结果递推保持有理。在 \(t=3,m=2\) 上精确得到 \(\Delta_{3,2}=5120064/159300625\)，并复核了两位上界 \(432/4675\)。另用有舍入的名义正弦输出联合律作 25 个有限窗诊断，\(t=3,\ldots,7\) 时两位损失约在 \(4.50\times10^{-10}\) 到 \(4.59\times10^{-10}\) 之间。这些数值只说明所列有限例，上述解析证明给出全轮上界和实际 \(N=24\) 的严格下界。

本轮 BRK 接口返回 BL-01 研究未开放，独立形式验收和物理实测待完成。带实际读出定向 Weyl 脉冲的评分、其固定强度全截断风险、原稿 §5.4 分别有自己的证明义务。下一项可在定向协议固定一个正强度，按原协议边缘化未读旗标，检验只给原实际读数时，全史与后缀的后验差是否随保留位数衰减，并核对控制器依赖与真实相位驻留会怎样进入这个比较。[定向协议的固定强度前沿](https://github.com/paynebrian713-stack/BRK/pull/265)
