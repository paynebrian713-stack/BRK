# Ξ v0.56 向外径向分离的角向抵消与原外区功

2026-12-02（Asia/Shanghai），NS-01。推导基准 BRK main c45df18a6574070121b28fcfaafcd4b8859b27a6，整合 f6a26d47c8839ba9088831b5847884d8bbf3e95e。原父解、阈值、伴随、符号及 $P_c$ 沿用 [v0.51](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 与 [v0.55](xi-v055-radial-exterior-swirl-budget-20261201.md)。本步针对原峰值外区中接收半径大于出生半径的一部分。实际长滞后时间条件始终可以保留。

## 1. 同一伴随核在径向外区的附加衰减

取实际正规 $a\le s<t<T_*$，$\nu=1$，$d=t-s$。$x=(r_x,z_x)$ 是出生点的子午坐标，原物理测度 $d\bar x=dx/(2\pi)=r\,dr\,dz$。$0\le\psi\le H_k(t)$ 是原实际终端的一项，$N_\psi=\int r_y\psi(y)\,d\bar y$。设 $\psi$ 支撑在 $r_y\ge \rho>0$，且 $4r_x\le\rho$。记真实向外径向漂移的预算
$$
D_+(s,t)=\int_s^t\|(b^r(v))_+\|_{L^6(d\bar x)}^2\,dv
   \le C\int_s^t\|\nabla u(v)\|_2^2\,dv .
$$
最后一步用实际矢量 $|b^r|\le |u|$ 和三维 Sobolev。结论为
$$
\boxed{\quad
 |p_{t,\psi}(s,x)|\le C N_\psi
       \min\left\{\frac1d,\frac{r_x^2+d+D_+(s,t)^2}{\rho^4}\right\}.
 \quad}
\tag{56.1}
$$

**角度配对。** 在 [v0.49 §3](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md) 的实际终端势中，固定读点 $(r,0,z)$，接收点 $y=(r_y\cos\vartheta,r_y\sin\vartheta,z_y)$。核的角向部分正比于
$$
r(z-z_y)\cos\vartheta
  \bigl(r^2+r_y^2+(z-z_y)^2-2rr_y\cos\vartheta\bigr)^{-3/2}.
$$
当 $r\le r_y/2$，以 $\vartheta$ 和 $\vartheta+\pi$ 配对。两分母均与 $Q=r^2+r_y^2+(z-z_y)^2$ 可比，按幂函数均值估计，角积分的绝对核至多为
$$
 C r^2 r_y |z-z_y| Q^{-5/2}
 \le C\frac{r^2 r_y}{(r_y^2+(z-z_y)^2)^2}.
$$
若 $r\le\rho/2$，从而 $|q[\psi](r,z)|\le C N_\psi r^2/\rho^4$。轴对称终端保证角度配对合法。一般的 $N_\psi/d$ 伴随界及路径 $L^{4/3}$ 矩界沿用原 v0.51 §3。

**真实路径。** 在同一截轴扩散 $r>\varepsilon$ 上，杀死时间记 $\kappa_\varepsilon$。径向真实方程为
$$
 dR_v=(b^r(v,R_v,Z_v)-1/R_v)\,dv+\sqrt2\,dB_v^r .
$$
令 $Y=\int_s^{t\wedge\kappa_\varepsilon}(b^r(v,R_v,Z_v))_+\,dv$。v0.51 (51.4) 的 $L^6\to L^\infty$ 界给任何中间起时的同一上界 $A=C d^{1/4}D_+(s,t)^{1/2}$，因为
$$
 \int_s^t (v-s)^{-1/4}\|(b^r(v))_+\|_6\,dv
 \le C d^{1/4}D_+(s,t)^{1/2}.
$$
中间起时取该时刻为奇性原点，余时长与耗散都不增加。按原有序积分从首次积分时刻迭代，$\mathbb E Y^p\le p! A^p$ 对正整数 $p$ 成立。因此 $\mathbb E Y^2\le 2A^2$ 且 $A>0$ 时 $\mathbb E e^{Y/(2A)}\le2$。若 $A=0$，$Y=0$。在存活事件上，$-1/R$ 只减小半径，故
$$
R_t\le r_x+Y+\sqrt2 |B^r_{t-s}|,
\qquad
\mathbb E[R_t^2\mathbf1_{\{\kappa_\varepsilon>t\}}]
   \le C(r_x^2+d+A^2).
$$
存活且 $R_t>\rho/2$ 时，后两项至少有一项达到 $\rho/8$。用 Gaussian 尾及该指数矩，事件概率至多为
$C(e^{-c\rho^2/d}+e^{-c\rho/A})$，第二项在 $A=0$ 时取零。

**合并。** 在 $R_t\le\rho/2$ 的存活事件，用角度核和径向二次矩。其余事件用 v0.51 的 $(\mathbb E[|q[\psi](X_t)|^{4/3}\mathbf1_{\{\kappa_\varepsilon>t\}}])^{3/4}\le C N_\psi/d$ 与 Hölder。第一部分至多为 $CN_\psi(r_x^2+d+A^2)/\rho^4$。第二部分把两种指数分别按二次和四次幂放大，至多为 $C N_\psi(d+D_+^2)/\rho^4$。$A^2\le C(d+D_+^2)$。常数对截轴参数统一，按 v0.51 §2 的轴迹和终端逼近传到原伴随，即得 (56.1)。这里使用整个实际传播与终端角度核，径向分离包括终端 Hodge 的非局部读取。

## 2. 固定峰值外区内可直接支付的向外配对

固定 $R>0$，保持原峰值尺度 $m(t)$ 与 $r_y\ge R/m(t)$ 的实际外区。时间对集 $\mathcal E$ 保留原固定倍增差、长滞后等所需条件。原可测配对权 $0\le c(s,t,x,y)\le1$ 对两个空间变量分别轴对称。对固定出生点将它并入真实终端。定义
$$
N_R(t)=\int_{\{r_y\ge R/m(t)\}}r_y H_k(t,y)\,d\bar y,\qquad
\mathcal N_R(s)=\int_s^{T_*} N_R(t)\,dt .
$$
由原物理 $N_k$ 可积性，$\mathcal N_R(s)\to0$。再记
$$
Q_2(s)=\int_s^{T_*}\|r_x^2G_\ell(v,x)\|_{L^1(d\bar x)}\,dv .
$$
这是有限的实际源二次矩，因为
$$
r^2|\partial_z H_\ell|\le 2|f\,\partial_z f|,\qquad
Q_2(s)\le 2\sup_{v<T_*}\|f(v)\|_2
       \sqrt{(T_*-s)\,D(s,T_*)}.
$$
此式保留真实源阈值，右侧只作物理上界。以 $\Theta(s)=(T_*-s)+D_+(s,T_*)^2+\sqrt{Q_2(a)Q_2(s)}$ 定义
$$
\rho_\epsilon(s)=L_\epsilon [\mathcal N_R(s)\Theta(s)]^{1/4}.
\tag{56.2}
$$
$L_\epsilon$ 后选固定值。$\rho_\epsilon(s)\to0$，它是同一父历史的分析半径。若尾接收质量为零，相应真实功为零，若 $Q_2(a)=0$，原源在物理测度下几乎处处为零。

仅裁掉原外区里满足
$$
 r_y\ge4r_x,\qquad r_y\ge\rho_\epsilon(s)
\tag{56.3}
$$
的实际配对。记这部分原有符号功 $W_{\mathrm{out,cut}}$。对每个固定 $s,t,x$，其实际终端支撑在 $\rho=\max\{4r_x,\rho_\epsilon(s),R/m(t)\}$ 外，质量至多 $N_R(t)$。可用 (56.1) 并降低其分母至 $\rho_\epsilon(s)^4$ 作上界，
$$
\begin{split}
|W_{\mathrm{out,cut}}(a,T)|
&\le \frac C{L_\epsilon^4}\int_a^T
  \frac{\|r_x^2G_\ell(s)\|_1+
     [(T_*-s)+D_+(s,T_*)^2]\|G_\ell(s)\|_1}{\Theta(s)}\,ds\\
&\le \frac C{L_\epsilon^4}\bigl(2+P_{k/2}(a,T)\bigr).
\end{split}
\tag{56.4}
$$
第一步使用原未来接收质量 $\int_s^T N_R\le\mathcal N_R(s)$。第二步对第一项用绝对连续的 $Q_2$ 换元，积分不超过 $2$，对第二项沿用 NS-154 的真实变差界。尾量为零的部分按对应零源或零终端处理。故对任意 $\epsilon>0$，可在每个原正规前缀取得 $|W_{\mathrm{out,cut}}|\le\epsilon P_c+C_\epsilon$。这是固定峰值外区内的一项实际删除。与 v0.55 的物理径向裁剪组合时，在其原保留配对上使用 (56.3)，共同部分只支付一次。无需把 $P_c$ 当作有限物理耗散。

## 3. 剩余实际外区与下一项

原固定峰值外区尚有 $r_y<4r_x$ 的配对，以及 $r_y\ge4r_x$ 但低于 (56.2) 半径的配对。后一个半径没有峰值单位的一致上界。特别地，若沿用固定长滞后 $d>K2^{\gamma g}/M_j^2$，而接收半径在 $[R/m(t),2R/m(t)]$ 内，则其与 $\sqrt d$ 的比至多为 $(2R/\sqrt K)2^{-(1+\gamma/2)g}$。在大档差的固定峰值壳上，(56.1) 的第四次幂分支不能保证改进 $N_\psi/d$。本步没有从空间裁剪的线性相加推断具体剩余功的符号。下一有限项优先估实际源与接收径向同阶的部分，保留真实子午漂移及 [v0.54](xi-v054-long-lag-signed-endpoints-transport-20261201.md) 的有符号扣除。并发 [同父输运终点薄层](long-lag-terminal-transport-reduction-20261201.md) 已对不依赖出生位置的终端权支付任意固定正回溯距离之外的输运。这里的 (56.3) 依赖实际出生位置，只作原功配对的直接比较。使用端点／薄层公式时仍要保留其空间权前件，或另付接口。先设定原长滞后外区的预算份额，使用同一 $P_c$ 与原前缀，首达共同载体和全空间累计上界仍开放。

本步为内部解析。检查角配对、轴上奇异漂移的方向、矩与指数尾、物理测度及源二次矩。独立复核和形式验收待做。可对照 [Gallay–Šverák 的轴对称角核](https://cml.centre-mersenne.org/articles/10.5802/cml.25/) 与 [Carlen–Kusuoka–Stroock 的 Nash 核估计](https://www.numdam.org/item/AIHPB_1987__23_S2_245_0/)。本步原同父 NS 历史以仓库推导为依据，在线 BRK 仍为归一化周期瞬时场契约。
