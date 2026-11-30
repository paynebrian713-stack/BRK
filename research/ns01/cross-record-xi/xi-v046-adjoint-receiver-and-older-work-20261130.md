# Ξ v0.46 同一首达接收终点的回溯余额与净正功

2026-11-30（Asia/Shanghai）。NS-01，推导基准 main 5cea870a612381904323be8c50bd97c3342f45fa。直接输入为 [Ξ v0.42 的精确峰值首达](xi-v042-exact-peak-cover-and-heat-age-selection-20261130.md)、[Ξ v0.43 的有界热龄源小窗](xi-v043-bounded-age-swirl-source-and-labelled-arrival-20261130.md)、[Ξ v0.44 的原接收区](xi-v044-same-window-local-work-and-cancellation-20261130.md)、[Ξ v0.45 的真实出生筛选](xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md)、[Ξ v0.29 的局部余额](xi-v029-receiver-cutoff-local-critical-share-20261129.md) 及 [NS-144](../radial-stretch/NS-144-conservative-vorticity-hardy-20261128.md)、[NS-154](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)、[NS-155](../radial-stretch/NS-155-two-clock-memory-20261129.md)。

本轮从 v0.44 的同一个包围接收权及终端出发，用原子午漂移向过去求接收权。这个权消去局部余额的边界通量。有限环量与三维热平滑给出起点旋流库存的统一衰减。由此将 v0.45 的实际较早来源净正功定位到一个长为 \(L/M_n^2\)、半径为 \(O(M_n^{-1})\) 的实际窗口。这个窗口和原首达共用峰值，且含原首达截至 v0.44 终端的部分。对该原间隙部分，得到净正功或起点已有更高库存的定量两分支。

## 1. 原记录、查询与接收权

采用 v0.43／45 的同一黏性一、全空间、无外力、有限能量轴对称父解，环量有界，假设 \(T_*\) 首次不可续。固定 v0.43 的 \(0<\lambda<\kappa\) 和上热龄界 \(A_*\)。令 \(M_n\to\infty\) 为实际精确峰值，峰值时刻为 \(t_n\)，轴向坐标为 \(z_n\)。原首达间隙为 \(I_n=[\alpha_n,\beta_n]\)，其中 \(\alpha_n=t_n-B_n(\kappa)/M_n^2\)、\(\beta_n=t_n-B_n(\lambda)/M_n^2\)。

取 v0.44 的小空间尺度 \(\delta>0\)，令 \(e_n\in I_n\) 是该轮同一个内窗终端，\(Q_n\) 是其包围出生区与轴向接收区的圆形权。\(Q_n\) 的整块支撑位于 v0.43 的真实高源小窗。原峰值放大单位为 \(r'=M_n r,\ z'=M_n(z-z_n),\ s'=M_n^2(t-t_n)\)；\(F'=M_n^{-2}u^\theta/r\)。写 \(d\bar x=dx/(2\pi)=r\,dr\,dz\)（对轴对称标量）。在放大单位，对终端权有
\[
\mu_n=\int Q_n'\,d\bar x'\asymp\delta^2,\quad
\operatorname{supp}Q_n'\subset B_{R_0}(0),\quad
r'(F'(e_n))^2\ge h>0\quad\text{于 }\operatorname{supp}Q_n'.
\tag{1.1}
\]
常数统一。以下选一个固定 \(L>A_*\)，记
\[
K_n=[l_n,e_n],\qquad l_n=e_n-L/M_n^2,\qquad I_n^-=[\alpha_n,e_n]\subset K_n .
\]
\(l_n\to T_*\)，且对高记录均晚于任意固定正规截点 \(a<T_*\)。

