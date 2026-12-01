# Ξ v0.57 同阶径向壳的出生端存活与长滞后支付

2026-12-02（Asia/Shanghai），NS-01。推导基准 BRK main 83fc472fe255a008cf703277d0fe4a4bfb2f5799，整合 77ac953d6770c1c9750cae7122f3b401f6db53b4。直接依据 [v0.50 的峰值档](xi-v050-age-cut-removal-and-peak-band-budget-20261130.md)、[v0.51 的真实截轴伴随](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 和 [v0.52 的单对轴向终端界](xi-v052-source-scale-lag-near-axis-budget-20261201.md)。承接 [v0.56 的剩余径向配对](xi-v056-outward-radial-cancellation-20261202.md)。

## 1. 原查询与本次可支付区间

沿用黏性一、三维全空间、无外力、严格轴对称的同一有限能量强解。在 $a\le s<t\le T<T_*$ 的实际正规前缀上，固定原阈值 $\ell\ge k>0$、$F=u^\theta/r$、$H_q=(F^2-q^2)_+$、$G_\ell=\partial_z H_\ell$。原测度 $d\bar x=dx/(2\pi)=r\,dr\,dz$，原 $P_c$ 归一化、实际峰值 $m$、峰值档 $M_j=2^jm(a)$ 全部保留。对 $s\in\mathcal I_j(T),t\in\mathcal I_n(T)$，记 $g=n-j$、$d=t-s$。原幅值条件 $m(t)\ge 2^Jm(s)$ 蕴含 $g\ge J\ge1$。

固定峰值单位壳 $R_0/m(t)\le r_y\le R_1/m(t)$，其中 $0<R_0<R_1<\infty$，以及固定径向比例 $\Lambda\ge1$。同阶查询要求 $\Lambda^{-1}r_y\le r_x\le\Lambda r_y$；本步只使用上侧条件。取原终端权 $w(t,y)\in[0,1]$，在该壳内读 $\phi_t=wH_k(t)\mathbf1_{\{R_0/m(t)\le r_y\le R_1/m(t)\}}$ 并在文中记其原质量 $N_\phi(t)=\int r_y\phi_t\,d\bar y$。$P_c^w$ 用原 $w$ 所加权的临界耗散，仍有 $P_c^w\le P_c$。实际可测配对权 $c(s,t,x,y)$ 对两端空间变量分别轴对称，取值 $[0,1]$，可保留原滞后及其它筛选条件。对给定 $(s,t,x)$ 先固定所读终端，之后才沿核传播。

对于该同阶壳内满足 $d\le K2^{\gamma g}/M_j^2$ 的任意原配对子集，$K>0,\ 0\le\gamma<5$ 固定，其实际有符号功满足
$$
\boxed{\qquad
 |W_{\mathrm{part}}(a,T)|
 \le C_{G_*,\gamma}\Lambda^4R_1^6\,K\,
               2^{-(5-\gamma)J}\,P_c^w(a,T).
 \qquad}
\tag{57.1}
$$
这里 $G_*$ 是原环量上界，可直接以 $P_c$ 支配。取 $\gamma=4$ 时，允许的最大滞后为 $K2^{4g}/M_j^2$，费用按 $2^{-J}$ 衰减。这个上限可与 v0.52 的原长滞后下限同时保留，故支付的是原长滞后查询的一部分。

## 2. 真实出生端的存活因子

由 (50.1)，$d\ge c_0/m(s)^2\ge c_0/(4M_j^2)$。取 $\delta_j=c_0/(16M_j^2)$ 和 $v_0=s+\delta_j$。同一个倍增时间下界保证在 $[s,v_0]$ 上 $m(v)\le 2m(s)\le4M_j$。由 [有界 mild 解的内时平滑](https://arxiv.org/html/0709.3599v1) 及 v0.45 使用的原记录单位，有 $\|\nabla u(v)\|_\infty\le Cm(v)^2$，因为从实际过去可留出固定峰值单位时间。轴上 $b^r=0$，积分径向导数，得到该段 $b^r(v,r,z)\le \lambda_j r$，$\lambda_j=C M_j^2$。

使用 v0.51 截轴至 $r>\varepsilon$ 的真实扩散。在同一径向布朗噪声下，用独立于轴向布朗噪声的标量径向比较过程
$$
 d\bar R=(\lambda_j\bar R-1/\bar R)\,dv+\sqrt2\,dB^r
$$
从同一 $r_x>\varepsilon$ 出发并同样在 $\varepsilon$ 杀死。到任一过程先撞边界之前，局部化后比较正部 $R-\bar R$。噪声相消，实际漂移在 $R$ 处不超过 $\lambda_j R-1/R$，由局部 Lipschitz 及 Grönwall 得 $R\le\bar R$。故原过程存活至 $v_0$ 蕴含比较过程存活至 $v_0$。比较过程在正半轴上的上漂移至多线性，远端停时可去掉。

设 $\sigma_\lambda(h)=(1-e^{-2\lambda h})/(2\lambda)$，在 $\lambda=0$ 时取 $\sigma_0(h)=h$。函数 $1-\exp(-r^2/(4\sigma_\lambda(h)))$ 直接满足比较生成元的时间演化式、$r>0$ 上的初值一及非负截轴边界值。对停止过程应用 Itô 或比较，得
$$
\mathbb P(\bar\kappa_\varepsilon>v_0)
   \le 1-\exp[-r_x^2/(4\sigma_{\lambda_j}(\delta_j))]
   \le C\min(1,M_j^2r_x^2).
\tag{57.2}
$$
其中 $\lambda_j\delta_j$ 为固定量，故 $\sigma_{\lambda_j}(\delta_j)$ 与 $\delta_j$ 可比。该估计直接从实际短缓冲上得到，未来传播仍是原 $b$。

## 3. 与原轴向读数相乘

置 $L=\sqrt d+\int_s^t\|b^z(v)\|_\infty\,dv$，沿原实际轴向分段，终端第 $i$ 段长 $L$、中心 $z_i$、原质量 $N_i(t)=\int_{\text{段 }i} r_y\phi_t\,d\bar y$。对初始出生点固定的受限终端 $\psi_i$，v0.52 (52.4) 的同一估计在截轴 $v_0\to t$ 段上给
$$
 |T^\varepsilon_{v_0,t}q[\psi_i](x')|
 \le C\frac{N_i(t)}d (1+|z'-z_i|/L)^{-2}.
$$
这里 $t-v_0\ge d/2$，所选 $L$ 大于该子段的扩散及轴向漂移长度。其角核和路径矩对截轴一致。

在 $s\to v_0$ 段上令 $A=|z_x-z_i|$。当 $A\ge4L$，若 $|Z_{v_0}-z_x|\le A/2$，上述轴向权至多 $C(1+A/L)^{-2}$。其余存活路径满足 $|\sqrt2 B^z_{\delta_j}|\ge A/4$，因为实际轴向漂移位移上界不超过 $L$。存活事件包含于仅依赖径向布朗噪声的比较存活事件，后一事件和轴向布朗尾独立。故异常路径的概率至多为 $C \min(1,M_j^2r_x^2)e^{-c A^2/\delta_j}$，也可按 $C\min(1,M_j^2r_x^2)(1+A/L)^{-2}$ 支付。$A<4L$ 时只需 (57.2)。在同一个真实杀死传播上组合，再按 v0.51 的轴迹极限得到
$$
\boxed{\qquad
 |p_{t,\psi_i}(s,x)|
 \le C\frac{N_i(t)}{d}
       \min(1,M_j^2r_x^2)(1+|z_x-z_i|/L)^{-2}.
 \qquad}
\tag{57.3}
$$
这里没有假定真实存活和轴向位移独立，独立性仅用于支配它们的比较概率。无轴向权时，同样有 $\min(1,M_j^2r_x^2)N_\psi/d$ 的界。

## 4. 累计及剩余超长滞后

由 [v0.45](xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md) 的真实出生切片估计，$|G_\ell(s,x)|\le C_{G_*}M_j^5$。同阶壳上 $r_x\le\Lambda R_1/m(t)$，且角积分后物理径向测度为 $r_x\,dr_x$。用 $\min(1,M_j^2r_x^2)\le M_j^2r_x^2$ 和 (57.3) 的轴向权积分 $2L$，逐时刻对的功界为
$$
 C_{G_*}(\Lambda R_1)^4 M_j^7 m(t)^{-4}
       \frac{L}{d}N_\phi(t).
$$
各段质量相加只有 $N_\phi$。按原倍增时间下界和实际速度上界，
$L/d\le d^{-1/2}+m(t)\le C m(t)$。固定 $t$ 与出生档 $j$，所选 $s$ 的长度至多 $K2^{\gamma g}/M_j^2$。再用壳上的 $N_\phi(t)\le 2R_1^2m(t)^{-2}D_c^w(t)$，得到单档相对系数至多
$$
 C_{G_*}\Lambda^4 R_1^6 K\,2^{-(5-\gamma)g}.
$$
实际档互不相交，按 $g\ge J$ 求几何和即得 (57.1)。可以在 v0.52 的已付配对或 v0.56 的向外截除之外使用这个界，每个实际预算只付互补区域一次。

在同阶壳里尚未支付的部分满足 $d>K2^{\gamma g}/M_j^2$。由 (57.3) 的无轴向权版本、原 $\|G_\ell(s)\|_1\le 2\sqrt2 D_{k/2}(s)$ 和同一壳半径，剩余绝对功至多
$$
\frac{C\Lambda^2 R_1^4}{K}
  \sum_n P_{c,n}^w(T)
     \sum_{j\le n-J}2^{-(4+\gamma)(n-j)}
          \int_{\mathcal I_j(T)} D_{k/2}(s)\,ds .
\tag{57.4}
$$
这里 $P_{c,n}^w$ 是原接收档耗散。即使几何权改善，实际源档累积仍可能增长，(57.4) 尚未证明原目标的小性。下一项用同一旧源和终端检验这些超长滞后上的带符号差，保留真实耗散和子午漂移。并行 [终点输运薄层](long-lag-terminal-transport-reduction-20261201.md) 可用于其原接收权接口。本步任意空间配对权只作原功比较，接入端点公式须另核其空间范围。更宽接收壳及原全空间 $P_c/24+C_J$ 皆继续待证。

本步为内部解析。检查真实短缓冲、截轴比较、布朗独立性所在步骤、实际配对权及三维壳积分。独立复核和形式验收待做。在线 BRK 根契约仍为归一化周期瞬时场，原同父历史以仓库推导为依据。
