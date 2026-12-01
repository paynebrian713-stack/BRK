# Ξ v0.59 超长滞后余项的径向应变与轴向位移

2026-12-02（Asia/Shanghai），NS-01。推导基准 BRK main 2716e35578275e54f11cb1f017955781fa450bf5，整合基准 eff63af5b5ba564e56bdc177adc15737f1ee6ba1。承接 [v0.58 的实际路径扩散时钟](xi-v058-ultralong-path-clock-and-displacement-20261202.md)、[v0.57 的出生缓冲存活](xi-v057-comparable-radial-shell-survival-20261202.md) 和 [v0.51 的物理耗散轴向尾与角核](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md)。

本步给出原余项的逐时间对上界。径向时钟充足时，轴向噪声主导的大位移有独立于物理耗散大小的几何小性。径向时钟不足时，概率尾由前半程实际物理耗散给出。轴向流动主导的部分保留全滞后上的实际位移长度。

## 1. 原对象与精确分割

沿用 v0.58 的黏性一、三维全空间、无外力、有限能量、严格轴对称强父解与所有正规前缀 $a\le s<t\le T<T_*$，原阈值 $\ell\ge k>0$、$G_\ell=\partial_z(F^2-\ell^2)_+$、真实漂移 $b$、物理测度 $d\bar x=r\,dr\,dz$、实际峰值 $m$ 及原临界耗散 $P_c^w=\int D_c^w(t)\,dt$。令 $s\in\mathcal I_j(T)$、$t\in\mathcal I_n(T)$、$g=n-j\ge J$、$d=t-s>K2^{4g}/M_j^2$、$\xi=1+dM_j^2$、$v_m=(s+t)/2$。仍取接收壳 $R_0/m(t)\le r_y\le R_1/m(t)$，配对同阶条件 $\Lambda^{-1}r_y\le r_x\le\Lambda r_y$ 及原可测权 $0\le c\le1$，分别对两端轴对称。令 $\phi_t=w(t)H_k(t)\mathbf1_{\rm shell}$、$\psi_x=c(s,t,x,\cdot)\phi_t$，同阶限制并入 $c$。对每个实际出生点固定 $\psi_x$，读取同一个终端势 $q[\psi_x]$。原时间、轴向与其它配对门可继续保留。

记 v0.58 的时钟门与轴向门
$$
 q_0=\tfrac d2 e^{-2A_0}\xi^{-\alpha},\qquad H=B_0\sqrt d\,\xi^\beta,\qquad
 A_0,B_0,\alpha,\beta\ge0,\quad \alpha+\beta<1/2 .
$$
同一真实截轴扩散存活到 $t$ 时，记
$$
 \Delta Z=Z_t-z_x,\qquad V_Z=\int_s^t b^z(v,X_v)\,dv,\qquad
 \Delta Z=V_Z+\sqrt2(B_t^z-B_s^z).
$$
v0.58 已付事件之外的存活路径精确分成
$$
 \begin{aligned}
 \mathcal R&=\{\kappa>t,\ C_{v_m}<q_0\},\\
 \mathcal Z_{\rm noise}&=\{\kappa>t,\ C_{v_m}\ge q_0,\ |\Delta Z|>H,\ |V_Z|\le|\Delta Z|/2\},\\
 \mathcal Z_{\rm drift}&=\{\kappa>t,\ C_{v_m}\ge q_0,\ |\Delta Z|>H,\ |V_Z|>|\Delta Z|/2\}.
 \end{aligned}
 \tag{59.1}
$$
$C$ 是 (58.1) 的有符号径向扩散时钟。三个事件的期望按同一 $q[\psi_x]$ 带原符号相加，得到原余项。下文 $\mathscr W_{\mathcal E}(s,t)$ 为固定时间对的空间功 $\int G_\ell(s,x)\mathbb E_{s,x}[q[\psi_x](X_t)\mathbf1_{\mathcal E}]\,d\bar x$，$W_{\mathcal E}$ 再按原时间条件积分。