对 \(t\in K_n\)，令 \(q_n\) 解
\[
\partial_t q_n+b\cdot\nabla q_n+\Delta_{\rm ax}q_n=0,\qquad
q_n(e_n)=Q_n,\qquad
\Delta_{\rm ax}=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}.
\tag{1.2}
\]
这里的 \(b=u^r e_r+u^z e_z\) 是实际三维子午漂移。在三维轴对称标量上 \(\Delta_{\rm ax}=\Delta_3\)，且 \(\operatorname{div}_3 b=0\)。取 \(F=u^\theta/r\)、\(U=u^r/r\)、\(H_k=(F^2-k^2)_+\)。定义
\[
N_q(t)=\int q(t)r^2F(t)^2\,dr\,dz,\quad
P_c^q(J)=\int_J\int q\bigl(r^2|\nabla F|^2+F^2/2\bigr)\,dr\,dz\,dt .
\]
固定 \(a>0,\ \ell\ge k>0,\ \tau_0>0\)。保留 v0.45 的实际全空间高源 \(\partial_zH_\ell\)，出生时的统一年龄从原 \(a\) 读取。令
\[
\mathcal E_*=\{(s,t):a\le s<t,\ \operatorname{age}_k(s,t)>\eta,\
               \mathcal T(s,t)>\theta,\ t-s<\tau_0\},
\quad
W_*^q(J)=-\int_J\int q\,U_*(t) H_k(t)r^2\,dr\,dz\,dt .
\]
其中 \(\operatorname{age}_k(s,t)=P_{k/2}(a,t)-P_{k/2}(a,s)\)，\(\mathcal T(s,t)=\int_s^t m(v)^2\,dv\) 用 v0.45 原滚动峰值，\(U_*\) 是 \(\mathcal E_*\) 的原漂移传播及 Hodge 恢复。本文统一选定小的正 \(\theta,\eta\)。出生时刻允许在 \(K_n\) 之前。

## 2. 通量消失与起点库存变小

