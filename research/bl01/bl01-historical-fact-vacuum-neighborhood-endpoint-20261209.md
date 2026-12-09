# BL-01｜真空邻窗的极限热尾指数与端点判别

日期 2026-12-09（Asia/Shanghai）。接手基准 `20f22dfc281fcfb54d63eadbf7c7a83f293bc480`，直接前件为 [#384 的相邻真空审计](https://github.com/paynebrian713-stack/BRK/blob/adc9eeccc0e4d91a6bbfcfb062428ef03aeb8af5/research/bl01/bl01-historical-fact-paired-vacuum-audit-20261209.md)。本文给出解析推导与内部复算。

固定原 \(U(1)\) 热浴、原首读和可逆交接、\(\lambda_j=j^{-3/4}\) 及 \(K_j=\max(1,\lfloor\xi\log(ej)\rfloor)\)。对同一有限能带输出，局域真空条件化的参考热尾指数有明确上确界 \(a_\infty\)。给定任意固定邻窗数上限，最佳指数可达到，且严格低于该上确界。令邻域半径随位置增长到 \(O(\log\log j)\)，即使所有邻窗也按原列带噪，并将真空通过率和不重叠分组的密度一起计入，仍可在 \(\xi=1/(2a_\infty)\) 将原态与带噪联合态的迹距离推至 \(2\)。

## 1. 固定有限真空邻域的指数

取原间距 \(8\)、逆温度 \(2\pi\)、模板 \(f\) 及 \(g=f'\) 的振子。位置 \(i\) 的正规化协方差为 \(V_{ii}=\nu I_2\)。沿用 \(\delta=\nu/3200\) 及 \(\sup_i\sum_{k\ne i}\|V_{ik}\|<\delta\)，条件热种子方差为 \(\nu_*=\nu-\delta>1/2\)。条件位移的联合协方差为 \(V-\nu_* I\)。去相干通道是恒等与原符号酉 \(u_j\) 的混合，翻转概率为 \(p_j=\lambda_j/2\)。以上分解在每个实际有限前缀成立。原标签核对的平方风险仍为零。[有限带联合输出](https://github.com/paynebrian713-stack/BRK/pull/377) · [原种子裕量和单窗预算](https://github.com/paynebrian713-stack/BRK/blob/257d1f387d5174f93eaac5f0c245c300f49e2259/research/bl01/bl01-historical-fact-band-coherence-and-tail-20261209.md)

以 \(0\) 代表目标位的相对坐标。对有限 \(B\subset\mathbb Z\setminus\{0\}\)，令
\[
 W=V+\tfrac12 I,\qquad s=\nu+\tfrac12,\qquad C_B=V_{0B},\qquad
 D_B=C_B W_{BB}^{-1} C_B^{\mathsf T}.
\]
参考态中，给定时窗位移 \(z_i\)，局域真空旗标的成功概率为 \(s_*^{-1}\exp(-|z_i|^2/(2s_*))\)，其中 \(s_*=\nu_*+1/2>1\)。对整个 \(B\) 乘上这些似然后积分，得到真空全通过的概率 \(q_B\) 和目标正规 Gaussian 条件态的协方差 \(G_B\)：
\[
 q_B=\det(W_{BB})^{-1/2},\qquad G_B=\nu I_2-D_B,\qquad
 s^{-|B|}\le q_B\le(s-\delta)^{-|B|}.
 \tag{1}
\]
前两式直接由 Gaussian 配方和归一化得到。通过率下界由 Hadamard 行列式不等式给出，上界用 \(W_{BB}\succeq(s-\delta)I\)。Gaussian 真空读出的 Schur 补公式见 [Weedbrook 等](https://arxiv.org/abs/1110.3234)。

设 \(a(x)=\log((x+1/2)/(x-1/2))\)，\(a_B=a(\lambda_{\max}(G_B))\)，\(r_B=e^{-a_B}\)。有 \(0\preceq D_B\preceq \delta^2/(s-\delta)I\prec\delta I\)，故 \(G_B-I/2\) 严格正。其两个本征值 \(d_1\ge d_2>0\) 给出目标数分布的生成函数
\[
 \prod_{i=1}^2 (1+d_i)^{-1/2}(1-r_i z)^{-1/2},\qquad
 r_i=d_i/(1+d_i).
 \tag{2}
\]
这是正相干位移混合中的 Poisson 生成函数，\(r_1=r_B\)。若 \(r_1=r_2\)，数尾为 \(r_B^K\)。若 \(r_1>r_2\)，系数由 \(r_i^k\binom{2k}{k}/4^k\) 卷积。取第二因子零次项给下界。求上界时将第二因子次数按是否超过总次数一半分开，前半用中心二项系数的平方根界，后半用 \((r_2/r_1)^{k}\) 的几何衰减。再求尾和，得到 \(K^{-1/2}r_B^K\) 的上下同阶。两种情形的指数均为 \(a_B\)。

如果读取 \(B\) 上的整组真空／非真空结果，一个具体模式的真空位置记作 \(A\subseteq B\)。其余位置的条件成功概率逐点在 \([1-s_*^{-1},1]\) 之间。因此目标的条件数尾夹在只要求 \(A\) 真空时数尾的两个正常数倍之间。该模式的指数为 \(a_A\)。Schur 补的单调性给 \(a_A\le a_B\)。对固定 \(B\)，任何由这些二值结果决定的接受事件都只是模式的条件混合。即使接受权重随 \(K\) 改变，只要该事件通过率为正，有限多模式每个都给 \(c_B K^{-1/2} e^{-a_B K}\) 的条件尾下界。因此全真空在这组二值读出中达到最大参考尾指数 \(a_B\)。

## 2. 极限指数及有限邻域的严格差距

记 \(M_\ell=V_{0,\ell}\)（\(\ell\ge1\)）。原模板的分离协方差给
\[
 M_\ell=-\frac1{2\pi}D\sum_{h\ge1}h e^{-8h\ell}I_h^2
 \begin{pmatrix}1\\-h\end{pmatrix}(1,h)D,\qquad
 I_h=\int f(x)e^{hx}\,dx ,
 \tag{3}
\]
其中 \(D\) 为正规化的可逆对角矩阵，\(D_{11}^2=\nu/v_f,\ D_{22}^2=\nu/v_g\)。负位移的块为转置。若 \(F=\int f\)，则 \(F\le I_h\le F\cosh(h/2)\)；下界利用 \(f\) 偶和非负。分离核与式 (3) 的来历见 [原热核](u1-two-window-finite-memory-20261202.md) 和 [#384 的满秩计算](https://github.com/paynebrian713-stack/BRK/blob/adc9eeccc0e4d91a6bbfcfb062428ef03aeb8af5/research/bl01/bl01-historical-fact-paired-vacuum-audit-20261209.md#2-相邻协方差满秩与条件热尾)。

\(W\) 由这些块定义在 \(\ell^2(\mathbb Z;\mathbb R^2)\) 上，\(W\succeq(s-\delta)I\)。记 \({\cal I}=\mathbb Z\setminus\{0\}\)，定义
\[
 D_\infty=C_{\cal I}W_{{\cal I}{\cal I}}^{-1}C_{\cal I}^{\mathsf T},\quad
 G_\infty=\nu I_2-D_\infty,\qquad a_\infty=a(\lambda_{\max}(G_\infty)).
 \tag{4}
\]
这是二乘二矩阵的可算常数。具体地，令
\[
 W(\theta)=sI_2+\sum_{\ell\ge1}
       (M_\ell e^{i\ell\theta}+M_\ell^{\mathsf T}e^{-i\ell\theta}).
\]
卷积算子的 Fourier 对角化及 \(W^{-1}\) 的中心 Schur 块给
\[
 G_\infty=
 \left[\frac1{2\pi}\int_{-\pi}^{\pi}W(\theta)^{-1}\,d\theta\right]^{-1}
   -\tfrac12 I_2.
 \tag{5}
\]

对 \(v\in\mathbb R^2\)，令 \(x=W_{{\cal I}{\cal I}}^{-1}C_{\cal I}^{\mathsf T}v\)。令 \(x_B\) 为其在支撑于 \(B\) 的子空间中按 \(W_{{\cal I}{\cal I}}\) 内积作的正交投影。完成平方得
\[
 v^{\mathsf T}(D_\infty-D_B)v=\|x-x_B\|_{W_{{\cal I}{\cal I}}}^2 .
 \tag{6}
\]
若差为零，令 \(t_0=v,\ t_i=-(x_B)_i\)（\(i\in B\)），正规方程对每个 \(k>\max(\{0\}\cup B)\) 给 \(\sum_{i\in\{0\}\cup B}t_i^{\mathsf T}M_{k-i}=0\)。将式 (3) 代入第一列。这是关于 \(z=e^{-8k}\) 的解析函数的零点，幂级数由 \(I_h\le F e^{h/2}\) 得到正收敛半径。这些零点聚于零，每个 \(h\) 的系数都为零，从而
\[
 \sum_{i\in\{0\}\cup B}
    e^{8hi}t_i^{\mathsf T}D(1,-h)^{\mathsf T}=0,\qquad h=1,2,\ldots .
\]
若有非零 \(t_i\)，取最大这样的 \(i\)，除以 \(e^{8hi}\)。其它项指数衰减，最大位置上的仿射多项式因而趋于零。这要求该多项式恒为零，从 \(D\) 可逆推出 \(t_i=0\)，矛盾。因此每个有限 \(B\) 都满足 \(G_B-G_\infty\succ0\)，进而 \(a_B<a_\infty\)。

为控制可实现的近似速度，取 \(B_L=\{-L,\ldots,-1,1,\ldots,L\}\)、\(G_L=G_{B_L}\)、\(a_L=a_{B_L}\) 和 \(r_L=e^{-a_L}\)。由 #381 的 \(v_f\ge4F^2/(2\pi),\ v_g\ge24F^2/(2\pi)\) 和行和计算，令
\[
 b_h=h\cosh^2(h/2)(1/4+h^2/24).
\]
有 \(\|M_\ell\|\le \nu\sum_{h\ge1} b_h e^{-8h\ell}\)，且 \(2\nu\sum_{h\ge1} b_h/(e^{8h}-1)<\delta\)。故
\[
 S_4=2\sum_{\ell\ge1}e^{4\ell}\|M_\ell\|
 \le \frac{e^4}{1-e^{-4}}\,2\nu\sum_{h\ge1} b_h e^{-8h}
 <60\delta<s.
 \tag{7}
\]
在权重范数 \(\|y\|_4^2=\sum_{i\in{\cal I}} e^{8|i|}|y_i|^2\) 下，非对角部分的算子范数至多 \(S_4\)，因为共轭后的行和与列和都由该数控制。Neumann 级数给 \(\|x\|_4\le C|v|\)。在式 (6) 用截到 \(B_L\) 的 \(x\) 作近似，得到
\[
 0\preceq G_L-G_\infty\preceq C e^{-8L} I_2,\qquad
 0<a_\infty-a_L\le C' e^{-8L}.
 \tag{8}
\]
后一式用 \(a'(x)=-1/(x^2-1/4)\) 在此方差区间上有界。由此，\(a_\infty=\sup_{B\ \mathrm{finite}}a_B\)，而 #384 的单邻窗指数 \(a_{\mathrm v}\) 严格满足
\[
 a_\nu<a_{\mathrm v}<a_\infty
 \le a\!\left(\nu-\frac{\delta^2}{s-\delta}\right)<a_- .
 \tag{9}
\]
最后的 \(a_-\) 为 #381 取占据数 \(n_\nu-5\delta/2\) 的充分预算指数。式 (4) 是有限计算的极限，实际读出用有限 \(B_L\)。

若每块至多读 \(m\) 个邻位，记 \(a^{(m)}=\sup_{|B|\le m} a_B\)。该上确界由某个有限 \(B\) 取得。取逼近上确界的序列，先固定基数。对子序列逐个保留稳定的整数偏移，其余偏移的绝对值趋于无穷。设 \(A\) 是稳定部分，\(E\) 是趋远部分。总增量 \(D_{A\cup E}-D_A\) 由 Schur 补给出，其中残差交叉块是 \(C_E-C_AW_{AA}^{-1}W_{AE}\)。这个交叉块趋于零，因为基数有界且式 (3) 指数衰减。Schur 补的逆作为 \(W_{A\cup E,A\cup E}^{-1}\) 的角块，范数至多 \((s-\delta)^{-1}\)。故 \(a_{A\cup E}\to a_A\)，即 \(A\) 取得上确界。结合式 (8)，有
\[
 0<a_\infty-a^{(m)}\le C e^{-8\lfloor m/2\rfloor}\qquad(m\ge2).
\]
单邻位情形也有精确答案。令 \(J=\operatorname{diag}(1,-1)\)，则 \(-M_\ell J\) 为正定，且 \(-M_{\ell+1}J\preceq e^{-8}(-M_\ell J)\)，两式来自式 (3) 的正秩一和与满秩。\(M_\ell\) 的最小奇异值就是 \(-M_\ell J\) 的最小本征值，因此随距离严格下降。左右单邻位有相同奇异值，故 \(a^{(1)}=a_{\mathrm v}\)。

## 3. 对称邻域保有一致的平方根前因子

端点需要式 (2) 的 \(K^{-1/2}\) 在所有 \(L\ge1\) 上统一成立。用原模型的热方差积分
\[
 v_f=\int_0^\infty p\coth(\pi p)|\widehat f(p)|^2\,dp,\qquad
 v_g=\int_0^\infty p^3\coth(\pi p)|\widehat f(p)|^2\,dp .
\]
由于 \(p\coth(\pi p)\le p+1/\pi\)、\(|\widehat f|\le F/\sqrt{2\pi}\)，\(p<2\) 的 \(v_f\) 部分至多 \((2+2/\pi)F^2/(2\pi)<(8/3)F^2/(2\pi)\)。结合 \(v_f\ge4F^2/(2\pi)\)，高频部分给 \(v_g/v_f>4/3\)。

将 \(M_\ell\) 写作 \(\left(\begin{smallmatrix}-A_\ell&-H_\ell\\H_\ell&C_\ell\end{smallmatrix}\right)\)，其中 \(A_\ell,C_\ell>0\)，\(H_\ell\) 允许正规化符号。式 (3) 给 \(H_\ell^2\le A_\ell C_\ell\)，且对所有 \(\ell\ge1\)
\[
 \frac{C_\ell}{A_\ell}\le
 \frac{v_f}{v_g}\left[1+\sum_{h\ge2}h^3 e^{-8(h-1)}e^h\right]
 <\frac45 .
\]
括号中的余项上界为 \(3\sum_{h\ge2}h^3 10^{-3(h-1)}<27/1000\)。该级数由 \(\sum_{h\ge1}h^3 t^h=t(1+4t+t^2)/(1-t)^4\) 核对。

对称邻域的 \(U_L=C_{B_L}C_{B_L}^{\mathsf T}\) 为对角矩阵，两个对角项分别为 \(2\sum_{\ell\le L}(A_\ell^2+H_\ell^2)\) 与 \(2\sum_{\ell\le L}(H_\ell^2+C_\ell^2)\)。差至少为 \(\|U_L\|/5\)。由 \(W_{B_LB_L}\) 的谱范围，
\[
 \big\|D_{B_L}-s^{-1}U_L\big\|\le
   \frac{\delta}{s(s-\delta)}\|U_L\|.
\]
因 \(1/5-2\delta/(s-\delta)>1/6\) 及 \(A_1>0\)，\(D_{B_L}\) 的本征值差有统一正下界，\(G_L\) 的本征值差相同。故数生成函数两比率的比值 \(r_2/r_1\) 一致小于 \(1\)，式 (2) 的卷积常数可对 \(L\) 统一选取。给定全真空，写 \(t_L(K)\) 为原目标数尾，\(t'_L(K)\) 为目标经符号翻转的数尾。于是
\[
 t_L(K)\asymp K^{-1/2}r_L^K,\qquad
 t'_L(K)\asymp K^{-1/2}\quad(L,K\ge1).
 \tag{10}
\]
第二个同阶使用 \(G_L-I/2\) 夹在两个固定严格正的各向同性协方差之间。对正相干位移密度分别比较这两个端点的 Gaussian 密度，得到条件振子态在算子序上的固定常数倍夹界。再用 [#379 两个正热种子的符号翻转数尾](https://github.com/paynebrian713-stack/BRK/blob/722df841bb35adfe6cb4d7872c52132e4b7e2c83/research/bl01/bl01-historical-fact-logarithmic-noise-budget-20261209.md#2-锐符号翻转的真实数尾)。

还需要通过率衰减的粗量化 \(s<e^2\)。令 \(F_i=\|f^{(i)}\|_2\)（\(i=0,1,2\)）。长度 \(1\) 的支撑和 Poincaré 给 \(F_0/F_1\le1/\pi<1/3\)。又 \(F_1\ge\|f'\|_1=2/e>2/3\)。对原 bump，令 \(t=(1-4x^2)^{-1}\)，微分给 \(|f''|\le (8t^2+32t^3+16t^4)e^{-t}\)。用 \(t^k e^{-t}\le(k/e)^k\) 得 \(F_2<152\)。由 Parseval 及上面的 \(\coth\) 界，
\[
 \nu^2=\frac{v_fv_g}{F_1^4}
 \le\left(\frac12\frac{F_0}{F_1}+\frac1{2\pi}\frac{F_0^2}{F_1^2}\right)
       \left(\frac12\frac{F_2}{F_1}+\frac1{2\pi}\right)
 < (1/6+1/54)(114+1/6)<25 .
\]
因此 \(s<11/2<e^2\)。该粗界仅用于读出通过率的幂次。

## 4. 带噪邻窗和实际端点

对足够大的中心 \(j\)，取
\[
 L_j=\max\{1,\lceil\tfrac18\log\log(ej)\rceil\}.
\]
一块包含 \([j-L_j,j+L_j]\) 中全部位置。每个邻位读取一次真空旗标，目标读取一次可由原有限输出精确取得的溢出旗标。块报告 \(R_j=1\) 当且仅当这些旗标都通过。一块只向审计者交付一个二值结果。块内的逻辑与可顺序累积，使用一位工作记录；同一位置至多读取一次。每个局域投影 \(P\) 可由初始为 \(|0\rangle\) 的读出位、耦合 \(\exp[-i(\pi/2)P\otimes\sigma_y]\) 和读出位的计算基测量实现，单次积分控制范数为 \(\pi/2\)，每块至多 \((2L_j+1)\pi/2\)。原事实交接和核对沿用 #384 的原标签位。块报告和跨块统计属于退位审计，读取已退出位置的输出。

写 \(L=L_j,\ K=K_j,\ q=q_{B_L}\)，参考报告概率 \(A_j=q\,t_L(K)\)，仅目标翻转时的报告概率 \(B_j=q\,t'_L(K)\)。记 \(\pi_j=\prod_{k\in j+B_L}(1-p_k)\)、\(\epsilon_j=1-\pi_j\le C L_jp_j\)。最后一界来自 \(L_j=o(j)\) 与原噪声列。在实际运行态，设 \(m_j\) 为报告概率。对邻位有至少一次翻转的情况求和后，精确分拆为
\[
 m_j=(1-p_j)\pi_j A_j+p_j\pi_j B_j+E_{0,j}+E_{1,j},\qquad
 \begin{cases}
 0\le E_{0,j}\le(1-p_j)\epsilon_j r_\nu^{K_j},\\
 0\le E_{1,j}\le C p_j\epsilon_j K_j^{-1/2}.
 \end{cases}
 \tag{11}
\]
两个上界仅用邻位效果为正收缩，目标相应边缘为原热尾或符号翻转尾。混合是原同一有限前缀上全部局域通道的展开。

式 (1) 给 \(q\ge c(\log(ej))^{-\log(s)/4}\)。固定任意 \(\xi>0\) 时，\(\epsilon_j/q\to0\)、\(L_j\sqrt{K_j}\,r_\nu^{K_j}/q\to0\)，且 \(L_j r_L^{K_j}\to0\)。最后一项用 \(r_L\le r_\nu<1\)。所以式 (10)–(11) 对所有充分大的 \(j\) 给
\[
 \begin{aligned}
 \Delta_j=m_j-A_j &\asymp p_j q K_j^{-1/2},\\
 m_j &\asymp q K_j^{-1/2}(r_{L_j}^{K_j}+p_j),\\
 \frac{\Delta_j^2}{m_j} &\asymp
     \frac{q}{\sqrt{K_j}}\frac{p_j^2}{r_{L_j}^{K_j}+p_j}.
 \end{aligned}
 \tag{12}
\]
正差由 \(p_j\pi_j B_j\) 支付。参考项的减少至多 \((p_j+\epsilon_j)A_j\)。两类有邻位噪声的项均由上面的极限吸收到 \(p_j q K_j^{-1/2}\) 内。\(m_j\) 的下界用式 (11) 的前两项。

现在固定 \(\xi\ge1/(2a_\infty)\)。由式 (8) 及 \(L_j\) 的选取，\((a_\infty-a_{L_j})K_j\) 有统一上界，因此 \(r_{L_j}^{K_j}\le C_\xi j^{-1/2}\)。式 (12) 得
\[
 \frac{\Delta_j^2}{m_j}\ge
    \frac{c_\xi}{j(\log(ej))^{\beta_0}},\qquad
    \beta_0=\tfrac12+\tfrac14\log s<1.
 \tag{13}
\]
取固定不重叠分组。在每个二进壳 \([2^n,2^{n+1}-1]\) 内，用壳内半径上界 \(L_{\max,n}\) 排中心，间隔 \(2L_{\max,n}+1\)，两端留满半径。这样每壳含至少 \(c\,2^n/(1+\log(n+1))\) 个完整块。由式 (13) 每壳的证据和至少为 \(c_\xi n^{-\beta_0}/(1+\log(n+1))\)，总和发散。

给定位移，各不重叠块报告条件独立。每个位移块的协方差谱底一致大于零，由 \(\delta-\sup_i\sum_{k\ne i}\|V_{ik}\|>0\) 给出。两块之间的协方差算子范数按间距指数衰减，由式 (3) 的行和、列和估计得到，常数可对块大小统一。按块顺序，最小间距至少为块编号之差，故各块 Gaussian 最大相关系数的行和有统一界。[Gaussian 块最大相关不等式](https://fa.ewi.tudelft.nl/~veraar/research/papers/Gebelein.pdf)

用权重 \(\Delta_j/m_j\) 加总前 \(N\) 位内的完整块报告，记 \(S_N=\sum_j\Delta_j^2/m_j\)。两模型的均值差是 \(S_N\)。由上面的最大相关行和，两方差均至多 \(C S_N\)，因为每块条件成功率的方差至多报告方差，且两模型的成功率至多 \(m_j\)。中点判别给 \(d_N\ge2(1-C'/S_N)_+\)。由此对原 #381 的带宽族有新的下界区间
\[
 \boxed{\quad \frac1{2a_\infty}\le\xi<\frac1{2a_\nu}
   \quad\Longrightarrow\quad
   d_N\longrightarrow2,\qquad
   \sum_{j\ge1}(1-\mathsf F_{\mathrm{one},j})<\infty.\quad}
 \tag{14}
\]
右侧逐窗结论沿用 #381，因为 \(a_\nu\xi<1/2\)。同一批边缘的独立乘积保有统一正忠实度。式 (14) 使用同一浴的退位联合边缘。若审计同时带原标签 \(Y\)，边缘化也给这个联合距离下界。

## 5. 范围与复核

- 任意固定有限真空集合的参考指数严格低于 \(a_\infty\)。在端点，固定集合的联合旗标单块平方证据可和。确切地，式 (2) 给 \(A_j\ge c_B K_j^{-1/2}r_B^{K_j}\)，式 (11) 给 \(m_j\ge(1-p_j)\pi_j A_j\) 及 \(0\le\Delta_j\le C_B p_jK_j^{-1/2}\)（充分大的 \(j\)），所以每块证据至多 \(C_B j^{-3/2+a_B/(2a_\infty)}/\sqrt{K_j}\)。更一般地，对本稿增长的邻域，若 \(\xi<1/(2a_\infty)\)，式 (12) 给可和的逐块证据上界 \(C j^{-3/2+a_\infty\xi}/\sqrt{K_j}\)。这是所用加权判别的证据预算。任意联合测量的距离上界及最优阈值仍待证明。
- 这里确立的是固定有限真空条件的指数上确界，以及通过实际增长的邻域在该端点完成判别。每块测量次数为 \(2L_j+1\)，每块通过率和选块密度都进入发散证明。证明采用与 #384 相同的理想局域谱读出与原可逆交接；原 §5.4 命题 4、#162 的原未来探针及可逆交换的有限 Weyl 实现义务继续开放。
- 内部有理复算核查常数、有限 Schur 补和带权方差恒等式、数生成函数卷积及噪声分组。对原 bump 另做了两个分辨率的求积核对，比较式 (5) 与有限块计算，并直接检验协方差减量。实际热浴的严格性和无限轮结论来自上面的解析证明。BRK 契约与前沿接口未取得可用回执，尚无形式验收或独立同行核验。下一项可检验是否存在针对完整有限带联合输出的匹配稳定性上界。