## 2. 原物理量与逐时间对上界

写 $D(s,t)=\int_s^t\|\nabla u(v)\|_2^2\,dv$。取 v0.57 的真实出生缓冲 $v_0=s+c_0/(16M_j^2)<v_m$。令
$$
 \begin{aligned}
 E_r&=m(v_m)D(v_0,v_m),&
 \Theta&=\bigl(A_0+\tfrac\alpha2\log\xi-A_b\bigr)_+,\\
 L&=\sqrt d+\min\{d^{1/4}D(s,t)^{1/2},\,d\,m(t)\},&
 L_*&=L(1+\log\xi).
 \end{aligned}
 \tag{59.2}
$$
$A_b$ 是出生缓冲内 $(b^r/R)_+$ 路径积分的通用上界，由 v0.57 的 $b^r/r\le C M_j^2$ 给出。$E_r,\Theta$ 是无量纲量。存在通用正常数 $c,C$，令
$$
 f_r=\exp(-c\Theta/E_r^{2/5}),\qquad f_z=\min\{1,C\xi e^{-cH/L}\}^{1/8}.
$$
在 $\Theta=0$ 时 $f_r=1$，在 $E_r=0<\Theta$ 时 $f_r=0$。以下每式的共同因子为 $B(t)=C_{G_*}\Lambda^4R_1^6 D_c^w(t)$。
$$
 \boxed{\begin{aligned}
 |\mathscr W_{\mathcal R}(s,t)|
 &\le B(t)\,\frac{M_j^7}{m(t)^6}\frac{L}{d}\,f_r,\\
 |\mathscr W_{\mathcal Z_{\rm noise}}(s,t)|
 &\le B(t)\,e^{2A_0}\frac{M_j^5}{m(t)^6}
      d^{-3/2}\xi^\alpha\,e^{-cH^2/d},\\
 |\mathscr W_{\mathcal Z_{\rm drift}}(s,t)|
 &\le B(t)\,e^{2A_0}\frac{M_j^5}{m(t)^6}
      \frac{L_*}{d^2}\xi^\alpha f_z .
 \end{aligned}}
 \tag{59.3}
$$
同样的界适用于在每条路径上先取终端绝对值、再将原源取绝对值后的积分。因此可保留每个事件的实际子集，包括时间对或出生位置的进一步限制。第三式也直接控制时钟充足的大位移并集。

## 3. 真实存活、应变与位移的概率界

先取固定截轴 $\varepsilon$。设 $S_j=C M_j^2r_x^2$，$S=C e^{2A_0}r_x^2 \xi^\alpha/d$。v0.57 的出生比较给 $\mathbb P(\kappa_\varepsilon>v_0)\le S_j$，比较过程的存活只依赖径向布朗噪声。v0.58 给 $\mathbb P(\mathcal A)\le S$，其中 $\mathcal A=\{\kappa_\varepsilon>v_m,\ C_{v_m}\ge q_0\}$。两项均可使用未截到一的上界，$S_j/S\le C\xi$。

**全段轴向尾。** 在出生缓冲内，实际轴向漂移累计至多 $4M_j(v_0-s)\le C\sqrt d$，用到 (50.1) 的原幅值滞后下界。出生缓冲的轴向布朗尾可与径向比较存活相乘。缓冲以后的轴向尾在 $v_0$ 对实际位置条件化，用 (51.6)，长度至多 $\sqrt d+d^{1/4}D(s,t)^{1/2}$，再乘 $\mathbb P(\kappa_\varepsilon>v_0)$。三角不等式和高斯尾给
$$
 \mathbb P(\kappa_\varepsilon>t,\ |\Delta Z|\ge h)\le C S_j e^{-ch/L},\qquad h\ge0 .
 \tag{59.4}
$$
其中确定性长度 $\sqrt d+d\,m(t)$ 也成立，因为实际轴向漂移全程至多 $d\,m(t)$，总轴向布朗增量与径向出生比较事件独立。两个长度可取较小者，得到 (59.2) 的 $L$。

