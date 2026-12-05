# BL-01｜同一 \(U(1)\) 浴的可和位移与统一局域截断

2026-12-05（Asia/Shanghai）。主线基准 ff52d0f9324b3119dc5ac2a41506e22d50c6678f。承接 PR #246，让同一次受控 Weyl 脉冲在不同距离的后继窗产生不同位移。给出对轮数和截断跨度统一的评分边缘误差、实现给定精度的局域范围及原两位风险保证。另给相邻两窗上的无衰减反例。[有限跨度及共有分支的原构造](https://github.com/paynebrian713-stack/BRK/blob/ce3bbafbacbe36582119f32902c4de1312ff9f9f/research/bl01/u1-finite-span-weyl-rolling-stability-20261205.md)

## 1. 有限局域脉冲与精确输出律

保持原零荷热态、\(\beta=2\pi\)、\(X_j=J(f_j)\)、\(f_j=f(\cdot-2j)\)、\(\nu=1/2\)、\(\lambda=\varphi_\beta(X_j^2)^{-1/2}\) 和原两位滚动写入。\(I_j=(2j-3/4,2j+3/4)\) 是原读出区间。定义无量纲的角度响应

\[
 \psi_N(t)=\sin(2P_N(\nu\sin t)),
\]

其中 \(P_N\) 是原 \(\tfrac12\arcsin\) 截断，\(\psi_\infty(t)=\nu\sin t\)。设 \(d=(d_\ell)_{\ell\ge1}\) 是预定的无量纲位移序列。对任意有限 \(M\ge1\)，在第 \(j\) 次读出 \(Y_j=y\) 后，用与 PR #246 相同的有界辅助控制执行权重 \(p_j=\sin^2\theta_j\)、\(\theta_j\in[0,\pi/2]\) 的 \(W(yg_j^{(M)})\) 共轭，其中