原 \(F\) 方程给 \((\partial_t+b\cdot\nabla-L_5)F^2=-4UF^2-2|\nabla F|^2\)。按 \(r^2 q_n\) 积分时，输运使用 \(\operatorname{div}_{r,z}(r^2 b)=r^2U\)，扩散使用
\[
\partial_{rr}(r^2q_n)-\partial_r(3rq_n)
=r^2(q_n)_{rr}+r(q_n)_r-q_n .
\]
故对任意 \([d,e]\subset K_n\)，v0.29 的局部余额和 (1.2) 给
\[
W_{\rm tot}^{q_n}([d,e])
:=-\int_d^e\int q_n\,U F^2r^2\,dr\,dz\,dt
=\tfrac13(N_{q_n}(e)-N_{q_n}(d))+\tfrac23 P_c^{q_n}([d,e]).
\tag{2.1}
\]
轴端边界由轴正则与 \(r\) 的权重消失。无穷远可用下文的衰减与截断。这里的方程为原轴对称 NS 变元式。[Hou 的变元式 (2.1a)–(2.1d)](https://users.cms.caltech.edu/~hou/papers/FoCM-Navier-Stokes-2022.pdf)

为估计 (2.1) 的起点，使用峰值单位和向过去的时间 \(v=M_n^2(e_n-t)\in[0,L]\)。接收权满足三维无散度漂移下的正时间热方程，漂移为 \(-b'\)，\(|b'|\le1\)。其 \(L^1(d\bar x')\) 质量恒为 \(\mu_n\)，最大值不超过一。由 \(L^2\) 能量恒等与 Nash 不等式得 \(L^1\to L^2\) 的 \(v^{-3/4}\) 界，对倒时伴随同样成立。取半时间并对偶，得到
\[
\|q_n'(v)\|_\infty\le C \mu_n\,v^{-3/2}.
\tag{2.2}
\]
三维体积守恒及基本核界见 [Seregin–Silvestre–Šverák–Zlatoš，式 (1.7)–(1.9)](https://mathweb.ucsd.edu/~zlatos/Papers/div-free-drifts_7.pdf)。

质量分布也可用三维过程 \(dX=-b'\,dv+\sqrt2\,dB_v\) 表示。在 \(v=L\ge1\)，轴向漂移位移至多 \(L\)，因此在 \(|z'|>R_0+2L\) 的质量至多 \(C\mu_n e^{-cL}\)。对所有 \(0\le v\le L\)，从接收点倒读初值的表示也给
\[
q_n'(v,x')\le C\exp\bigl[-c(|x'|-R_0-L)_+^2/L\bigr].
\tag{2.3}
\]
此处路径漂移的位移上界为 \(L\)，布朗位移使用时间不超过 \(L\) 的三维 Gaussian 尾。

固定 \(L\) 后，充分高的记录在整个 \(K_n\) 的归一化过去有 \(|V_n|\le1\) 和固定的平滑缓冲。实际有界 mild 平滑使靠轴的 \(F',\nabla' F'\) 一致有界。离轴 \(r'\ge1\) 时，环量界给 \(|F'|\le G_*/r'^2\)，速度导数给 \(|\nabla' F'|\le C/r'\)。因此
\[
\sup_{s',z'}\int_0^\infty r'^2F'^2\,dr'\le C_G,\qquad
\sup_{s',r',z'} r' F'^2\le C_G .
\tag{2.4}
\]
这些平滑常数来自 [KNSS 命题 4.1](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)，不随 \(L\) 增长，只要求在其左端仍有固定的归一化缓冲。

\(N_{q_n}\) 在峰值缩放下不变。在 \(|z'|\le R_0+2L\) 使用 (2.2) 和 (2.4) 的径向积分。在外部使用 (2.4) 的点态界和轴向质量尾。结果为
\[
N_{q_n}(l_n)\le C_G\mu_n L^{-3/2}(R_0+2L)+C_G\mu_n e^{-cL}
\le C_{G,R_0}\mu_n L^{-1/2}.
\tag{2.5}
\]
终端由 (1.1) 给 \(N_{q_n}(e_n)\ge h\mu_n\)。因此可固定 \(L\ge 1+A_*+R_0\)，使 \(N_{q_n}(l_n)\le h\mu_n/4\)。

## 3. 从总功扣出仍须保留的历史

在 \(J\subset K_n\) 取任意接收权 \(0\le w\le1\)，写 \(\mu_w=\sup_{t\in J}\int w'(t)\,d\bar x'\)。只需下列四项误差，均对实际父解。

1. 把总功 \(UF^2\) 改为原全空间高源功 \(U_{>\ell}H_k\)。对固定 \(a,k,\ell\)，NS-154.4R 的旧项和低源项对 \(rF^2\,d\bar x\,dt\) 绝对可积。阈值差的绝对值由 \(k\int|Uu^\theta|\,d\bar x\,dt\) 支付，也由物理能量及角向梯度有限。因此在 \(K_n\) 上均为 \(o_n(1)\)，对 \(0\le w\le1\) 一致。
2. 所有 \(t-s\ge\tau_0\) 的高源绝对功由 NS-155.2 在同一父解上绝对可积。限制到 \(K_n\) 的接收时段为 \(o_n(1)\)。
3. 所有 \(\mathcal T(s,t)\le\theta\) 的绝对功由 v0.45 (2) 支付为 \(C_G\theta P_c^w(J)\)。
4. 原 \(\operatorname{age}_k(s,t)\le\eta\) 查询的传播涡量物理 \(L^1(d\bar x)\) 至多 \(2\sqrt2\,\eta\)。这是 NS-154 §6 的真实源总变差与物理 \(L^1\) 收缩，对任一出生子集也成立。这个范数在涡量比 \(\Omega=\omega^\theta/r\) 的峰值缩放下不变。用 NS-144.4 的实际 Hodge 核 \(C|x'-y'|^{-2}\)，有
\[
\sup_{y'}\int |x'-y'|^{-2}w'(t,x')\,d\bar x'
\le C\left(R+\frac{\mu_w}{R^2}\right)\le C'\mu_w^{1/3},
\quad R=\mu_w^{1/3}.
\tag{3.1}
\]
零质量时绝对功为零。由 \(r'H'_k\le r'F'^2\le C_G\)，在 \(J\) 上的绝对功至多 \(C_G\eta L\mu_w^{1/3}\)。即便对每个出生时刻先取绝对值，仍可用同一个源总变差积分支付。此成本没有接收权的导数。

分拆时可按以上顺序删除各集合；每个绝对界也覆盖其子集。因此
\[
\big|W_*^w(J)-W_{\rm tot}^w(J)\big|
\le C_G\theta P_c^w(J)+C_G\eta L\mu_w^{1/3}+o_n(1),
\tag{3.2}
\]
其中 \(W_{\rm tot}^w=-\int_J\int wUF^2r^2\)。全部 \(o_n(1)\) 对这些权和 \(J\) 一致，使用同一正规父解和固定物理阈值。取 \(\theta\le\min(1,1/(6C_G))\)，先取满足 v0.44 的 \(\delta\) 且 \(\delta^2<\theta\)。固定 \(\delta,L\) 后，可以选足够小的统一正 \(\eta\) 使第四项相对 \(\mu_n\) 或 \(\delta^4\) 任意小。在 v0.44 内窗后半段发生的存留配对，其出生在该内窗起点之前。理由是内窗内 \(\mathcal T\le\delta^2\)。

## 4. 有界物理支撑上的净正功与原间隙判据

固定一个峰值单位的大半径 \(R>R_0+L+1\)。令 \(\chi_R=1\) 于 \(B_R(0)\)，支撑于 \(B_{2R}(0)\)，\(0\le\chi_R\le1\)，轴对称光滑。定义实际回拉接收权 \(\widetilde q_n=q_n\chi_R\)。它的终端仍精确等于原 \(Q_n\)。先用 (2.1)、(2.5)、(3.2) 得
\[
W_*^{q_n}(K_n)\ \ge\ h\mu_n/4+\tfrac12 P_c^{q_n}(K_n)
                       -C_G\eta L\mu_n^{1/3}-o_n(1).
\tag{4.1}
\]

为检验空间尾，取 \(w=q_n(1-\chi_R)\)。在峰值单位由 (2.3)，\(\mu_w\to0\) 随 \(R\to\infty\) 一致。由统一速度导数和 (2.4)，归一化的 \(r'^2|U'|(F')^2\) 与 \(r'^2|\nabla'F'|^2+(F')^2/2\) 均有点态常数上界。它们乘以 (2.3) 后在 \(dr'\,dz'\,ds'\) 的空间尾积分趋零。因此 \(\lvert W_{\rm tot}^w(J)\rvert+P_c^w(J)\to0\)，而 (3.2) 给 \(\lvert W_*^w(J)\rvert\le o_R(1)+o_n(1)\)，对 \(J\subset K_n\) 一致。这里 \(o_R(1)\) 的常数允许依赖选定的 \(L,\eta\)。该比较直接支付实际存留历史的空间尾。

由此，对充分高的记录有统一 \(c_*>0\)，使
\[
\boxed{\quad W_*^{\widetilde q_n}(K_n)\ge c_*\mu_n+\tfrac12 P_c^{q_n}(K_n).\quad}
\tag{4.2}
\]
右侧也给紧支撑接收权的 \(P_c^{\widetilde q_n}(K_n)/2\) 下界。时长为 \(L/M_n^2\)，空间支撑位于原轴点 \(z_n\) 周围半径 \(2R/M_n\)。可以沿无限有界热龄序列取两两时间不交的 \(K_n\)，因为 \(e_n\to T_*\) 且 \(L/M_n^2\to0\)。这给的是接收窗口的不交性，出生历史尚可重合。

在原间隙 \(I_n^-\)，可进一步指定统一正下界 \(P_c^{q_n}(I_n^-)\ge p_0\) 且 \(p_0\gtrsim\delta^4\)。终端 \(Q_n\) 在一个大小 \(c\delta\) 的归一化圆盘上为一。取其内部更小盘，在离终端至多 \(c'\delta^2\) 的时间里，反读初值的过程有统一正概率落入原盘。该概率用位移至多 \(c'\delta^2\) 的漂移与 \(\sqrt{c'}\delta\) 量级的布朗位移直接控制。这个时空盘仍处于 v0.43 的实际高源小窗，\(|F'|\ge c\)，因此 \(F'^2/2\) 乘时间和截面面积给 \(p_0\)。取 \(R\) 包含该盘也给 \(P_c^{\widetilde q_n}(I_n^-)\ge p_0\)。

依次选 \(\eta>0\)、\(R\) 和充分高的 \(n\)，使 (3.2) 的第四项、空间尾与 \(o_n(1)\) 的合计误差至多 \(\min(h\mu_n/16,p_0/12)\)。把 (2.1) 用在 \(I_n^-\)，则
\[
W_*^{\widetilde q_n}(I_n^-)
\ge \tfrac13\big(N_{q_n}(e_n)-N_{q_n}(\alpha_n)\big)
      +\tfrac12 P_c^{q_n}(I_n^-)-p_0/12 .
\]
于是原间隙截至同一终端满足下列至少一种情形。
\[
\begin{gathered}
W_*^{\widetilde q_n}(I_n^-)\ge\tfrac14 P_c^{q_n}(I_n^-),\\
N_{q_n}(\alpha_n)-N_{q_n}(e_n)\ge\tfrac12 P_c^{q_n}(I_n^-).
\end{gathered}
\tag{4.3}
\]
第二分支的下界来自把第一分支的失败代入上一式，并用 \(p_0\le P_c^{q_n}\)。若第一分支失败，把 \(I_n^-\) 的功从 (4.2) 扣除，更早的接收时段 \(K_n\setminus I_n^-\) 仍有至少 \(c_*\mu_n\) 的净正功。\(N_{q_n}(\alpha_n)\) 是从原 \(Q_n\) 回溯到原间隙左端读取的真实旋流库存。

在同一峰值、同一原速度读取上，另取固定上阈值 \(\kappa'>4(A_*+L)\)。由 v0.42，真实首达对充分高记录均存在，且由 \(|W_n|\le2\) 有 \(B_n(\kappa')\ge\kappa'/4\)。故 \(K_n\) 整个包含在原 \(\lambda\) 与新 \(\kappa'\) 的实际首达间隙内。式 (4.3) 仍专属于给定的原 \((\lambda,\kappa)\) 间隙。扩大上阈值保留峰值及接收终端，所需固定回溯长度与新上阈值均在选记录前确定。

## 5. 全窗份额缺口的轴向判据

在峰值单位对 \(r'\ge2\)，写 \(f'=V^\theta\)，固定径向射线，沿 \(r'\) 或 \(z'\) 作中心差商。有 \(|f'|\le C_G/r'\) 于中心两侧半单位区间，且三阶速度导数由同一 mild 缓冲统一控制。对 \(0<h_1\le1/2\)，Taylor 公式给
\[
|\partial_j f'|\le C_G/(r' h_1)+C h_1^2 .
\]
取 \(h_1=(r')^{-1/3}/2\)，得到 \(|\nabla' f'|\le C_G (r')^{-2/3}\)。再除以 \(r'\)，并计入除法的一阶导数，便得 \(r'^2|\nabla' F'|^2\le C_G (r')^{-4/3}\)。配合近轴平滑，整个局部密度满足
\[
e_c'=r'^2|\nabla'F'|^2+(F')^2/2\le C_G(1+r')^{-4/3}.
\tag{5.1}
\]
这给出逐轴向位置一致可积的径向权。对每个固定 \(Z>0\)，原 \(I_n\) 上轴带 \(|z-z_n|\le Z/M_n\) 的全径耗散至多 \(C_G A_* Z\)。该带内 \(r>R/M_n\) 的耗散再乘 \(C(1+R)^{-1/3}\)。两者都在临界缩放下直接回到原 \(P_c\)。

由第 4 节，\(P_c^{\widetilde q_n}(I_n^-)\) 在充分高记录上有统一正下界及有限上界。沿同一记录列，它占原 \(P_c(I_n)\) 有统一正比例，当且仅当 \(P_c(I_n)\) 在该列上有统一上界。若某子列的 \(P_c(I_n)\to\infty\)，则对每个固定 \(Z\)，其耗散比例趋于一地落在 \(|z-z_n|>Z/M_n\)。因此丢失全窗份额需要在峰值单位的轴向外区发生。式 (5.1) 也支付了每个固定轴带内部的整个径向外部。

## 6. 实质进展评估

- v0.45 的全局存留净正功得到独立的局部版本。每条充分高的有界热龄记录上，在 v0.44 的同一终端接收权回溯出的 \(O(M_n^{-2})\) 时长和 \(O(M_n^{-1})\) 半径内，实际长耗散龄、过滚动峰值时间门槛且短物理滞后的全源响应有统一净正功。保持真实物理阈值与出生历史。
- 原间隙上的不足落实为可检查的左端库存差。若原间隙这段功未达到局部四分之一，起点库存便超过终点至少半份局部耗散，正功落到同一峰值的更早接收时间。接收权的时间演变消去横越边界的通量，最终空间截断的成本已按原功付出。
- 原窗口若丢失接收区耗散份额，(5.1) 将原因定位到峰值单位的轴向外区。下一有限项检验原首达的轴向外耗散能否用同父物理预算排除，并对照原 AH 读取检查较高起点库存分支。
- 手工解析，核对了原余额、实际 Hodge 权、三维接收权平滑和量纲。独立复核待做。在线 BRK 未公开 NS-01 同父历史契约，本轮数学输入固定在所列仓库版本。