**时钟不足的尾。** 在 $\{\kappa_\varepsilon>v_m,\ C_{v_m}<q_0\}$ 上，$\sup_{s\le v\le v_m} A_v>A_0+\frac\alpha2\log\xi$，否则逐时刻代入时钟积分便有 $C_{v_m}\ge q_0$。因此在 $\Theta>0$ 时，出生缓冲后的正应变时积分超过 $\Theta$。记 $f(v,r,z)=(b^r(v,r,z)/r)_+$。轴向对称速度的角向导数给 $\|f(v)\|_2\le C\|\nabla u(v)\|_2$，因为物理能量密度包含 $(b^r/r)^2+(u^\theta/r)^2$。原短时平滑给 $\|f(v)\|_\infty\le C m(v_m)^2$，$v_0\le v\le v_m$。由 (51.4) 的物理 Nash 界，$2\to\infty$ 范数为 $C(v-\tau)^{-3/4}$。对任意 $\tau\in[v_0,v_m]$ 和离轴起点，先按时间 $\eta>0$ 分开，再用 Cauchy–Schwarz，得到
$$
 \mathbb E_{\tau,x}\int_\tau^{v_m\wedge\kappa_\varepsilon} f(v,X_v)\,dv
 \le C\left(m(v_m)^2\eta+\eta^{-1/4}D(v_0,v_m)^{1/2}\right).
