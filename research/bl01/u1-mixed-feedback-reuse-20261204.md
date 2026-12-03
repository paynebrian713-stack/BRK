# BL-01｜标志复用中两组平均反馈与反号差的风险预算

日期 2026-12-04（Asia/Shanghai）。解析接手基准 219c4031c74afad6e4bbcdfaf19102a3eb4bd5d6。沿用 U(1) Gaussian 浴、两位报告、独立评分探针和固定表 \(f(u,v)=pu+qv\)，\(p=-3/50000,\ q=-517/500000\)。[联合标定域](https://github.com/paynebrian713-stack/BRK/blob/df36c68aefff93c9ead6588e03f285e0dda58325/research/bl01/u1-calibration-box-20261202.md) · [PR #195 外部基准](https://github.com/paynebrian713-stack/BRK/blob/995984b290c264d4e37222a9664c8f2154cd2074/research/bl01/u1-exogenous-flips-20261203.md) · [PR #203 共用平均行时的复用界](https://github.com/paynebrian713-stack/BRK/blob/a8fcb64bc903f7b24a4d976153298133429e232c/research/bl01/u1-reused-feedback-flags-20261204.md)

## 1. 两组平均律各自变化

窗 \(j\) 写入后，读出 \(R=V_j,\ S=Z_j\)。控制器以独立、预定的概率 \(\alpha_j\) 重抽标志 \(F_j=(H_j,K_j)\)，否则复用上一次实际标志。更新为 \(U_{j+1}=H_jR,\ V_{j+1}=K_jS\)。报告在写入前生成，评分结果不进入更新。两槽以独立公平状态开始，标志初态独立于浴及装置创新。复用时序可任取 \(\alpha_j\in[0,1]\)。

各读出对的重抽行为 \(L_{j,r,s}\)。记其反号平均为 \(\pi_{j,e}=(L_{j,r,s}+L_{j,-r,-s})/2\)，其中 \(e=rs\)。总平均为 \(\pi_j=(\pi_{j,+}+\pi_{j,-})/2\)。规定 \(\pi_j\) 与初始标志律的两个边际翻转率均在 \([0.0624,0.0626]\)，并令

\[
E_{j,r,s}=\pi_{j,rs}-\pi_j,\qquad
O_{j,r,s}=(L_{j,r,s}-L_{j,-r,-s})/2,\qquad
L^\theta_{j,r,s}=\pi_j+E_{j,r,s}+\theta O_{j,r,s},\quad |\theta|\le1 .
\]

\(E\) 在读出整体反号下保持，\(O\) 变号。以有符号测度的半 \(L^1\) 范数计，要求逐窗、逐行 \(\|E\|_{\rm TV}\le\varepsilon=0.00005\)、\(\|O\|_{\rm TV}\le\delta=0.002\)。前一要求等价于两个组平均律的 TV 距离至多 \(0.0001\)。\(\theta=0\) 保留两组各自的平均律，\(\theta=1\) 使用原四行。

计入原有限脉冲、评分准备及两位报告误差后，固定表对实际最新一位最优基线，每个有限评分轮 \(t\ge2\) 的平方风险收益**严格超过 \(1.04\times10^{-9}\)**。任意有限 \(L\) 轮的总期望收益严格超过 \(L\cdot1.04\times10^{-9}\)。只用逐次绝对报告误差的通用界时，每轮仍超过 \(6.42\times10^{-10}\)。两组平均律的差异按一阶控制。在这两组平均律固定时，理想协议的收益相对 \(\theta=0\) 的绝对变化至多 \(6.84\times10^{-10}\theta^2\)。

## 2. 复用传播与两类源项

条件于同一有限浴谱，扩展状态为 \((U,V,F_{\rm prev})\)，条件分布记为 \(\mu^\theta\)。原共同交换谱保证这个条件描述可逐窗使用。全外部参考每次重抽取 \(\pi_j\)，转移记为 \(P^0_j\)，分布记为 \(\mu^0_{\rm ext}\)。实际理想转移为 \(P^\theta_j=P^0_j+\alpha_j(\mathcal E_j+\theta\mathcal O_j)\)。两种有符号核 \(\mathcal E_j,\mathcal O_j\) 都逐行零质量，行 TV 分别至多 \(\varepsilon,\delta\)。重抽丢弃输入标志，所以核只通过输入槽边缘 \(\Pi_{UV}\) 作用。特别地，

\[
\|\nu\mathcal E_j\|_{\rm TV}\le2\varepsilon\|\nu\Pi_{UV}\|_{\rm TV},
\qquad
\|\nu\mathcal O_j\|_{\rm TV}\le2\delta\|\nu\Pi_{UV}\|_{\rm TV}.
\]

记 \(a=0.501\)。PR #203 的首次重抽耦合给出，窗 \(j\) 末的单位零质量源在评分轮 \(t\) 投影到 \(i\in\{U,V,UV\}\) 的传播界为 \(g_{j,t}^i\)。重抽时刻按 \(\alpha_j\) 加权，\(\sum_{j<t}\alpha_jg_{j,t}^i\le L_i\)，其中

\[
L_U=\frac2{1-a},\quad L_V=\frac{1+a}{1-a},\quad
L_{UV}=1+\frac{1+3a}{1-a}-(3a-1).
\tag{1}
\]

该估计应用于 \(P^0\)。在首次重抽以前支付至多 1。重抽后两条参考过程共用标志，写入分歧开始按 \(a\) 收缩。

置 \(M=(\mu^\theta+\mu^{-\theta})/2,\ N=(\mu^\theta-\mu^{-\theta})/2\)。逐时刻有

\[
M'=MP^0+\alpha(M\mathcal E+\theta N\mathcal O),\qquad
N'=NP^0+\alpha(N\mathcal E+\theta M\mathcal O).
\tag{2}
\]

给定有限前缀，用 (1) 展开第二式。在该前缀内令 \(n=\sup_j\|N_j\Pi_{UV}\|_{\rm TV}\)。因 \(M_j\) 是概率分布，得到 \(n\le L_{UV}(2\varepsilon n+|\theta|\delta)\)。记 \(D=1-2\varepsilon L_{UV}>0\)，得到逐轮

\[
\|N_t\Pi_i\|_{\rm TV}\le |\theta|\delta L_i/D.
\tag{3}
\]

第一式直接与外部参考相比，使用概率分布 \(M\) 及 (3)，得

\[
\|(M_t-\mu^0_{{\rm ext},t})\Pi_i\|_{\rm TV}\le
L_i\left(\varepsilon+\frac{2\theta^2\delta^2 L_{UV}}D\right).
\tag{4}
\]

还可与保留两组平均律的 \(\mu^{\rm ev}=\mu^{\theta=0}\) 相比。此时 (2) 的 \(M\mathcal E\) 换成 \((M-\mu^{\rm ev})\mathcal E\)，右端由 (3) 驱动。先在 \(UV\) 取有限前缀上的上确界，再投影到各 \(i\)，得到

\[
\|(M_t-\mu^{\rm ev}_t)\Pi_i\|_{\rm TV}
\le \frac{2\theta^2\delta^2L_{UV}L_i}{D^2}.
\tag{5}
\]

这三个估计把整体反号差的阶数保留到了复用过程。两组平均律的差异进入该二阶项的常数。

## 3. 从条件边缘到风险

理想浴、槽与评分输出整体反号会交换 \(\theta\) 和 \(-\theta\)。因此 \(A=\mathbb E[UV],B=\mathbb E[UY],C=\mathbb E[VY]\) 在这两个协议中取值相同，可用 \(M_t\) 计算。均值 \(\mu_V=\mathbb E[V]\) 只来自 \(N_t\)，且 \(\mu_Y=0\)。由 (3) 得 \(|\mu_V|\le|\theta|v_*\)，\(v_*=2\delta L_V/D\)。

令 \(G=\varepsilon+2\delta^2L_{UV}/D\)。相对于外部参考，(4) 给 \(|\Delta A|\le2G L_{UV}\)。PR #200 给当前评分谱与完整过去块的最大 Gaussian 相关界 \(K=0.0184\)，评分条件均值的范数小于 \(1/3\)。故 \(|\Delta B|\le2G K L_U/3,\ |\Delta C|\le2G K L_V/3\)。同样的三个权重与 (5) 结合，给相对于 \(\mu^{\rm ev}\) 的二阶三矩差。外部参考有理想收益 \(I^0_{\rm ext}>2.29762\times10^{-9}\)，且 \(|C^0_{\rm ext}-q|<E_0=5.551\times10^{-5}\)。[PR #195 算术归档](https://github.com/paynebrian713-stack/BRK/blob/995984b290c264d4e37222a9664c8f2154cd2074/research/bl01/u1-exogenous-flip-check-20261203.json) · [PR #200 相关界](https://github.com/paynebrian713-stack/BRK/blob/c1207e3611e931e3bab4b3a7f60053fff6b4f14f/research/bl01/u1-readout-marginal-flips-20261203.md)

相对实际最优一位报告，精确表的风险收益是

\[
I(f)=2pB-2pqA-p^2-(C-q)^2-\frac{(\mu_Y-\mu_V C)^2}{1-\mu_V^2}.
\tag{6}
\]

用三个矩的界及 \(v_*\) 代入。与保留两组平均律的协议相比较时，先用 \(|C^{\rm ev}-q|\le E_0+2\varepsilon K L_V/3\)，再用 (5) 支付二阶矩差和 \(v_*^2\theta^2\) 偏置项，得到第 1 节的二阶系数。可见两组不同的平均律允许最新位的偏置预算保持平方量级。

实施比较仍按 PR #203 的相同标志或最大耦合。任意两重抽行的 TV 距离至多 \(\tau=2(\varepsilon+\delta)\)。记 \(d_*=\delta_{24,\max}+\xi\)，其中 \(\delta_{24,\max}=0.501^{51}/[2(1-0.501^2)]\)。其三元组 TV 上界为

\[
T=\left(1+\frac{2+4\tau}{1-a-\tau(1+3a)}\right)d_*+\sigma .
\]

令 \(s_*=2T\) 并令 \(E_C=E_0+2G K L_V/3\)。三矩的实施误差分别至多 \(s_*\)，风险扣减至多 \((2|p|+2pq+2E_C+s_*)s_*\)，而实际偏置项只付一次

\[
\frac{\left[s_*+(v_*+s_*)(|q|+E_C+s_*)\right]^2}{1-(v_*+s_*)^2}.
\]

报告用两槽、预定时钟和独立报告创新。令 \(F_Y=\mathbb E[UVY]\)。理想协议的该项只来自 \(N_t\)，由 (3) 得 \(|F_Y|\le2K\delta L_{UV}/(3D)\)。理想的 \(\max(|B|,|C|)\le K/3\)。四项带权评分均值的绝对值和因实施误差至多再加 \(s_*\)，所以报告风险扣减为

\[
\eta^2+2\eta\left(|p|+|q|+\frac K3\left(1+\frac{2\delta L_{UV}}D\right)+s_*\right).
\]

逐次绝对报告误差的通用预算可用 \(4\eta+\eta^2\)。支付以上各项时用联合的 \(\xi\le10^{-12},\sigma\le10^{-11},\eta\le10^{-10}\)，并保留原独立评分与共同局域谱条件。

## 4. 负的平均同时翻转率差可因一次复用而改变风险方向

取名义浴与脉冲。仅在窗 0 的重抽中按 \(RS=\pm1\) 选两行。两槽的单槽率都为 \(1/16\)，两行同时翻转率为 \(w_\pm=1/32\mp s/2\)，\(0\le s\le1/16\)。令 \(c=2(w_+-w_-)=-2s\)，重抽标志积的条件均值为 \(\kappa+c RS\)，其中 \(h=\mathbb E[H]=\mathbb E[K]=7/8,\ \kappa=7/8\)。窗 1 强制复用，窗 2 强制从总平均行重抽，评分轮为 \(t=3\)。与前两次开关时序相同、但窗 0 也用总平均行的参考比较。

给定谱，以 \(m_j+d_jU_j\) 记写入均值，写 \(M_U,M_V,J\) 为两槽与槽积的条件均值。窗 0 后 \(M_{U,1}=0,\ M_{V,1}=hm_0,\ J_1=c\)。复制后 \(U_2=H_0K_0Z_0,\ V_2=K_0Z_1,\ U_2V_2=H_0Z_0Z_1\)。用初始槽公平与写入创新独立可得

\[
\Delta M_{U,2}=0,\qquad \Delta M_{V,2}=c d_1 m_0,\qquad \Delta J_2=0.
\]

窗 2 重抽并进入评分轮后，\(\Delta M_{U,3}=h c d_1 m_0,\ \Delta M_{V,3}=0,\ \Delta J_3=\kappa c m_2 d_1 m_0\)。整体反号对称性保持，一位风险由 \(C_3\) 给出，而 \(C_3\) 完全相同。故收益差精确等于

\[
\Delta I_3=2p h c\,\mathbb E[d_1m_0 b_3^{\rm s}]
-2pq\kappa c\,\mathbb E[m_2d_1m_0].
\tag{7}
\]

若窗 1 改为从总平均行重抽，两槽条件均值在各步均相同，只有 \(\Delta J_3=\kappa^2d_1d_2 c\)。在 \(c<0\) 时，逐轮重抽给出严格的收益改善。以下验证复用时 (7) 的两个期望均严格负，因此这项变化的收益方向反转。

名义 \(a_j=\nu_j=1/2\)、无量纲频率为 1 时，\(d_1\in[3/7,1/2]\)，\(m_j=(3/4)(1/2)\sin S_j\)，\(b_3^{\rm s}=(1/2)\sin S_3\)，\(S_j\) 为标准化谱。用 \(R_k=\mathbb E[S_0S_k]<0\)，名义界给 \(|R_1|<1/50,\ |R_2|\ge y_-=0.00015439/0.09101>0.0016\)。原热核在名义逆温度 \(2\pi\) 时与 \(e^{-x}/(1-e^{-x})^2\) 成正比。二窗分离的距离 \(x\in[3,5]\)，因此向后再移一窗的核比为

\[
e^{-2}\left(\frac{1-e^{-x}}{1-e^{-(x+2)}}\right)^2
>\frac18(15/16)^2>\frac1{10}.
\]

非负涂抹积分给 \(|R_3|>|R_2|/10\)。[原相关核与平移范围](https://github.com/paynebrian713-stack/BRK/blob/977937dbfe1ddd7a1f5027ba88890989172026f4/research/bl01/u1-independent-score-20261202.md)

对 \(k=2,3\)，条件于 \(S_1=x\)。两端点的条件均值为 \(\beta_0 x,\beta_k x\)，\(\beta_0=R_1,\ \beta_k=R_{k-1}\)，条件协方差为 \(-z=R_k-R_1R_{k-1}\)。因此 \(|\beta_0\beta_k|\le |R_k|/4,\ z\ge|R_k|,\ z<1/100\)。设 \(D_k\) 是两端点条件方差和的一半，\(D_k\le1\)。正弦积的条件期望等于

\[
e^{-D_k}\big[-\sinh(z)\cos(\beta_0x)\cos(\beta_kx)
+\cosh(z)\sin(\beta_0x)\sin(\beta_kx)\big].
\]

加权余弦积的均值至少为 \(3/7-(\beta_0^2+\beta_k^2)/4>3/7-1/5000\)，加权正弦积的绝对均值至多 \(|\beta_0\beta_k|/2\)。用 \(\cosh(z)<101/100\) 与 \(e^{-D_k}>1/3\)，得到 \(\mathbb E[d_1\sin S_0\sin S_k]<-|R_k|/10\)。故 (7) 对 \(s>0\) 严格负。

在 \(s=1/16\) 时，仅第一项便给名义理想收益降幅下界 \(2|p|h(1/8)(3/4)(1/4)y_-/100\)。实际有限 \(N=24\) 比较中，两套协议分别将三个写入和当次评分换成有限脉冲，每次 TV 至多 \(\delta_{24}=2^{-50}/3\)。固定表与重新最优一位基线的合计风险差至多付 \(64\delta_{24}\)，所以实际收益降幅仍严格超过 \(4.1\times10^{-11}\)。式 (7) 也适用于名义有限脉冲，且在固定平均行时对 \(s\) 精确线性。这个严格的一阶效应因而也出现在正面定理允许的小组差内。

## 5. 资源与证据

报告端持久保存两位，复用控制端另保存上一对实际翻转标志。预定开关、重抽随机源、两窗预热、每轮独立探针及局域耦合分别计费。报告器只读当前预测位。

证据为解析推导、有理数区间复算和 48 项有限评分比较。枚举用人工谱路径核对反号映射及两类边缘误差，并另行核对方向反转的代数恒等式。任意有限轮的统一界由 (1)–(5) 证明。BRK 当前连接未公开 BL-01 契约与前沿，形式内核验收及独立同行复核待做。[复算脚本](verify_u1_mixed_feedback_reuse.py) · [算术归档](u1-mixed-feedback-reuse-check-20261204.json)

下一项利用 (7) 所示的跨轮路径，找出平均同时翻转率差的一阶响应的更紧上界。原 §5.4、直接浴依赖和非交换测量仍各有独立义务。
