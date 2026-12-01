# Ξ v0.61 超长滞后的实际到达与共同轴向带

2026-12-02（Asia/Shanghai），NS-01。推导基准 BRK main f981527eb82c10d4a50512765b5d62e172b32c83。承接 [v0.60 的双端同壳耗散](xi-v060-ultralong-two-endpoint-shell-dissipation-20261202.md) 与 [v0.59 的真实路径尾](xi-v059-ultralong-radial-strain-and-axial-tail-20261202.md)。直接使用 [v0.49 的终端角核](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md)、[v0.51 的物理 Nash 矩](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 和 [v0.57 的出生存活](xi-v057-comparable-radial-shell-survival-20261202.md)。

本步估计同壳中的两种空间分离：实际伴随路径终点远离接收位置，以及实际轴向位移过长。扣除后二端位于随峰值档收缩的轴向带内。剩余带内的原功还受两端局部旋流耗散与同一真实伴随到达概率的共同约束。

## 1. 原对象及实际终端坐标

沿用黏性一、三维全空间、无外力、有限能量、严格轴对称强父解和原正规前缀 $a\le s<t\le T<T_*$。仍取原 $F=f/r$、$H_q=(F^2-q^2)_+$、$G_\ell=\partial_z H_\ell$、$\ell\ge k>0$、$d\bar x=r\,dr\,dz$、$P_c$ 及原 $D_c^w$。固定原同阶径向条件及接收壳 $R_0/m(t)\le r_y\le R_1/m(t)$。用 v0.60 的 $\mathcal S_n$、$\mu_n,\nu_n$、$B_{jn}^{\rm S},B_n^{\rm R}$ 及实际档 $s\in\mathcal I_j,\ t\in\mathcal I_n$。设
$$
 g=n-j\ge J,\qquad d=t-s,\qquad \zeta=M_j^2 d,\qquad \zeta_0=K2^{4g},\qquad \xi=1+\zeta .
$$
保留 $\zeta>\zeta_0$、原时间门及可测空间权 $0\le c(s,t,x,y)\le1$。$\phi_t=wH_k\mathbf1_{\rm shell}$、$\psi_x=c(s,t,x,\cdot)\phi_t$，同阶条件并入 $c$。两端空间权分别轴对称。

分别对 v0.59 的两个互斥余项处理。低时钟事件 $\mathcal E\subset\mathcal R$ 取 $p=1$；充足时钟、实际流动主导的大轴向位移 $\mathcal E\subset\mathcal Z_{\rm drift}$ 取 $p=2-\alpha$，$\alpha$ 为原时钟门指数。先从原事件中去掉 v0.59 已付部分。在余项上已用 v0.60 (60.7) 支付参数为 $\lambda_0>0$ 的时间对子集。本稿只在其原时间补集上工作。令
$$
 B=\min\{B_{jn}^{\rm S},B_n^{\rm R}\},\qquad
 \zeta_*=(\lambda_0M_j B)^{1/p},\qquad d_* = \zeta_*/M_j^2 .
 \tag{61.1}
$$
每个还活跃的时间对满足 $\zeta_0<\zeta<\zeta_*$ 与 $d<d_*$。因此只需讨论 $B>0$、$\zeta_*>\zeta_0$ 的档对。路径仍是原截轴伴随 $X_t=(R_t,Z_t)$ 的去截轴极限。路径事件按实际 $(s,t,x)$ 定义，原配对权保留在 $\psi_x$ 中。

## 2. 把路径终点和实际接收者分开读取

设 $\mathcal K(X,y)$ 为原 $q$ 中已经完成角向积分的有符号环核。对固定的 $\psi\ge0$ 有 $q[\psi](X)=\int\mathcal K(X,y)\psi(y)\,d\bar y$。记
$$
 Q_\psi(X)=\int|\mathcal K(X,y)|\psi(y)\,d\bar y,\qquad
 a(X,y)=\sqrt{(R-r_y)^2+(Z_X-z_y)^2}.
$$
v0.49 §3 的两个半径区给 $|\mathcal K(X,y)|\le Cr_y\langle |X-y_\theta|^{-2}\rangle_\theta$，其中 $y_\theta$ 为接收环上的三维点。确切地，当 $R\le2r_y$ 直接用核绝对值；当 $R>2r_y$，先把相差 $\pi$ 的角度成对，配对核至多为 $Cr_y/[R^2+r_y^2+(Z_X-z_y)^2]$，且分母与环上各平方距离可比。于是
$$
 |\mathcal K(X,y)|\le Cr_y/a(X,y)^2 .
 \tag{61.2}
$$
$Q_\psi$ 由三维一阶势支配，具有 (51.7) 同样的弱 $L^{3/2}$ 界，质量为 $N_\psi=\int r_y\psi\,d\bar y$。因此 v0.51 的矩计算，以及 v0.59 的出生缓冲或中点条件化，均对 $Q_\psi$ 成立。

固定原出生点，取常数足够大的
$$
 S_{\mathcal R}=C_0M_j^2 r_x^2,\qquad
 S_{\mathcal Z}=C_0e^{2A_0}r_x^2\,\xi^\alpha/d .
$$
在对应类别上简写 $S_{\mathcal E}$。对任意固定非负子终端 $\psi\le\phi_t$，
$$
 \mathbb P(\mathcal E)\le S_{\mathcal E},\qquad
 \mathbb E[Q_\psi(X_t)^{4/3}\mathbf1_{\mathcal E}]
       \le C S_{\mathcal E}(N_\psi/d)^{4/3}.
 \tag{61.3}
$$
第一类用出生存活和 $v_0$ 后的条件矩；第二类用事件包含于 $v_m$ 的充足时钟事件再条件化。存活至 $t$ 包含在 $\mathcal E$ 中。$S_{\mathcal E}$ 无需截到一。两式对截轴参数一致。各个掩码只依赖实际出生点、路径和接收者的子午坐标，故可以在环核内对实际接收者和路径同时切分。角向积分已完成，绝对积分由 (61.3) 及原源范数控制。分正负取极限恢复同一原有符号功。

以后若某个子查询的绝对终端读数至多 $CS_{\mathcal E}N_\psi/d$ 乘一个非负系数 $\omega(s,t)$，则 v0.60 的同一两端计算给
$$
 |\mathscr W_{\rm part}(s,t)|
 \le C2^{-3g}\frac{M_j\omega(s,t)}{\zeta^p}
       \min\{u_n(s)D_c^w(t),C_n(s)v_n(t)\}.
 \tag{61.4}
$$
这里同阶条件仍使 $r_x\le\Lambda R_1/M_n$。若 $M_j\omega/\zeta^p\le1/(\lambda B)$，则累计至多 $C\lambda^{-1}2^{-3J}P_c(a,T)$。事实上，当 $B=B_{jn}^{\rm S}$ 时，对固定 $t,j$ 用 $\int d\mu_n/B\le1$ 再按 $g$ 求和；当 $B=B_n^{\rm R}$ 时，对固定 $s,n$ 用 $\int d\nu_n/B\le1$ 再按 $\sum_nC_n(s)\le N_*D_c(s)$ 求和。档对按选定的较小总量分割，平局归出生端。下文取任意 $\lambda>0$。

## 3. 支付远端读取和过长的实际轴向位移

**路径终点远离接收者。** 对应档对定义固定的子午到达半径
$$
 a_{jn}=\bigl(\lambda B/M_j\bigr)^{1/2}\zeta_0^{(1-p)/2}.
 \tag{61.5}
$$
在每条路径上，对满足 $a(X_t,y)\ge a_{jn}$ 的实际接收者 $y$ 读取该环核部分。由 (61.2) 与 (61.3)，绝对读数至多 $CS_{\mathcal E}N_\psi/a_{jn}^2$，即在 (61.4) 取 $\omega=d/a_{jn}^2$。因 $p\ge1$，
$$
 M_j\zeta^{-p}\,d/a_{jn}^2
   =\frac{1}{\lambda B}(\zeta/\zeta_0)^{1-p}
   \le\frac{1}{\lambda B}.
$$
因此这部分的全部实际功付到 $C\lambda^{-1}2^{-3J}P_c$。此式允许路径走过任意实际轴向距离，扣除的是其最终对子午距离较远的接收者的势读取。

**实际轴向位移过长。** 置 $\Delta Z=Z_t-z_x$、$D_j=D(\inf\mathcal I_j,T_*)$，其中 $D$ 为原物理耗散。取
$$
 \begin{aligned}
 L_*&=\sqrt{d_*}+d_*^{1/4}\sqrt{D_j},&
 Y&=1+\lambda M_j B/\zeta_0^p,\\
 h_{\rm phys}&=C_*L_*[1+\log(1+\zeta_*)+\log Y],&
 h_{\infty}&=2M_n d_*+C_*\sqrt{d_*}\,[1+\log Y]^{1/2},\\
 h_{jn}&=\min\{h_{\rm phys},h_\infty\}.&&
 \end{aligned}
 \tag{61.6}
$$
常数 $C_*$ 足够大。v0.59 (59.4) 给 $\mathbb P(\mathcal E,|\Delta Z|>h_{\rm phys})\le CS_{\mathcal E}Y^{-4}$，因为真实物理长度 $L(s,t)\le L_*$，出生存活上界与 $S_{\mathcal E}$ 的比至多 $C\xi\le C(1+\zeta_*)$。

另一界来自 $|\Delta Z|\le m(t)d+\sqrt2|B_t^z-B_s^z|$。出生短缓冲的径向比较存活事件与全段轴向布朗噪声独立，故对低时钟类可乘上 $S_{\mathcal R}$。充足时钟类直接用 v0.59 (59.6) 的联合鞅界，乘上 $S_{\mathcal Z}$。这给 $\mathbb P(\mathcal E,|\Delta Z|>h_\infty)\le CS_{\mathcal E}Y^{-4}$，其中 $m(t)d\le2M_nd_*$。两界皆成立，故可取较小的 $h_{jn}$。在已剔除 $(61.5)$ 的远端部分之后，再对 $|\Delta Z|>h_{jn}$ 用 (61.3) 作 Hölder，读数系数为 $\omega\le C/Y$，故同样可用 (61.4) 支付。

由两项几何限制，剩余实际三元组 $(x,X_t,y)$ 满足
$$
 a(X_t,y)<a_{jn},\qquad |\Delta Z|\le h_{jn},\qquad
 |z_x-z_y|<\ell_{jn}:=a_{jn}+h_{jn}.
 \tag{61.7}
$$
在趋晚档对上 $B\le B_n^{\rm R}\to0$，由 (61.1) 和 $\zeta_0<\zeta_*$ 也必有 $M_j\to\infty$。因此 $a_{jn}=o(M_j^{-1/2})$。对于低时钟 $p=1$，$d_*=\lambda_0 B/M_j$，从 $h_{\rm phys}$ 得
$$
 \ell_{jn}=o\!\left(M_j^{-1/4}\log(2+M_j/m(a))\right).
$$
对于固定时钟门 $\alpha=0$ 的大轴移 $p=2$，$\zeta_0<\zeta_*$ 给 $2^g\le C(M_jB)^{1/8}$，故 $2M_n d_*\le C M_j^{-3/8}B^{5/8}$。$h_\infty$ 的高斯部分及 $a_{jn}$ 均更小，得
$$
 \ell_{jn}=o(M_j^{-3/8}) .
 \tag{61.8}
$$
所有半径使用固定档对及同一父历史。它们是物理距离，尚未达到接收峰值的抛物尺度。

## 4. 在共同轴向带上读取两端耗散与实际到达

对每档对、每类 $p$ 固定以 $\ell_{jn}$ 分割的轴向区间 $I_i=[i\ell_{jn},(i+1)\ell_{jn})$，$i\in\mathbb Z$，及扩大区间 $I_i^\#=[(i-1)\ell_{jn},(i+2)\ell_{jn})$。标记由实际接收者 $z_y\in I_i$ 唯一确定。由 (61.7)，原出生点属于 $\mathcal S_n\cap\{z_x\in I_i^\#\}$，且实际路径终点属于
$$
 \mathcal T_i=\{z\in I_i^\#,\quad \operatorname{dist}(r,[R_0/(2\Lambda M_n),\,\Lambda R_1/M_n])\le a_{jn}\}.
$$

记 $u_{jn,i}(s),C_{jn,i}(s)$ 为 v0.60 的 $u_n(s),C_n(s)$ 限制到源区 $\mathcal S_n\cap\{z\in I_i^\#\}$ 的密度，$v_{jn,i}(t),D_{c,jn,i}^w(t)$ 为 $v_n(t),D_c^w(t)$ 限制到 $z\in I_i$ 的密度。对原出生点 $x$，定义
$$
 \begin{aligned}
 \gamma_i(s,t,x)&=
   \frac{\mathbb P_{s,x}(\mathcal E,\ |\Delta Z|\le h_{jn},\ X_t\in\mathcal T_i)}
        {S_{\mathcal E}(s,t,x)},\\
 \bar\gamma_i(s,t)&=
   \frac{1}{u_{jn,i}(s)}
   \int_{\mathcal S_n,\ z_x\in I_i^\#}
       r_x|G_\ell(s,x)|\,\gamma_i(s,t,x)\,d\bar x .
 \end{aligned}
 \tag{61.9}
$$
在相应分母为零时取零。两者在 $[0,1]$ 内，分母是原存活上界，不把 $\gamma_i$ 解释为以事件 $\mathcal E$ 条件化的概率。它保留源实际活跃的位置与同一条伴随的实际终点。

在每个出生点，用 $Q_{\psi_x\mathbf1_{I_i}}$ 支配该带残留的实际路径—接收子核，且路径事件是 (61.9) 的分子事件的子集。用 (61.3) 与 Hölder，读数至多 $CS_{\mathcal E}N_{\phi_t\mathbf1_{I_i}}\gamma_i^{1/4}/d$。积分时 $r_x^2|G_\ell|\le(\Lambda R_1/M_n)r_x|G_\ell|$；对后一个实际源测度用 Jensen，得到
$$
 |\mathscr W_{jn,i}^{\rm near}(s,t)|
 \le C\,2^{-3g}\frac{M_j\bar\gamma_i^{1/4}}{\zeta^p}
        \min\{u_{jn,i}(s)D_{c,jn,i}^w(t),\,C_{jn,i}(s)v_{jn,i}(t)\}.
 \tag{61.10}
$$
同一式也估计原带内逐环核绝对积分。它只用了实际到达概率及 v0.60 的两端密度关系。

令 $U_{jn,i}(s)$ 和 $V_{jn,i}(t)$ 为 v0.60 (60.6) 的平方根累计量，分别用局部 $u_{jn,i}(s)\,ds$ 和 $v_{jn,i}(t)\,dt$ 替换原全轴向测度。再付掉
$$
 \zeta^p\ge\lambda M_j\bar\gamma_i^{1/4}\min\{U_{jn,i}(s),V_{jn,i}(t)\}
 \tag{61.11}
$$
的原带内功。对源侧条件，固定 $t,j,i$ 后用 $\int_{\mathcal I_j} u_{jn,i}\,ds/U_{jn,i}\le 2$，再用 $\sum_iD_{c,jn,i}^w=D_c^w$ 与 $g$ 的几何和。对互补的接收侧条件，固定 $s,n,i$ 后用 $\int_{\mathcal I_n}v_{jn,i}\,dt/V_{jn,i}\le2$，再用 $\sum_i C_{jn,i}\le3C_n$ 与环带有限重叠。零累计量按 v0.60 处理。故 (61.11) 总费用又至多 $C\lambda^{-1}2^{-3J}P_c$。各档对可用各自网格，源侧固定 $j$ 后才汇总接收带；接收侧每个实际 $s$ 确定 $j$。两次积分都没有乘以轴向带的数量。

## 5. 实质进展与仍需读取的符号

新增的三项费用使用互斥的原路径—接收三元组或带内时间对，合计仍至多 $C\lambda^{-1}2^{-3J}P_c$。因此未付项需同时满足 (61.7) 的实际到达和两端轴向邻近，以及
$$
 M_j\bar\gamma_i(s,t)^{1/4}\min\{U_{jn,i}(s),V_{jn,i}(t)\}
 >\zeta^p/\lambda .
 \tag{61.12}
$$
有限物理耗散使带宽随峰值档收缩。这个必要条件保留分别在真实出生时间和接收时间的两端高耗散，以及由前者实际出发的到达读数；它未绑定一条跨全部峰值档的共同轴向带，亦未给出未付符号净功的上界。近场仍有正负贡献。对 $R_t,r_y>0$ 的非奇异点，角核按相反角配对得到正的角积分，故 $\operatorname{sgn}\mathcal K(X_t,y)=\operatorname{sgn}(Z_t-z_y)$，原源符号仍是 $\partial_z H_\ell(s,x)$。下一项检验该局部实际入射的两种符号权如何相加，或证明局部两端费用无法在同一父历史上反复超过 (61.12)。

并行 [截断时刻的联合读数](cut-time-reader-and-generated-label-energy-audit-20261202.md) 针对原时间门；这里的路径抵达和环接收切分留在真实伴随中。组合须以同一原查询的有符号差式对接。原全空间 $P_c/24+C_J$ 和首次奇异共同载体继续开放。

证据为内部解析，核对了角积分后的绝对核、截轴矩、两个位移尾、同一实际终端的精确切分、局部费率和网格重叠。独立数学复核待做。在线 BRK 根契约仍是归一化周期瞬时场。