$$
取 $\eta=m(v_m)^{-2}E_r^{2/5}$，右侧为 $C E_r^{2/5}$。若 $\eta$ 超过本段长度，短时间项本身足够。$E_r=0$ 时正应变积分为零。这个上界统一到每个中途起时与位置。按 [Khas’minskii 的有序矩迭代](https://doi.org/10.1137/1104030)，积分的 $p$ 阶矩至多 $p!(C E_r^{2/5})^p$，于是以 $C' E_r^{2/5}$ 除后有指数矩至多二。最后在 $v_0$ 取条件期望，保留真实出生存活因子，得
$$
 \mathbb P(\kappa_\varepsilon>v_m,\ C_{v_m}<q_0)
 \le C S_j \exp(-c_1\Theta/E_r^{2/5}) .
 \tag{59.5}
$$

时钟不足还可在较早的确定截点检验。对每个原时间对，取 $v_0\le w_0\le v_m$。由于 $C_{w_0}\le C_{v_m}$，原低时钟事件已强迫
$
 \sup_{s\le v\le w_0} A_v>\tfrac12\log((w_0-s)/q_0).
$
把 (59.5) 中的 $(E_r,\Theta)$ 同时换成
$
 E_r(w_0)=m(w_0)D(v_0,w_0),\qquad
 \Theta(w_0)=\bigl(\tfrac12\log((w_0-s)/q_0)-A_b\bigr)_+,
$
同样的证明给原低时钟概率和 (59.3) 第一式。$w_0$ 可以依赖原时间对和已知的父历史。本式在每对固定的 $w_0$ 上估计原事件，故可对这些上界取下确界。

**充足时钟与轴向噪声的联合尾。** 对固定 $\lambda\in\mathbb R$ 令
$$
 M_v^\lambda=\exp\{\lambda(B^z_v-B^z_s)-\lambda^2(v-s)/2\}.
$$
用 v0.58 (58.5) 的同一停止时间 $\tau_\eta=\min(v_m,\kappa_\varepsilon,\inf\{C_v\ge q_0-\eta\})$。在 $\tau_\eta$ 前，$\mathscr S(q_0-C_v,Y_v)$ 的随机微分只含径向布朗积分，其与 $M_v^\lambda$ 的二次协变为零，尽管两者经由实际漂移耦合。由 Itô 乘法公式，停止的乘积为非负局部鞅。因此
$$
 \mathbb E\big[M_t^\lambda \mathscr S(q_0-C_{\tau_\eta},Y_{\tau_\eta})\big]
 =\mathbb E\big[M_{\tau_\eta}^\lambda \mathscr S(q_0-C_{\tau_\eta},Y_{\tau_\eta})\big]
 \le \mathscr S(q_0,r_x).
$$
等式用 $M^\lambda$ 在有限区间上的鞅性质。$\eta\downarrow0$ 时，$\mathcal A$ 上停止的 $\mathscr S$ 趋于一。Fatou、两侧 Chernoff 界给出
$$
 \mathbb P\!\left(\mathcal A,\ |\sqrt2(B_t^z-B_s^z)|\ge h\right)
 \le C S e^{-ch^2/d},\qquad h\ge0 .
 \tag{59.6}
$$
该联合界在原概率下同时保留时钟存活增益和轴向布朗尾。对 (59.1) 的噪声事件有 $|\sqrt2(B_t^z-B_s^z)|\ge|\Delta Z|/2$。

## 4. 读取同一个原终端，并保留源的径向因子

按轴向长度 $\ell_Z$ 把原接收端分段，段心 $z_i$，原质量 $N_i=\int_{\text{第 }i\text{ 段}}r_y\phi_t(y)\,d\bar y$，故 $\sum_iN_i=N_\phi(t)$。固定每个初始 $x$ 的受限终端 $\psi_i$，实际质量至多 $N_i$。令 $p=4/3$。v0.51 的角核和 Nash 矩，在 $v_0$ 或 $v_m$ 取条件期望，分别给
$$
 \begin{aligned}
 \mathbb E\!\left[|q[\psi_i](X_t)|^p\mathbf1_{\kappa_\varepsilon>t}\right]
   &\le C S_j (N_i/d)^p,\\
 \mathbb E\!\left[|q[\psi_i](X_t)|^p\mathbf1_{\{\kappa_\varepsilon>t\}\cap\mathcal A}\right]
   &\le C S (N_i/d)^p .
 \end{aligned}
 \tag{59.7}
$$
令 $a_i=|z_x-z_i|$。当 $a_i\ge4\ell_Z$ 且 $|\Delta Z|<a_i/2$，段内各 $y$ 有 $|Z_t-z_y|\ge a_i/2-\ell_Z/2\ge 3a_i/8$，所以 (51.7) 逐路径给 $|q[\psi_i](X_t)|\le C N_i/a_i^2$。在其余远轴向路径上，用 (59.7) 作 Hölder，概率带 $1/4$ 次幂。近段 $a_i<4\ell_Z$ 直接用 (59.7)。

- 对 $\mathcal R$ 取 $\ell_Z=L$。远段大位移的联合概率至多 $C S_j\min\{\exp(-c_1\Theta/E_r^{2/5}),e^{-ca_i/L}\}$。用两项的几何平均和 Hölder，得到每段期望上界
  $C S_j(N_i/d)f_r(1+a_i/L)^{-2}$，其中 $c$ 可取 $c_1/8$ 或更小。
- 对 $\mathcal Z_{\rm noise}$ 取 $\ell_Z=\sqrt d$。(59.6) 同时支付事件门 $H$ 和远段大位移所需的 $a_i/2$。将 $\max(H,a_i/2)^2\ge (H^2+a_i^2/4)/2$ 代入，得到每段期望上界
  $C S(N_i/d)e^{-cH^2/d}(1+a_i/\sqrt d)^{-2}$。
- 对 $\mathcal Z_{\rm drift}$ 取 $\ell_Z=L_*$。设 $U(h)=\min\{1,C\xi e^{-ch/L}\}$。由 (59.4) 和 $S_j/S\le C\xi$，$\{\kappa_\varepsilon>t\}\cap\mathcal A\cap\{|\Delta Z|\ge h\}$ 的概率至多 $C S U(h)$。远段大位移再给 $\min\{U(H),U(a_i/2)\}^{1/4}\le U(H)^{1/8}U(a_i/2)^{1/8}$。由于 $U(a_i/2)^{1/8}\le C(1+a_i/L_*)^{-2}$，得到每段上界 $C S(N_i/d) f_z(1+a_i/L_*)^{-2}$。最后一个衰减式在 $a_i\le C'L_*$ 由常数给出，在 $a_i>C'L_*$ 指数压过 $\xi$ 并控制平方尾。近段和远段小位移分别用 $U(H)^{1/4}$ 及 $U(H)$，在同一 $f_z$ 界内。

这三个估计都可将绝对值留在期望内。出生端 $r_x\le\Lambda R_1/m(t)$，$|G_\ell(s,x)|\le C_{G_*}M_j^5$。轴向段权积分为 $2\ell_Z$，径向的 $r_x^2$ 与物理测度合成 $\int_0^{\Lambda R_1/m(t)}r_x^3\,dr_x$。再用 $\sum_iN_i=N_\phi\le2R_1^2 m(t)^{-2}D_c^w(t)$，得到 (59.3)。同一路径在各截轴前相容，活至 $t$ 的事件递增，相关积分在活路径上相容。分正负部并用 (59.7) 传到去截轴极限，得到 (59.1) 对原有符号功的拆分。

## 5. 能统一支付的原余项

固定原参数和壳后，以下常数都对正规前缀 $T$ 一致。

1. **轴向噪声主导的原大位移。** 由 (59.3) 和 v0.58 (58.10) 的时间积分，
   $$
    |W_{\mathcal Z_{\rm noise}}|
     \le C e^{2A_0}\frac{(1+K)^\alpha}{\sqrt K}\,
      e^{-cB_0^2(1+K2^{4J})^{2\beta}}\,
      2^{-(8-4\alpha)J}P_c^w .
    \tag{59.8}
   $$
   常数可依赖壳、$G_*$、$\alpha$。这项对物理耗散大小无附加前件。若 $B_0>0$、$\beta>0$，同一噪声主导的大位移即使时钟不足也可支付。此时径向出生比较事件与总轴向布朗噪声独立，改用 $S_j$ 和 (59.7)，得原空间功上界 $B(t)M_j^7m(t)^{-6}d^{-1/2}e^{-cB_0^2\xi^{2\beta}}$。用 $e^{-cB_0^2\xi^{2\beta}}\le C_{p,B_0,\beta}\xi^{-p}$，$p>1/2$，逐出生档求和给 $C_{p,B_0,\beta}K^{1/2-p}2^{-(4+4p)J}P_c^w$，此项可只用于尚未支付的低时钟子集。
2. **前半程物理耗散小的原低时钟。** 若 $\alpha>0$，存在 $\varepsilon_\alpha>0$，在每个满足 $E_r\le\varepsilon_\alpha$ 的原时间对上，$f_r\le C_{\alpha,A_0}\xi^{-2}$。具体取 $c\alpha/(2\varepsilon_\alpha^{2/5})\ge2$，并把 $A_b-A_0$ 的正部收入固定常数。又因 $m(t)<2^{g+1}M_j$，$L\le C2^g\sqrt d\,\xi^{1/2}$。于是对固定 $t,j$，
   $$
    \int_{d>K2^{4g}/M_j^2} d^{-1/2}\xi^{-3/2}ds
    \le \frac{1}{K M_j}2^{-4g}.
   $$
   乘上 $2^g M_j^7 m(t)^{-6}$ 后得 $C K^{-1}2^{-9g}$，求和即给
   $$
    |W_{\mathcal R\cap\{E_r\le\varepsilon_\alpha\}}|
    \le C_{\alpha,A_0}K^{-1}2^{-9J}P_c^w.
    \tag{59.9}
   $$
   常数还依赖壳、$G_*$，后半程轴向长度可达确定性上界 $d\,m(t)$。若 $0\le\sigma<\alpha$，用 $w_0=\max\{v_0,s+(d/2)\xi^{-\sigma}\}$，则 $\Theta(w_0)\ge (A_0+\frac{\alpha-\sigma}{2}\log\xi-A_b)_+$。因此 (59.9) 可只要求 $E_r(w_0)\le\varepsilon_{\alpha-\sigma}$，在这段较短的实际窗口上读取耗散。若从原 $\alpha=0$ 的余项开始，可在其内部再用任一 $0<\tilde\alpha<1/2-\beta$ 的较低时钟门。低于新门的路径用本项，中间时钟带按充足时钟估计，在原轴向门内可用 v0.58 的放宽界。
3. **物理轴向长度适中的原大位移。** 若 $D(s,t)\le C_d\sqrt d\,\xi^{2\delta}$，其中 $\delta\ge0$、$\alpha+\delta<1/2$，则 $L\le(1+\sqrt{C_d})\sqrt d\,\xi^\delta$。即使令 $f_z=1$，固定 $t,j$ 的时间积分也至多
   $$
    C_{\alpha+\delta,K}M_j(1+g)2^{(-2+4(\alpha+\delta))g}.
   $$
   这是将 $M_j^2d$ 作为积分变量、积分 $d^{-3/2}\xi^{\alpha+\delta}(1+\log\xi)$ 的上界。乘 $M_j^5m(t)^{-6}$ 并求和，在该实际时间对子集上得到
   $$
    |W_{\mathcal Z_{\rm drift}\cap\{D(s,t)\le C_d\sqrt d\,\xi^{2\delta}\}}|
     \le C (1+J)2^{-(8-4(\alpha+\delta))J}P_c^w .
    \tag{59.10}
   $$
   常数依赖固定壳、$G_*$、$A_0,K,\alpha+\delta,C_d$。也可在此区域用同一界估整个充足时钟大位移项。(59.8) 和 (59.10) 在 (59.1) 中使用互斥事件。

## 6. 实质进展与剩余义务

(59.8) 从原补集直接去掉一类实际大位移，(59.9) 和 (59.10) 分别支付原低时钟和大轴向漂移的一部分。三条费用均沿真实滞后直接积分。整档累计出生量可留给其它比较界，本步每项费用由原接收耗散和 (59.3) 的物理权给出。

有限物理耗散本身无法推出两个充分门遍及全部滞后。作为标量核对，取 $T_*=1$、$m(v)=(1-v)^{-3/5}$、物理耗散密度 $(1-v)^{-9/10}$。对固定档差 $g\ge1$ 的档首对，$d\asymp M_j^{-5/3}$、$\xi\asymp M_j^{1/3}$、$E_r\asymp M_j^{5/6}$、$D(s,t)/\sqrt d\asymp M_j^{2/3}$。物理耗散有限，且这些对最终处于原超长滞后。在每个允许的 $\delta<1/2-\alpha$ 下，$D(s,t)/\sqrt d$ 可超过 $\xi^{2\delta}$。此算例只核对标量充分门，未对真实 NS 余项给出下界。

下一项在原同阶壳上检查：沿较早截点仍无法支付的低时钟路径的实际源和接收能否共享一次物理耗散费用，以及充足时钟、流动主导、物理轴向长度过大的路径是否有原符号抵消。对尚未支付的路径可用 (59.3) 的实际时间权；从该上界推出统一 $P_c$ 小份额仍待证明。并行 [原出生间隙的终点层](terminal-gap-log-strip-payment-20261202.md) 作用于回溯时刻 $v$；本稿使用原出生滞后 $t-s$，组合时应在同一原查询建立有符号相减恒等式。原全空间 $P_c/24+C_J$、首次奇异共同载体及 Hall／Ξ 出口仍开放。

证据等级为内部解析。复核了角向能量分量、应变时间拆分和矩迭代、联合鞅的停止极限、同一终端的条件矩和三个时间幂次。标量计算核对的是解析式的代数一致性。独立数学复核待做。在线 BRK 根契约当前覆盖归一化周期瞬时场。
