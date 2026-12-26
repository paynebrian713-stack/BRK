# 同一份匹配下降怎样进入全部路径

2026-12-26 · NS-01 · [基准 bdccdd3](https://github.com/paynebrian713-stack/BRK/commit/bdccdd383eaead71abf2791ca0a730b76b89f6ae) · [摘要](README.md) · [全路径估计](test.md) · [分支判断](consequences.md)

探索性解析候选。以下固定一份报告，随序列取极限。只用同一父解，所有删源、读取和路径划分都在分析中进行。

## 1. 从完整配对权到实际读取位置

沿用[上次复盘 §二](../route-audit-20261226/README.md) 的三维全空间无外力、黏性一、轴对称有旋流 NS 光滑有限能量强解，无散初值属 \(H^k,\ k\ge3\)。假设有限首次奇异 \(T_*\)，取 \(0<a<T<T_*\)，非零旋流。记
\[
 d\mu=r\,dr\,dz,\quad f=u^\theta,\quad U=u^r/r,\quad
 V(t)=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad \Pi_t=W^2,\quad d\nu=\Pi_t\,d\mu\,dt,
\]
\[
 \begin{gathered}
 S=\log\frac{T_*-a}{T_*-T},\qquad
 \tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S,\qquad
 G_z=\int_a^T\|\partial_zW\|_2^2dt,\quad B=S+\int_a^T\|\nabla W\|_2^2dt,\\
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\qquad Z=1+\int_a^T M^2dt,\quad
 \kappa=B/(B+Z)\to0,\quad L=\log(1/\kappa),\quad\mathcal L=1+L.
 \end{gathered}
\]
仍需固定外带单独承担至少 \(d_0B\) 及移去固定比例 \(\delta r\) 内高源标签产生原损失至少 \(\beta B\) 的前件，常数按[原筛选](../entry-and-recent-swirl-20261225/proof.md) 的次序选定。它们未从首次奇异推出。

取[外伸稿 §1](../outward-source-return-20261225/proof.md) 的极小半径好配对族 \(\mathcal P_*\)。用 \(\xi\) 记录原配对、接收位置、二进半径档 \(R\le r<2R\)、时间格 \(j\) 等。把覆盖积分 \(\mathcal I_{\mathcal P_*}\) 写作 \(dt\,d\lambda_t^0(\xi)\)，其物理投影为 \(\chi\,d\mu\,dt,\ 0\le\chi\le C\)。简记 \(d\lambda=\Pi_t\,d\lambda_t^0dt\)。本节 \(d\lambda\) 已有一次真实四次权。

取[分解稿 (1)–(4)](../route-audit-20261226/coverage.md) 的低层版本。保留每个低层区间已经扣除余项的比例 \(\Delta_I/Q_I\)，其报告权为 \(\rho_{\rm lo}\)。记
\[
 \begin{gathered}
 A=-U,\quad D=-U_g,\quad D_h=D+N_{\delta r}[g_n],\qquad
 q=[\min(A,D)-r^{-2}]_+,\quad q_h=[\min(A,D_h)-r^{-2}]_+,\\
 l_h=(A-D_h)_+,\quad d=\min(\chi,\rho_{\rm lo}),\quad
 w=\frac{d(q-q_h)_+}{\chi l_h}\quad(0/0=0).
 \end{gathered}
\]
这里 \(g_n\) 及 \(U_g\) 是当前块的原高源标签及其速度除半径。因 \((q-q_h)_+\le l_h\) 且 \(d\le\chi\)，有 \(0\le w\le1\)。由[匹配稿 (M1)–(M2)](../route-audit-20261226/match.md) 的低层推论，
\[
       Y_{\rm lo}=\int d(q-q_h)_+\,d\nu=\int w l_h\,d\lambda\ge c_\beta' B .
 \tag{1}
\]
注意 \(d\) 在第一项是函数。以下保留逐点 \(w\)。上次也定义过每对一个平均数 \(\omega_\gamma\)，只保证完整合计相同，本次没有据此推断它与 \(w\) 在子集上相同。

**局部化。** 令 \(Y_{\rm rem}\) 为[外伸稿 (2)–(4)](../outward-source-return-20261225/proof.md) 在原四项检验后的整个有符号读数。实际上
\[
                  \int |l_h-(Y_{\rm rem})_+|\,d\lambda=o(B).
 \tag{2}
\]
这是对原估计证明的使用。单凭对子族一致的积分差不能得到 (2)。逐项核对如下。

1. 写 \(G=\omega^\theta/r,\ h_0=r\sqrt\kappa/\mathcal L,\ \mathcal T=N_{h_0}-N_{\delta r}\)。由[截断比较 (K4)](../intermediate-ring-bound-20261225/ring.md) 和[小截断 (4)–(6)](../intermediate-ring-bound-20261225/proof.md)，
\[
 |l_h-(\mathcal T G)_+|\le C\|U_g-U\|_\infty+N_{h_0}^{\rm abs}[G].
\]
第一项用有界覆盖、\(\int\Pi_t d\mu=1\) 和[标签比较 (H1)](../outer-return-rigidity-20261225/hodge.md) 得 \(o(S)\)，第二项至多 \(CB/\sqrt{\mathcal L}\)。
2. 按[近期场 (4)–(6)](../entry-and-recent-swirl-20261225/proof.md)，把 \(G(t)\) 换成同一格入口 \(s_j\) 的 \(\mathcal S(t,s_j)G(s_j)\)，差核读数的绝对误差合计至多 \(C_\rho\kappa^{3/2}\sqrt{\mathcal L} B\)。这里 \(\rho\) 是入口时间参数。再用外伸稿 (2) 的逐点误差 \(o(1)/(\kappa R^2)\)，利用 \(\sum_R|\mathcal J_R|/R^2\le C\kappa B\) 得 \(o(B)\)。\(\mathcal J_R\) 是该档的全部原保留接收时刻。
3. 外伸稿 (4) 控制原合成读数与 \(Y_{\rm rem}\) 之差的绝对值积分。全程只用 \(|x_+-y_+|\le|x-y|\)，得到 (2)。

固定一次选择
\[
 a_\xi=w\mathbf1_{\{Y_{\rm rem}>0\}},\qquad
 Y_{\rm lo}(\mathcal A)=\int_{\mathcal A} w l_h\,d\lambda .
\]
于是对任意接收子集 \(\mathcal A\)，包括同一报告算完再选的子集，一致有
\[
             Y_{\rm lo}(\mathcal A)=
               \int_{\mathcal A}a_\xi Y_{\rm rem}\,d\lambda+o(B).
 \tag{3}
\]
任意不交分区的误差绝对值之和也由 (2) 控制。对整族这和上次总量相同。也可以全篇固定 \(w=\omega_\gamma\) 重做，此时子集左侧须另用相应的平均权定义。以下各行均不自行重取正部。

## 2. 出生侧的完整等式

沿用[真实传播 (T1)–(T3)](../outward-source-return-20261225/transfer.md) 和[端点换元 (1)](../edge-return-20261225/proof.md)。核 \(k_\xi(Y)\) 是原有符号 Hodge 差核按物理测度表示后再除涡量终点半径。终端函数为
\[
 g_{t,R,j}^{\mathcal A}(Y)=\sqrt{V(t)}
       \int_{\mathcal A\cap\{R,j\}}a_\xi\Pi_t\,k_\xi(Y)\,d\lambda_t^0 .
\]
出生时刻 \(v\)、半径 \(r'\) 固定，对 \(W(v,r',\cdot)\) 的正则正水平 \(\lambda_0\)，取每个超水平连通分支的左右端 \(z_-,z_+\)。两端从相同方位出发，使用共同三维布朗运动，按真实子午漂移 \(b=(u^r,u^z)\) 和扩散系数 \(\sqrt2\) 运行。每端按自己的路径算
\[
 E=\int_v^t (u^r)_+^2dw,\quad Q=\int_v^t\frac{dw}{R_w^2},\quad
 I=\int_v^t \frac{u^r}{R_w}dw,\quad x=I-Q,\quad
 \ell=\log(R_t/r'),\qquad \Delta=\log\frac{V(v)}{V(t)} .
\]
\(R_w\) 是轨道半径，\(Y_i\) 为各端子午终点。通过原[四行条件 (3)](../outward-source-return-20261225/proof.md) 记 \(\mathcal P_i\)。在核支撑外把该端读数补零。记
\[
 T_i=\mathbf1_{\mathcal P_i}e^{x_i}g_{t,R,j}^{\mathcal A}(Y_i),\qquad i=-,+ .
\]
\(T_i\) 允许带符号。沿用原高源生产纪录 \(q_N,L_N\) 和时间权 \(\psi_j\)，\(N=N(R)\)，写
\[
 \begin{gathered}
 c^0_{R,j}=\psi_j(v)\mathbf1_{\{q_N\le v\le s_j,\ r'<\kappa^{1/3}\mathcal L R,\
                          0\le t-v\le3\mathcal L^3R^2\}},\\
 \lambda_R=L_N r'^2/\sqrt{V(v)},\qquad d\vartheta=r'dr'\,dv\,d\lambda_0,\\
 {\mathscr P}_{\mathcal A}(F)=
 \int\sum_{\rm 对}\frac1{r'}
   \sum_{R:\lambda_R<\lambda_0}\sum_j
      \int_v^T c^0_{R,j}e^{\Delta/2}\mathbb E[F]dt\,d\vartheta .
 \end{gathered}
\]
不加四次量比限制，不加额外出生半径窄带，不加 \(E\) 上限。时间格无接收时函数取零。则
\[
 \int_{\mathcal A}a_\xi Y_{\rm rem}\,d\lambda=
 {\mathscr P}_{\mathcal A}(T_- - T_+).                       \tag{4}
\]
轴向源 \(\partial_z W\) 在左端正、右端负，水平门 \(\lambda_R<\lambda_0\) 恢复源的正部求导。固定正规前缀上先按正负部使用换元。耦合只需各端的边缘分布，无额外独立性。原四项筛选若逐项核对，可按每端首次失败分割，失败端的总绝对误差由[传播 (T6)](../outward-source-return-20261225/transfer.md) 和[半径 (R2)](../outward-source-return-20261225/radius.md) 控制。另一端仍保留，不能因一端失败就删除整对。

## 3. 两种分法分别合计一次

令 \(K=(2+\epsilon_T)L,\ K'=K+\ell_T,\ \epsilon_T\ge0,\ \epsilon_T\to0,\ 0\le\ell_T=o(L)\)。依 \(\Delta\) 取三个互斥区
\[
 \mathcal V_-=\{\Delta<-\epsilon_T L\},\qquad
 \mathcal V_0=\{|\Delta|\le\epsilon_T L\},\qquad
 \mathcal V_+=\{\Delta>\epsilon_T L\}.
\]
每端独立编号 \(b_i=0,1,2\)，依次表示 \(E_i\le K,\ K<E_i\le K',\ E_i>K'\)。令 \(D_{mn}\) 为两个编号从小到大排序后等于 \(m,n\) 的事件，取 \(00,01,02,11,12,22\) 六种。即使某端读数为零，仍按两条轨道的 \(E_i\) 排序。记
\[
 P_{\tau,mn}(\mathcal A)={\mathscr P}_{\mathcal A}
  \big(\mathbf1_{\mathcal V_\tau\cap D_{mn}}(T_- - T_+)\big).
\]
这是十八个有符号合计。每一对恰好出现一次，
\[
       Y_{\rm lo}(\mathcal A)=\sum_{\tau,m\le n}P_{\tau,mn}(\mathcal A)+o(B).
 \tag{5}
\]
旧整对读数是 \(P_{0,01}\) 内再按[原半径带 (1)](../critical-cap-crossing-20261225/proof.md) 和所用排序限制的部分，接收选择须换成本稿的 \(a_\xi\)。若原窄带不容纳某项，补集照留。也可将此行按终点远近二分。相消后的 \(S_p,S_f\) 之和给整对，不能再加一份整对或终点靠近的部分。若 \(\ell_T=0\)，编号 1 为空，其他行仍然完备。

对只依一端的条件 \(H\)，另定义
\[
 P_{\mathcal A}[H]={\mathscr P}_{\mathcal A}(\mathbf1_{H_-}T_-
                                         -\mathbf1_{H_+}T_+).
 \tag{6}
\]
按 \(H\) 和补集分给两端，合计也恰为 (4)。它不依赖两端噪声如何耦合。特别取
\(H_{\rm cap}=\{|\Delta|\le\epsilon_T L,\ E\le K'\}\)，
可得到 \(00,01,11\) 在 \(\mathcal V_0\) 上的整对，加 \(02,12\) 同区的未越过 \(K'\) 端。其他端全在补集内。下面的误差界在每个被删端先取绝对值，故允许该端再受另一端事件限制。两种分法只用于交叉核对。

两个有限读数能说明量词差异。在 \(\mathcal V_0\) 内，一对落在 \(00\)，取 \(T_-=2,T_+=1\)，另一对落在 \(01\)，取 \(T_-=T_+=1\)。总功为一，旧行等于零。交换两对的编号，保持各自的读数，旧行可以等于一。这里只检验分账，未构造可实现这些数值的 NS 历史。