\[
 g_j^{(M)}=\frac{1}{\lambda\int |f'|^2}
                 \sum_{\ell=1}^{M}d_\ell f'_{j+\ell}.
\tag{1}
\]

施加位置在包住 \(I_{j+1},\ldots,I_{j+M}\) 的有界区间，早于下一窗的读出。每次只用刚写入的一位来控制方向。辅助位以 \(|0\rangle\) 开始，生成元 \(S_{j,y}^{(M)}=|1\rangle\langle0|\otimes W(yg_j^{(M)})+|0\rangle\langle1|\otimes W(yg_j^{(M)})^*\) 自伴且平方为 \(\mathbf1\)。施加 \(\exp(-i\theta_j S_{j,y}^{(M)})\) 后丢弃辅助位。由 Weyl 关系，激活分支把 \(X_{j+\ell}\) 的输入平移 \(y d_\ell/\lambda\)。参与多个窗的是这一次共轭的共同分支。[U(1) 局域网、Weyl 关系和零荷热态](https://arxiv.org/html/1109.2064v3)

在任一有限历史中，按真实 Kraus 顺序把 Weyl 因子移到乘积左端，累加它们对后续效应的标量平移。计算分支概率时，左端单位算子与其伴随相消。余下的效应是原共同交换谱的函数。以 \(X=x\) 表示该共同谱，\(Z_j=0,1\) 标记附加脉冲分支，\(B_j=Z_jY_j\)。给定 \(x\) 后按真实顺序用下式生成：

\[
 \begin{aligned}
 \mathbb E[Y_i\mid x,Y_{<i},Z_{<i}]
   &=\psi_{N_i}\!\left(\lambda x_i+\sum_{\ell=1}^{i}d^{(M)}_\ell B_{i-\ell}\right),\\
 \mathbb P(Z_i=1\mid x,Y_{\le i},Z_{<i})&=p_i,\qquad B_i=Z_iY_i,
 \end{aligned}
\tag{2}
\]

其中 \(d^{(M)}_\ell=d_\ell\mathbf1_{\ell\le M}\)。最后对未读的 \(Z\) 求和。\(X\) 只在起点按原热态的共同谱给定，原谱的时间相关性全部保留。这是同一物理历史的输出律，装置可读取的持久预测状态依旧由两位 \(Y\) 给出。

## 2. 扰动响应的可和条件

对所有有限角度阶数及理想角度有 \(|\psi_N|\le\nu\)。另有统一 Lipschitz 常数 \(\nu\)。因为 \(2P_N\) 的导数在 \(|z|\le\nu\) 时介于 \(0\) 和 \((1-z^2)^{-1/2}\) 之间，所以

\[
 |\psi'_N(t)|\le\frac{\nu|\cos t|}{\sqrt{1-\nu^2\sin^2 t}}\le\nu .
\tag{3}
\]

比较两套脉冲和读出日程 \((d,p_i,N_i)\)、\((\tilde d,\tilde p_i,\tilde N_i)\)，其中实际局域位移序列可各自有限截断。初态和 \(X\) 取同一共同律，\(p_i,\tilde p_i\le\bar p\le1\)。设

\[
\begin{aligned}
a_\ell&=\nu\min\{1,\max(|d_\ell|,|\tilde d_\ell|)\},&
a_0&=0,\\
A&=\sum_{\ell\ge1}a_\ell,& K&=\bar p A,\\
\delta_i&=\tfrac12\sup_t|\psi_{N_i}(t)-\psi_{\tilde N_i}(t)|,&
z_i&=|p_i-\tilde p_i|,\\
b_i&=\delta_i+
\sum_{\ell=1}^{i}\left[
\frac{\nu}{2}|d_\ell-\tilde d_\ell|\tilde p_{i-\ell}
+a_\ell z_{i-\ell}\right].
\end{aligned}
\tag{4}
\]

这里第 \(i\) 窗的读出误差 \(\delta_i\) 和第 \(i\) 次脉冲误差 \(z_i\) 有不同进入时刻。约定 \(k_\ell=\bar p a_\ell\)，\(Q=\sum_{n\ge0}k^{*n}\)，卷积为非负整数上的因果卷积，\(k^{*0}\) 是在 0 的单位质量。

**命题。** 若 \(A<\infty\) 且 \(K<1\)，则对任意有限历史和任意预先指定的非空结果集 \(I\)，两套实际输出律的边缘满足

\[
 \|P_I-\tilde P_I\|_{\rm TV}
      \le\sum_{i\in I}(Q*b)_i
      \le \frac{|I|\sup_{i\le\max I} b_i}{1-K}.
\tag{5}
\]

同一位移和读出日程下，若只更改第 \(j\) 次脉冲概率 \(\Delta p_j\)，则

\[
 \|P_I-\tilde P_I\|_{\rm TV}
 \le|\Delta p_j| \sum_{\substack{i\in I\\i>j}}(Q*a)_{i-j},
 \qquad \sum_{n\ge1}(Q*a)_n=\frac A{1-K}.
\tag{6}
\]

### 证明

固定共同谱 \(x\)，在每个窗分别用同一枚均匀数抽取两套输出，用另一枚同一均匀数抽取两套激活标志。令 \(u_i\) 是给定 \(x\) 时两输出的分歧概率，\(w_i\) 是两个 \(B_i\) 的分歧概率。两个均匀数独立，故

\[
 w_i\le z_i+\min(p_i,\tilde p_i)u_i .
\]

固定两套过去，先以 \(\tilde B\) 替换 \(B\)，再以 \(\tilde d\) 替换 \(d\)，最后替换同输入上的读出阶数。由 (3) 和 \(|\psi_N|\le\nu\)，一项不同的 \(B_{i-\ell}\in\{-1,0,1\}\) 至多带来 \(a_\ell\) 的二值输出 TV 差。替换位移时，当前相位差至多为 \(\sum_\ell |d_\ell-\tilde d_\ell|\,|\tilde B_{i-\ell}|\)。参考的激活概率给出 \(\mathbb E[|\tilde B_j|\mid X=x]=\tilde p_j\)。因此

\[
 u_i\le \delta_i+
    \sum_{\ell=1}^{i}\left[
        a_\ell w_{i-\ell}+
        \tfrac{\nu}{2}|d_\ell-\tilde d_\ell|\tilde p_{i-\ell}\right]
 \le b_i+\sum_{\ell=1}^{i}k_\ell u_{i-\ell}.
\]

由 \(k_0=0\)，在任意有限前缀逐次展开得到 \(u_i\le (Q*b)_i\)。所有项非负，\(\sum Q_n=\sum_{h\ge0}K^h=(1-K)^{-1}\)。对 \(I\) 中存在任一分歧取并集，再对共同 \(X\) 积分，得 (5)。只更改一次脉冲时，\(b_i=a_{i-j}|\Delta p_j|\) 对 \(i>j\)，其余为零，给出 (6)。该条件直接控制指定输出，不要求给热谱的时间相关性另加衰减前件。

## 3. 跨截断范围的误差界

设底层位移 \(d\) 绝对可和，\(T_M=\sum_{\ell>M}|d_\ell|\)。取 \(a_\ell=\nu\min(1,|d_\ell|)\) 作为所有截断比较的统一上界，且 \(K=\bar p\sum a_\ell<1\)。固定相同 \(p_i,N_i\)。任意 \(L\ge M\) 和任意有限 \(I\) 都有

\[
 \|P_I^{(M)}-P_I^{(L)}\|_{\rm TV}
     \le \frac{|I|\nu\bar p}{2(1-K)}\,T_M .
\tag{7}
\]

这是 (5) 中 \(\delta_i=z_i=0\)、逐窗位移差只来自尾项的情形。对每个有限 \(I\)，一旦 \(L\ge\max I\)，其输出边缘已由 (2) 精确确定。由因果边缘化，这些结果定义了一族相容的目标边缘 \(P_I^{(\infty)}\)，(7) 同样适用。这里实际执行的协议都有有限截断。

例如 \(d_\ell=2^{-\ell}\) 时，\(\sum |d_\ell|=1\)、\(a_\ell=\nu2^{-\ell}\)，在 \(\bar p\le1\) 下有 \(K=\nu\bar p\le1/2\)。令 \(\rho=(1+\nu\bar p)/2\)，直接解 \((Q*a)=a+k*(Q*a)\) 得

\[
 (Q*a)_n=\tfrac{\nu}{2}\rho^{n-1}\quad(n\ge1),\qquad
 T_M=2^{-M}.
\tag{8}
\]

所以，固定最多 \(s\) 个评分窗与允许 TV 误差 \(\varepsilon>0\)，只需选正整数 \(M\) 使 \(s\nu\bar p\,2^{-M}/[2(1-\nu\bar p)]\le\varepsilon\)。这个 \(M\) 对评分时刻和全部有限轮数通用。每窗附加生成元积分范数至多 \(\theta_j=\arcsin\sqrt{p_j}\)，每次一只随后丢弃的辅助位。固定 \(s,\bar p\)，精度提高时，所需局域区间长度 \(2M-1/2\) 至多按 \(\log(1/\varepsilon)\) 增长。资源前件是能在下一次读出前于整个该区间施加一次有界控制。

## 4. 固定两位的原平方风险

参考取无位移原理想角度。对于采用 \(N=24\) 的实际日程，记 \(D_*=\sum_{\ell\ge1}|d_\ell|\)。用同一共同谱和同一读出均匀数，参考读出直接只依赖 \(x_i\)，因此任意有限 \(I\)，在全部有限截断上有更直接的预算

\[
 \|P_I^{(M)}-\bar P_I\|_{\rm TV}
      \le |I|\left(\delta_{24}+\tfrac{\nu}{2}\bar p D_*\right),\qquad
 \delta_{24}=\frac1{3\cdot2^{50}} .
\tag{9}
\]

这是逐项以 (3) 比较 \(\lambda x_i+\sum_\ell d_\ell^{(M)}B_{i-\ell}\) 与 \(\lambda x_i\)，再用 \(\mathbb E[|B_j|\mid X=x]=p_j\) 得出的。不需支付参考侧的滞后反馈。

沿用原 \(\Delta=G-D>H=(q-r^2)^2/(1-r^2)>g_*=(4096\cdot3^{18})^{-1}\) 和两位固定报告，取参考均方校准误差 \(s_{\rm report}\le H/32\)。用 \(|I|=3\) 分别控制旧对加目标、新对加目标两条边缘。若

\[
 \bar p D_*\le H/16 ,
\tag{10}
\]

则 \(24(\delta_{24}+\tfrac{\nu}{2}\bar p D_*)+s_{\rm report}< H/2\)，其中 \(\nu=1/2\) 且 \(24\delta_{24}<g_*/32\)。代回原两条平方风险不等式，**对任意有限截断、任意有限轮数和全部这些脉冲日程，两位报告相对留旧两位和只知最新一位的最优报告，都至少降低 \(H/2\) 的期望平方风险。** 两个基准使用实际协议的同一评分结果。预算在 (10) 中使用的是位移总量。[原名义风险余量](https://github.com/paynebrian713-stack/BRK/blob/625ee6bca101131592dded56c2eba847245f4718/research/bl01/u1-rolling-two-bit-20261202.md#L59-L104) · [原两个风险不等式](https://github.com/paynebrian713-stack/BRK/blob/25f541adcfd9940dcca05de08038ac26ef1e23b8/research/bl01/bl01-rolling-prediction-condition-20261205.md#L12-L40)

预热两次，\(J\) 个评分窗且末窗写入时，原读出为 \(J+2\) 次，槽复位为 \(J\) 次，附加脉冲最多 \(J+1\) 次。只保留两个预测槽，总生成元积分范数至多 \((J+2)\pi/12+\sum_{j=0}^{J}\theta_j\)。固定目标精度时可先选统一的有限局域范围，再对每个实际前缀支付其操作总量。这里还假定给定时钟、即时报告及不可回流的丢弃端。

## 5. 固定评分宽度仍会遇到截断失败

取平坦位移 \(d_\ell=\pi/2\)，只在读出 \(Y_0\) 后安排一次脉冲，其激活权重固定为 \(p>0\)。对任意短截断 \(M\)，比较长截断 \(L=M+2\)，取相邻两窗 \(i=M+1,i+1\)。短截断上的这两个观测沿原角度读出，长截断在激活分支上同时平移 \(Y_0\pi/2\)。由于 \(\psi_N(t+u\pi/2)=u\sin(2P_N(\nu\cos t))\)，两个观测的乘积期望在激活分支上转成余弦响应乘积，符号 \(Y_0\) 消去。

用理想读出算，令 \(\tau=\lambda^2 C(2)<0\) 为相邻归一化场协方差。正弦和余弦的两个相关矩之差是

\[
 \nu^2 e^{-1}(\cosh\tau-\sinh\tau)
       =\nu^2 e^{-1-\tau}\ \ge\ \nu^2/e .
\]

角度截断给 \(\|\psi_{24}-\psi_\infty\|_\infty\le2\delta_{24}\)，该界也适用于平移后的响应。逐因子替换，两项有限角度矩各偏离理想至多 \(4\delta_{24}\)。\(|Y_iY_{i+1}|\le1\)，由矩差给 TV 下界

\[
 \|P^{(L)}_{\{i,i+1\}}-P^{(M)}_{\{i,i+1\}}\|_{\rm TV}
 \ge \frac p2\left(\nu^2/e-8\delta_{24}\right)>0 .
\tag{11}
\]

这个正下界对一切 \(M\) 成立。因此在平坦剖面上，把截断放得更远仍会留下两邻窗可观测的差异。\(p\) 可以任意小；所选评分窗始终只有两个相邻结果。

## 6. 证据与接续

证据是局域有界控制、真实 Kraus 顺序、共同谱条件耦合和同一实际律上的平方风险推导。用有理分段响应做诊断，核对了 16 组共享分支时序、328 组边缘上的三种误差预算、4 组相邻窗反例及 120 项几何响应系数。Dobrushin 型依赖系数与长记忆链的比较理论已有研究，本轮将可和响应绑定到原 Weyl 仪器及两位评分。BRK 本轮未返回 BL-01 的契约与前沿，独立形式验收、装置实验和完整文献比较待完成。[Fernández 与 Maillard，长记忆链的遗忘条件](https://arxiv.org/abs/math/0305026)

下一项可考察更弱的相位尾条件，或直接用热谱估计按评分事件取平均后仍保留的有符号尾项。应同时给出可验证的控制资源。全浴状态混合、任意非对易扰动、非交换量子评分和原 §5.4 各有独立义务。
