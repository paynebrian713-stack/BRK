# Ξ v0.60 超长滞后余项的双端同壳旋流耗散

2026-12-02（Asia/Shanghai），NS-01。推导基准 BRK main 2648379db8a4e4cc4f60dd84afe744b66c9ddcff，整合基准 fe1b71ab7d5ad621b8b92ab272269fb9a24cff15。承接 [v0.59 的两个实际路径余项](xi-v059-ultralong-radial-strain-and-axial-tail-20261202.md) 及 [v0.58 的实际扩散时钟](xi-v058-ultralong-path-clock-and-displacement-20261202.md)。使用 [v0.57 的出生存活](xi-v057-comparable-radial-shell-survival-20261202.md)、[v0.51 的真实截轴伴随](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 与 [v0.55 的物理旋流梯度](xi-v055-radial-exterior-swirl-budget-20261201.md)。

两类原余项可同时用出生和接收的物理旋流耗散估计。任一端在同一径向壳上的实际耗散不足以支持该滞后时，该部分有符号功可统一压到任意预留的原临界耗散份额。留下的时间对需要两端同时有足够的同壳旋流耗散，并受一条随物理尾量缩小的滞后上限约束。

## 1. 原查询与同一物理环带

沿用三维全空间、黏性一、无外力、有限能量、严格轴对称强父解和所有实际正规前缀 $a\le s<t\le T<T_*$。记 $f=u^\theta$、$F=f/r$、$H_q=(F^2-q^2)_+$、$G_\ell=\partial_z H_\ell$，固定 $\ell\ge k>0$ 和原测度 $d\bar x=dx/(2\pi)=r\,dr\,dz$。写 $s\in\mathcal I_j,\ t\in\mathcal I_n$，$\mathcal I_j$ 为原真实峰值档在 $[a,T_*)$ 上的区间，$M_j=2^jm(a)$、$g=n-j\ge J$、$d=t-s$。继续取
$$
 \zeta=M_j^2d>K2^{4g},\qquad K>0,\qquad \xi=1+\zeta .
$$
原接收壳为 $R_0/m(t)\le r_y\le R_1/m(t)$，同阶配对为 $\Lambda^{-1}r_y\le r_x\le\Lambda r_y$。对每个实际 $(s,t,x)$ 固定终端 $\psi_x(y)=c(s,t,x,y)\phi_t(y)$，其中 $\phi_t=w(t)H_k(t)\mathbf1_{\rm shell}$，将同阶条件并入分别轴对称的可测权 $0\le c\le1$。$D_c^w(t)$ 及 $P_c^w(a,T)=\int_a^T D_c^w(t)\,dt\le P_c(a,T)$ 均为原临界口径。原时间和空间权可继续保留。

若配对非零，则因 $M_n\le m(t)<2M_n$，两个实际半径都在同一固定物理环带
$$
 \mathcal S_n=\Bigl\{\frac{R_0}{2\Lambda M_n}\le r\le\frac{\Lambda R_1}{M_n}\Bigr\}.
 \tag{60.1}
$$
每个 $r>0$ 至多属于 $N_* = 2+\lceil\log_2(2\Lambda^2R_1/R_0)\rceil$ 个这样的环带。

以 $\mathcal E$ 表示任一原剩余路径子事件。低时钟类取 $\mathcal E\subset\mathcal R$，充足时钟、实际流动主导的大轴向位移类取 $\mathcal E\subset\mathcal Z_{\rm drift}$，事件沿用 (59.1)。这里可限制到 v0.59 逐项支付后的实际补集。每类的固定时间对功为
$$
 \mathscr W_{\mathcal E}(s,t)
 =\int G_\ell(s,x)\,
       \mathbb E_{s,x}[q[\psi_x](X_t)\mathbf1_{\mathcal E}]\,d\bar x .
$$
对任意路径子集的以下估计，均先取期望内绝对值，因而控制原有符号功；原分割按同一个 $q[\psi_x]$ 相加。

## 2. 两端的真实费用

以 $\mu_n$ 记录出生环带里的实际带权源变化，以 $\nu_n$ 记录接收档的实际阈值质量。分别记密度
$$
 u_n(s)=\int_{\mathcal S_n} r_x |G_\ell(s,x)|\,d\bar x,\qquad
 v_n(t)=\mathbf1_{\mathcal I_n}(t)\int \phi_t(y)\,d\bar y,\qquad
 d\mu_n(s)=u_n(s)\,ds,\quad d\nu_n(t)=v_n(t)\,dt.
 \tag{60.2}
$$
另记出生端在同一环带的原临界密度
$$
 C_n(s)=\int_{\mathcal S_n}\bigl(r^2|\nabla F(s)|^2+F(s)^2/2\bigr)\,dr\,dz,\qquad
 \sum_nC_n(s)\le N_*D_c(s).
$$
由阈值弱导数和 $\partial_z f=r\partial_z F$，
$$
 r |G_\ell|\le 2|F|\,|\partial_z f|\le F^2+|\partial_z f|^2 .
$$
右侧属于实际旋流分量的物理梯度平方。用环带上的 $r\le\Lambda R_1/M_n$，得到
$$
 u_n(s)\le C_{\Lambda,R_1}M_n^{-1}C_n(s),\qquad
 \sum_{j,n}\mu_n(\mathcal I_j)
 \le N_*\int_a^{T_*}\|\nabla(f e_\theta)(s)\|_2^2\,ds<\infty.
 \tag{60.3}
$$
第二式先按 $j$ 使用互斥的出生时间，再在每个实际半径使用有限环带重叠。接收端 $N_\phi(t)=\int r_y\phi_t(y)\,d\bar y$ 同时满足
$$
 N_\phi(t)\le 2R_1^2M_n^{-2}D_c^w(t),\qquad
 N_\phi(t)\le R_1M_n^{-1}v_n(t),\qquad
 \sum_n\nu_n(\mathcal I_n)\le\int_a^{T_*}\|u^\theta(t)/r\|_2^2\,dt<\infty .
 \tag{60.4}
$$
第一式是 v0.57 的原接收壳预算。后两式用真实 $H_k\le F^2$、原接收上半径和互斥的实际接收档。能量恒等式中的旋流角向梯度提供最后的物理预算。

## 3. 保留路径增益的两端核

记 $(p,\chi_{\mathcal E})$ 为以下实际时间对的指数和权。所有 $\chi_{\mathcal E}$ 取值于 $[0,1]$。

- 对低时钟类，取 $p=1$。可取 $\chi_{\mathcal E}=\exp(-c\Theta/E_r^{2/5})$，使用 v0.59 (59.2)、(59.5) 的原阈值、物理耗散和零值约定，也可取该文的任一可测较早截点。在中点 $v_m$ 条件化，$\{\kappa_\varepsilon>v_m,\ C_{v_m}<q_0\}$ 已发生，剩余一阶终端矩至多 $CN_\phi/d$。因此读数的绝对值至多 $CM_j^2 r_x^2 N_\phi\,\chi_{\mathcal E}/d$。
- 对充足时钟的大轴向漂移，取 $p=2-\alpha$ 及 $\chi_{\mathcal E}=\min\{1,C\xi e^{-cH/L}\}^{1/4}$，其中 $L,H$ 沿用 v0.59。充足时钟的 $4/3$ 矩由 (59.7) 给 $CS(N_\phi/d)^{4/3}$，大位移联合概率由 (59.4) 和 $S_j/S\le C\xi$ 给 $CS\min\{1,C\xi e^{-cH/L}\}$。Hölder 给绝对读数 $Ce^{2A_0}r_x^2 N_\phi\chi_{\mathcal E}\xi^\alpha/d^2$。也可取 $\chi_{\mathcal E}=1$，此时同一界覆盖全部充足时钟路径。

取 $\chi_{\mathcal E}=1$ 始终允许。终端在条件化前由原出生点固定，所有截轴界一致，按 v0.58–0.59 的相容存活事件取极限。两式的共同量为 $C M_j^4 r_x^2 N_\phi \zeta^{-p}\chi_{\mathcal E}$，用到 $\xi^\alpha\le(1+K^{-1})^\alpha\zeta^\alpha$。峰值、门槛与环带参数均固定于所有前缀。

出生端在 $\mathcal S_n$，故积分 $r_x^2 |G_\ell|$ 至多 $(\Lambda R_1/M_n)u_n(s)$。先用 (60.4) 的临界接收界，或同时用 (60.3) 的临界出生界及 (60.4) 的物理接收界，分别得到
$$
 \boxed{
 |\mathscr W_{\mathcal E}(s,t)|
 \le C\,2^{-3g}
      \frac{M_j\chi_{\mathcal E}(s,t)}{\zeta^{p}}\,
      \min\{u_n(s)D_c^w(t),\,C_n(s)v_n(t)\}.
 }
 \tag{60.5}
$$
这里 $M_j^4 M_n^{-3}=M_j2^{-3g}$。第一项乘的是实际出生物理量，第二项乘的是实际接收物理量。该界直接读源和接收者的真实径向位置，也适用于源与接收之间轴向距离任意大的配对。

## 4. 任一端费用不足就可支付原功

取实际档总质量
$$
 B_{jn}^{\rm S}=\mu_n(\mathcal I_j),\qquad B_n^{\rm R}=\nu_n(\mathcal I_n)
$$
及其随实际时刻变化的量
$$
 U_{jn}(s)=\bigl[B_{jn}^{\rm S}\mu_n(\mathcal I_j\cap[s,T_*))\bigr]^{1/2},\qquad
 V_n(t)=\bigl[B_n^{\rm R}\nu_n(\mathcal I_n\cap[a,t])\bigr]^{1/2}.
 \tag{60.6}
$$
它们在所有前缀沿用同一父历史。用一个固定正规终点代替 $T_*$ 也给该终点及之前的同一估计。零总质量或零累计量的集合分别具有零 $\mu_n$ 或 $\nu_n$ 质量，用 (60.5) 的相应端读数为零。

给定 $\lambda>0$，在原 $\mathcal E$ 中取满足
$$
 \zeta^p\ \ge\ \lambda M_j\chi_{\mathcal E}(s,t)\,\min\{U_{jn}(s),V_n(t)\}
 \tag{60.7}
$$
的真实时间对。总有符号功绝对值至多
$$
 \boxed{C\lambda^{-1}2^{-3J}P_c(a,T).}
 \tag{60.8}
$$
为证明此式，先取符合 $\zeta^p\ge\lambda M_j\chi_{\mathcal E}U_{jn}(s)$ 的时间对。在固定实际 $t$ 与 $j$ 后，(60.5) 的出生项只收
$$
 \int_{\mathcal I_j,\ U_{jn}>0} \frac{d\mu_n(s)}{\lambda U_{jn}(s)}\le\frac{2}{\lambda}.
$$
这是对绝对连续出生尾量做平方根换元，包含其零平台。对 $j\le n-J$ 求几何和，再积 $D_c^w(t)$。对于 (60.7) 中其余时间对，转用接收项，因为它们满足 $\zeta^p\ge\lambda M_j\chi_{\mathcal E}V_n(t)$。固定 $s,n$，同理
$$
 \int_{\mathcal I_n,\ V_n>0} \frac{d\nu_n(t)}{\lambda V_n(t)}\le\frac{2}{\lambda}.
$$
乘回 $2^{-3g}C_n(s)$ 后按 $n$ 求和，用 (60.3) 的环带重叠界，再积实际 $s$。两项使用互补时间对。每一端的积分常数独立于对端可能有多少实际时刻；另一端的原临界密度仍保留在积分中。把这条估计分别用于互斥的低时钟类和大轴向漂移类，只需各计一次。

## 5. 对真实剩余范围的改进

若某时间对在扣除 (60.7) 后仍活跃，则 $\chi_{\mathcal E}>0$，并且
$$
 \begin{aligned}
 M_j B_{jn}^{\rm S},\ M_j B_n^{\rm R}
   &>\frac{\zeta^p}{\lambda\chi_{\mathcal E}}
    > \frac{K^p\,2^{4pg}}{\lambda},\\
 K2^{4g}M_j^{-2}<d
   &< M_j^{-2}\bigl[\lambda M_j\chi_{\mathcal E}
                           \min\{B_{jn}^{\rm S},B_n^{\rm R}\}\bigr]^{1/p}.
 \end{aligned}
 \tag{60.9}
$$
特别地，固定 $J,\lambda$，所有满足
$$
 M_n B_n^{\rm R}\le K^p\,2^{(4p+1)J}/\lambda
$$
的接收档，该类超长滞后全部在 (60.8) 的支付范围内。同样的单档检验可用 $B_{jn}^{\rm S}$ 对原档对做出，也可直接使用较小的实际 $U,V$ 和 $\chi_{\mathcal E}$。

充足时钟分支和低时钟分支均可据此检验。由于接收壳上的 $M_n r_y$ 介于 $R_0/2$ 和 $R_1$，$M_nB_n^{\rm R}$ 等价于该档接收壳上的 $\int wH_k\,dr\,dz\,dt$，等价常数只依赖壳。若这一阈值量在真实接收档上一致有界，选定 $\lambda$ 后取足够大的 $J$，可支付整个同阶壳内这两类超长滞后余项。

因为 $\sum_n B_n^{\rm R}<\infty$，在趋晚接收档上 $B_n^{\rm R}\to0$。若仍有未付时间对且接收档趋晚，(60.9) 和 $B_n^{\rm R}\to0$ 也迫使出生档趋晚。此时低时钟贡献只可能来自 $d=o(M_j^{-1})$，固定时钟门 $\alpha=0$ 的未付大轴向漂移只可能来自 $d=o(M_j^{-3/2})$。这里的陈述是对每类幸存时间对的上限，下限仍是原超长滞后 $K2^{4g}M_j^{-2}$。对流动主导分支，$2-\alpha$ 的滞后幂使用了原充足时钟增益。

这一步支付新的时间对，即使早期应变耗散很大或轴向物理长度很长，也可依据真实两端的旋流物理量扣除。有限耗散本身允许两端同时超过 (60.9)。例如纯标量上取固定 $g$、$B_{jn}^{\rm S}=B_n^{\rm R}=M_j^{-1/2}$、$\zeta=M_j^{1/8}$、$\chi_{\mathcal E}=1$，并让 $U,V$ 与各自总质量可比。总物理质量可和，而 $\zeta^p$ 可小于两个归一化端量，其中 $1\le p\le2$。该核对只说明 (60.3)–(60.4) 的标量可和性还不足；真实 NS 路径、同轴向位置和有符号净功仍需另证。

下一项在 (60.9) 的双端强旋流耗散范围内回到原 $\partial_z H_\ell$ 与接收势的带符号配对，检验是否真实共用一个轴向载体，或能直接得到净功抵消。本步的同壳是共同的径向环带，两端的轴向位置与同一局部事件还有义务。原全空间 $P_c/24+C_J$ 及首次奇异共同载体仍开放。与 [同父终点时间层](terminal-gap-log-strip-payment-20261202.md) 对接，仍须在共同的原查询上比较有符号差式。

证据为内部解析。复核了实际角向耗散分量、原截轴条件化、两端核的同次幂、尾量绝对连续换元与物理环带重叠。独立复核待做。在线 BRK 根契约为归一化周期瞬时场。
