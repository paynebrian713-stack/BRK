# 速度变化估计｜真实解与固定高源标签

供[主稿第 4 节](proof.md)使用。第一条引理不需要首次奇异假设。第二条使用 [#414 原标签的能量估计](../paired-production-review-20261214/renewal.md)，不对标签另行假设三维动能界。所有 \(C\) 可吸收固定的角向因子。

## 引理一　真实速度在固定点和轴向区间上的变化

令 \(e(v)=\|\nabla u(v)\|_{L^2(\mathbb R^3)}^2\)。对主稿的所有互不相交环 \(\rho=\rho_j<r\le 2\rho_j\) 同时存在非负 \(e_j\)，有
\[
 \sum_j e_j(v)\le C e(v).
 \tag{V1}
\]
对任意 \(t\ge a,\ 0<\tau\le a/4\)，令 \(d_j=\int_{t-2\tau}^t e_j(v)dv\)。在该环存在非负轴对称函数 \(A_j,B_j\)，满足
\[
 \begin{split}
 \sup_{t-\tau\le s\le t}|u(s,x)-u(t,x)|&\le A_j(x)+B_j(x),\\
 \int A_j^2d\mu &\le C d_j,\qquad
 \sup_{\mu(F)\le C_0\rho^3}\int_F B_j d\mu \le C\rho d_j .
 \end{split}
 \tag{V2}
\]
取 \(C_0=20\) 足够。还可在此环删去总宽度至多 \(C_\delta d_j\) 的半径，使其余半径在**全部** \(s\in[t-\tau,t]\) 及所有轴向区间 \(I\) 上满足
\[
 \left|\int_I (u^r(s,r,z)-u^r(t,r,z))dz\right|
 \le\delta(1+|I|/r).
 \tag{V3}
\]
证明如下。用三维 Hardy–Littlewood 空间极大算子 \(M\)，\(\mathbb P\) 为 Leray 投影，\(F=(u\cdot\nabla)u\)。定义
\[
 e_j(v)=\int_{\rho<r\le2\rho}(M|\nabla u|)^2dx
  +\rho^{-1}\sup_{|E|\le 2\pi C_0\rho^3}\int_E M|\mathbb PF|dx .
\]
空间极大算子和投影的 \(1<p<\infty\) 强型界分别见 [Tao 247A 讲义 3 §1](https://www.math.ucla.edu/~tao/247a.1.06f/notes3.pdf) 和[讲义 4 §2 的 Calderón–Zygmund 估计](https://www.math.ucla.edu/~tao/247a.1.06f/notes4.pdf)。投影的矩阵元由恒等算子和二阶 Riesz 乘子组成。

### 为什么非线性项可以跨半径求和

第一项用环不交和 \(M\) 的 \(L^2\) 界。对第二项，把 \(F\) 限制到 \(2^k<|F|\le2^{k+1}\)，记该层为 \(F_k\)，体积 \(b_k\)。对每环，分别用 \(L^2,L^{4/3}\) 界和 Hölder，得到
\[
 \rho^{-1}\sup_{|E|\le 2\pi C_0\rho^3}\int_E M|\mathbb PF_k|dx
 \le C2^k\min(\rho^{1/2} b_k^{1/2},\rho^{-1/4} b_k^{3/4}).
\]
以 \(\rho=b_k^{1/3}\) 分界，两侧均为几何级数，合计至多 \(C2^k b_k^{2/3}\)。若 \(G^*\) 表示 \(|G|\) 的递减重排，分层积分及 \(F^*(2s)\le u^*(s)(\nabla u)^*(s)\) 给
\[
 \sum_k2^k b_k^{2/3}
 \le C\int_0^\infty s^{-1/3}F^*(s)ds
 \le C\left(\int_0^\infty s^{-2/3}u^*(s)^2ds\right)^{1/2}
         \|\nabla u\|_2 .
\]
重排不等式只需去掉各自体积至多为 \(s\) 的上层。第一步可将 \(b_k\) 放大为 \(|\{|F|>2^k\}|\) 再对幅度分层。最后括号中的积分至多为
\(C\sum_k2^{2k}|\{|u|>2^k\}|^{1/3}\)。对 \(\min((|u|-2^{k-1})_+,2^{k-1})\) 应用三维齐次 Sobolev 界，其 \(L^6\) 范数平方控制对应求和项，梯度分别落在互不重叠的幅度层，故合计由 \(C e(v)\) 控制。先用有限层，再由 \(L^{3/2}\) 收敛及强型界取极限，得 (V1)。此处用到了 \(u\) 与 \(\nabla u\) 的乘积，直接对每环各用全局 \(L^{3/2}\) 界会丢失求和性。

### 时间和空间上确界

固定环，在 \([t-2\tau,t-\tau]\) 选 \(s_0\) 使 \(\tau e_j(s_0)\le d_j\)。从 \(s_0\) 写真实解的 Duhamel 公式。由热核及其一阶导数的径向可积包络，
\[
 |e^{l\Delta}u(s_0)-u(s_0)|\le C\sqrt l\, M|\nabla u(s_0)|,\qquad
 |e^{l\Delta}\mathbb PF(v)|\le C M|\mathbb PF(v)|.
\]
第一式是从零到 \(l\) 积分 \(\nabla K_s*\nabla u(s_0)\)，逐层估计核得到 \(Cs^{-1/2}\) 因子。对窗口中的每个时刻都与 \(s_0\) 比，故可取
\[
 A_j=C\sqrt\tau M|\nabla u(s_0)|,\qquad
 B_j=C\int_{t-2\tau}^t M|\mathbb PF(v)|dv
\]
再限制到环上。两者满足 (V2)。轴对称保证这些模长和极大函数可用 \(r,z\) 表达。若需联合可测的选择，可改用 \(s_0\) 在该段的平均上界，即先平均 \(C\sqrt\tau M|\nabla u(s_0)|\) 再用 Jensen，所得界相同。

把轴向按长度 \(\rho\) 切格。任意 \(I\) 与至多 \(2+|I|/\rho\le2(1+|I|/r)\) 格相交。对 \(A_j\) 的单格积分先平方，再沿半径对格上确界积分，得到至多 \(\rho\int A_j^2drdz\le C d_j\)。对 \(B_j\) 则在每个半径选一格使格积分逼近上确界，所选格并集的体积至多 \(2\rho^3\)（用 \(\mu\)）。故格上确界沿半径的积分至多 \(C d_j\)。可先只选有限格、遇相等取序号最小者，再单调取极限。最后用 Chebyshev，坏半径宽度至多 \(C(\delta^{-2}+\delta^{-1})d_j\)，得 (V3)。

## 引理二　同一高源标签的差场

固定主稿中满足 (10) 且未触发 (11) 的块、环和接收时刻 \(t>q_n\)。令 \(\tau=\tau_{nj}\)，\(J_t=[\max(q_n,t-\tau),t]\)，\(D=G-g_n^+\) 为这个块的差涡量（本附录的 \(D\) 与主稿的密度费用分开）。记 \(U_D=U-U_g\)。则
\[
 \begin{split}
 \sup_{s\in J_t}|U_D(s)-U_D(t)|&\le A+B,\qquad
 \|A\|_{2,\mu}\le C_K N^2\Lambda^{-1/4},\quad
 \|B\|_{3/2,\mu}\le C_K N^{-1}\Lambda^{-1/4},\\
 \sup_{s\in J_t,I}\frac{|\int_I r(U_D(s)-U_D(t))dz|}{1+|I|/r}
 &\le C_K N^{-1/3}\qquad (\rho<r\le2\rho).
 \end{split}\tag{V4}
\]
这里 \(I\) 为任何有限轴向区间。第一式在整个半平面成立，第二式只用于该环。允许舍去零测集。

### 物理测度下的椭圆估计

在 \(\mathbb R^4_y\times\mathbb R_z\) 上取 \(r=|y|\)，\(P=(-\Delta_5)^{-1}\)。物理测度对应 \(r^{-2}dy\,dz\)，略去固定角因子。对 \(p=2,3/2\)，下列两算子在 \(L^p(r^{-2}dy\,dz)\) 有界
\[
 \nabla_5^2 P H,\qquad \nabla_5 P(H/r).
 \tag{V5}
\]
给出直接证明以核对轴附近。把输出、输入分别分在四维半径约为 \(R,L\) 的倍减环（用全部整数）。若两半径相当，第一算子用无权五维 Calderón–Zygmund 界。第二算子在距离 \(\le C R\) 用核 \(C R^{-1}|X|^{-4}\) 的 \(L^1\) 界，在轴向距离 \(>C'R\) 部分对输入环的四维体积和轴向尾核积分。两边的绝对行、列积分均有界，可用 Schur 估计。相当的权重可直接比较。

若相隔至少四倍，第一算子核沿轴积分后至多 \(C/\max(R,L)^4\)，第二算子至多 \(C/(L\max(R,L)^3)\)。用轴向 Young 再用四维 Hölder，第一算子从 \(L\) 环到 \(R\) 环的加权范数至多
\[
 C\,R^{2/p} L^{4-2/p}/\max(R,L)^4.
\]
第二个再乘 \(\max(R,L)/L\)。按两环序号之差求和，两侧都是收敛的几何级数，因 \(2/p>0,\ 3-2/p>0\)。离散 Young 完成 (V5)。这也给出轴对称标量和旋转协变向量输入所需估计。

### 差涡量的时间导数

令 \(\mathbf b\) 为真实子午速度的五维提升，\(Q=\min((f/r)^2,L_n)\)。沿用 [#414 低帽证明](../paired-production-review-20261214/renewal.md) 有
\[
 \sup_{J_t}\|D\|_{2,\mu}^2+
 \int_{J_t}\big(\|\nabla D\|_{2,\mu}^2+\|Q\|_{2,\mu}^2\big)dv
 \le C h_n^{-3/2}=:\mathcal B_n .
\]
这里可舍掉原估计里的趋零因子。真实方程给
\[
 \partial_tD=\Delta_5D-\operatorname{div}_5(\mathbf b D)
                      +2(u^r/r)D+\partial_z Q.
\]
五维散度比物理散度多 \(2u^r/r\)。令 \(H=P D\)，则
\[
 \partial_t\nabla_5 H
 =\underbrace{-\nabla_5D+\nabla_5P\partial_z Q}_{F_2}
 +\underbrace{-\nabla_5 P\operatorname{div}_5(\mathbf bD)
             +2\nabla_5P(u^rD/r)}_{F_{3/2}} .
 \tag{V6}
\]
可先用光滑逼近。为明确低频，\(\nabla_5H\) 可用紧支撑光滑输入在物理 \(L^2\) 下逼近，二阶导数按 (V5) 收敛，梯度用物理三维齐次 Sobolev 对其模长取 \(L^6_\mu\) 极限。其势只差常数。对 (V6) 的积分形式施加 \(-\Delta_5\) 得恒等式。可能相差的整空间调和向量属于物理 \(L^6+L^2+L^{3/2}\)，必为零。事实上，半径 \(L\) 的五维球在任一固定中心对每个 \(L^p(r^{-2}dy\,dz)\) 分量的绝对均值至多 \(C L^{-3/p}\) 乘其范数（充分大 \(L\)），再用调和均值性。原标签在正则前缀上的弱方程由同一能量逼近给出，带权局部可积性亦保证五维分布意义。点位取 (V6) 在时间上绝对连续的代表，端点可用局部连续势的差值。标签初值处 \(U_g=0\)。

由 (V5)、物理 Hölder、真实动能和 (11) 未触发，
\[
 \begin{split}
 \left\|\int_{J_t}|F_2|dv\right\|_{2,\mu}
   &\le C\sqrt{\tau\mathcal B_n},\\
 \left\|\int_{J_t}|F_{3/2}|dv\right\|_{3/2,\mu}
   &\le C\sqrt{\mathcal B_n}\int_{J_t}\|u\|_{6,\mu}dv
   \le C\sqrt{\tau\mathcal B_n E_0}\,N^{-3}.
 \end{split}
\]
由 \(\tau\le K N\rho^3/(\Lambda^2 E_0)\) 和主稿 (10)，
\[
 \sqrt{\tau\mathcal B_n}\le C_K N^{1/2}\Lambda^{-1}
                 (\rho/\sqrt{h_n})^{3/2}\le C_K N^2\Lambda^{-1/4}.
 \tag{V7}
\]
取上述两项时间绝对积分为 \(A,B\)，用 \(U_D=-H_z\) 即得 (V4) 第一行。

### 从梯度变化回到固定的两个轴向端点

仅有第一行的空间范数无法在一根指定的直线上取迹。这里用势差，保持端点符号。对任意轴向中心 \(z_0\) 和 \(s\in J_t\)，定义二维函数
\[
 Z(x,y)=\rho\,(H(s)-H(t))(\rho x,z_0+\rho y)
 \quad\text{于}\quad Q_0=(1/2,3)\times(-2,2).
\]
因 \(x\) 远离零且 \(\mu\) 缩放为 \(\rho^3 x\,dx\,dy\)，(V6) 对所有梯度分量的估计和 (V5) 给
\[
 \|\nabla Z\|_{3/2,Q_0}
 \le C_K\Lambda^{-1/4}(N^2\sqrt\rho+N^{-1}),\qquad
 \|\nabla^2 Z\|_{2,Q_0}
 \le C\rho^{3/2}\sqrt{\mathcal B_n}\le C N^{3/2}\Lambda^{3/4}.
\]
对 \(Q_1=[1,2]\times[-1,1]\) 及 \(0<\varepsilon\le1/4\)，有
\[
 \operatorname{osc}_{Q_1} Z\le C\left(
 \varepsilon^{-1/3}\|\nabla Z\|_{3/2,Q_0}
       +\varepsilon\|\nabla^2Z\|_{2,Q_0}\right).
\]
具体地，减去 \(Q_0\) 均值后的 \(L^6\) 范数由二维 Sobolev–Poincaré 控制，半径 \(\varepsilon\) 的球均值由 Hölder 给第一项。中心值与球均值之差消去仿射函数。在单位球上减去均值和平均梯度对应的仿射函数，连续两次 Poincaré 和二维 \(H^2\) 的连续嵌入给二阶导数界，缩放回去即第二项。

取 \(\varepsilon=N^{-2}\Lambda^{-3/4}/4\)。所得上界为
\(C_K(N^{8/3}\sqrt\rho+N^{-1/3}+N^{-1/2})\)，由 (10) 至多 \(C'_K N^{-1/3}\)。在长度不超过 \(\rho\) 的轴向段上，所求积分是 \(Z\) 的两端差乘 \(r/\rho\) 并取符号。任意长段可切为至多 \(1+|I|/\rho\) 段，得 (V4) 的第二行。两个端点在全部回看时刻保持固定。
