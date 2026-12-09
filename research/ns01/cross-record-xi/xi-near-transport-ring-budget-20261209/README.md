# 近端输运失配的圆环核与径向漂移支付

2026-12-09（Asia/Shanghai），NS-01 / Ξ。推导基准 5afc24bdfb34594baac339ac55d5df42d2b8a6c6。承接 [#343 原输运失配的距离及前缀支付](../xi-transport-complement-radial-gap-20261209/README.md) 和 [#324 原互补项](../xi-local-endpoints-complement-work-20261208/README.md)。

在 #343 余下的原边中，保留接收圆环可用对数核代替近到达处的 \(\rho/\sqrt{t-s}\) 上界。结合接收变差和同窗轴向旋流耗散，得到一个统一收缩的接收半径上界。在剩余半径内，可再用同一条实际路径的累计径向漂移付掉部分原功，即使路径最后回到出生半径附近。

## 1. 原有符号读数

与 #343 相同，固定三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解。设 \(W=[b,T]\) 为 [#308 同父超额窗](../xi-fresh-signed-work-windows-20261208/README.md)，\(d=t-s\)、\(l=\sqrt d\)、\(D(s,t)=\int_s^t\|\nabla u(v)\|_{2,\mu}^2\,dv\)，\(d\mu=r\,dr\,dz\)。已付长滞后以后有 \(l<C_{\rm lag}a_W/\epsilon_{\rm lag}\)，其中 \(a_W=\int_W A_{\rm in}(t)\,dt\) 是原接收内区的轴向变差时间积分。

只在 #343 中 \(R_{\rm tr}^{\rm rem}\) 表示的原边上分账。保留原出生门 \(\eta_t(s)\)、接收集合 \(B\)、内区 \(\rho<h_\delta(t)\)、前缀筛选及每个整对共用的 \(E\)。每条边的贡献是
\[
 \sigma_{xy} a_{I,J}T_{s,t}(K_y\mathbf1_E)(x),\quad
 x=(r,z_x),\quad y=(\rho,z_y),\quad
 a_{I,J}=\frac{4g_Ig_J}{m_a\sqrt{r\rho}}.
\]
四端符号来自 [#295 (3)](../xi-paired-level-interval-sign-20261206/README.md)。绝对上界只对本轮扣除的原边或路径取值。其他读数继续用原符号。此前已经付掉的边和整对留在 #343 的各自分账内。

## 2. 实际角向平均给出的对数界

记 \(X=(R,Z)\)、\(\delta=|X-y|_{\rm 子午}\) 为子午面欧氏距离，\(\log_+v=\max(0,\log v)\) 并约定 \(\log_+0=0\)。由 [#289 (2)](../xi-whole-gate-axial-sign-20261206/README.md) 的正偶角核，
\[
 0\le K_y(X)\le C\bigl(1+\log_+(\rho/\delta)\bigr).
 \tag{1}
\]
当 \(\delta\ge\rho/2\) 时用 #289 的倒距离界。当 \(\delta<\rho/2\) 时 \(R\asymp\rho\)，对 \(\vartheta\in[0,\pi]\) 有
\[
 |X-y_\vartheta|^2=\delta^2+2R\rho(1-\cos\vartheta)
 \ge \delta^2+c\rho^2\vartheta^2.
\]
乘原核前因子 \(R/2\)，在 \(0<\vartheta<\delta/\rho\) 积出常数，在其后的角区积分 \(1/\vartheta\) 得 (1)。这一圆环奇性的对数阶也见流函数核的显式展开。[Gallay–Šverák，§2 及引理 2.1](https://www-fourier.univ-grenoble-alpes.fr/~gallay/CauchyAxi.pdf#page=7)

半径 \(h\le\rho\) 的子午圆盘物理体积为 \(\pi\rho h^2\)。由 [v0.51 (51.4)](../xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 的实际次概率核和物理 Nash，对 \(\delta<\rho e^{-v}\) 的实际到达质量至多 \(\min\{1,C(\rho/l)^3e^{-2v}\}\)。对 \(v>0\) 分层积分，先积到 \(\tfrac12\log_+(C(\rho/l)^3)\)，再积指数尾，加上核的常数项即得
\[
 \boxed{\quad
 T_{s,t}(K_y\mathbf1_E)(x)
 \le C\min\{\rho/l,\ 1+\log_+(\rho/l)\}.
 \quad}
 \tag{2}
\]
第一项取自 [#293 (3)](../xi-two-end-axial-transport-20261206/README.md) 的弱 \(L^3\) 界和总质量至多一的直接分层形式。两界均使用实际终端和原 \(E\)。全段密度的常数与轴截断一致。核在圆环上的奇点对物理转移零测，非负终端可用单调极限。传播可以有很大的真实径向或轴向位移。

对数增长在单边、只知次概率质量与三维密度的估计里会出现。固定 \(\rho/l\gg1\)，取以 \(y\) 为中心、半径 \(h=(l^3/(\pi\rho))^{1/2}\) 的子午圆盘上的均匀物理概率，其密度等于 \(l^{-3}\)。原核在 \(\delta\le h\) 上满足 \(K_y\ge c\log(\rho/h)-C\)，因为在 \(\delta/\rho\le\vartheta\le1/4\) 的正余弦区间积分得到对数，负余弦的角区贡献绝对值有界。因此这个概率测度读出 \(\gtrsim\log(\rho/l)\)。此检验限于角核与密度条件，并未指定原门内的四端净功。

## 3. 接回同窗耗散并支付接收半径外层

对一个物理半径 \(R_0>0\)，设
\[
 \begin{split}
 A_{R_0}(t)&=\mathbf1_B(t)\int_{R_0\le\rho<h_\delta(t)}
                                  \rho|G_k(t,y)|\,d\mu(y),\\
 a_{R_0}&=\int_W A_{R_0}(t)\,dt,\qquad b_{R_0}=\|A_{R_0}\|_{L^2(W)},\\
 E_{R_0}&=\sup_{t\in W}\|u^\theta(t)\mathbf1_{\{\rho\ge R_0\}}\|_{2,\mu}^2,\qquad
 D_{z,R_0}=\int_W\|\partial_z u^\theta(t)\mathbf1_{\{\rho\ge R_0\}}\|_{2,\mu}^2\,dt.
 \end{split}
\]
在同一个原接收域使用 \(\rho|G_k|\le 2|u^\theta\,\partial_z u^\theta|/\rho\)，故
\[
 b_{R_0} R_0 \le 2\sqrt{E_{R_0}D_{z,R_0}}.
 \tag{3}
\]
这两个物理量可仅在积分的同一接收域上取得。以下也用全旋流能量 \(E_0\) 和轴向耗散 \(D_{z,0}\) 作统一上界。

在 #343 所用的两份 coarea 测度下，\(a_{I,J}d\nu_\ell d\nu_k\) 消去额外权，留下 \(r\rho\,dr\,d\rho\,dh\,dh'\,ds\,dt\)。在绝对界中将出生端点以全变差 \(\int|G_\ell|\,d\mu\le C D_c(s)\) 计量。接收端把 (2) 的第二项除以 \(\rho\) 后并入 \(\rho|G_k|\)。对固定 \(d>0\)，\((1+\log_+(\rho/l))/\rho\) 关于 \(\rho\) 非增。于是把 \(\rho\ge R_0\) 的非负上界扩回原内区后，该批绝对边功至多
\[
 C\int_W D_c(s)
   \int_{W\cap\{t>s\}} A_{R_0}(t)\,
         \frac{1+\log_+(R_0/\sqrt{t-s})}{R_0}\,dt\,ds .
 \tag{4}
\]
在取上界前仍使用原门和原剩余边。每个原整对最多计四条边。此处也可在内层保留真实 \(\eta_t(s)\) 以缩小上界。

对任意 \(L>0\)，用 \(\log_+(R_0/\sqrt d)\le\log_+(R_0/L)+\log_+(L/\sqrt d)\)，并且
\[
 \int_0^\infty \log_+(L/\sqrt d)^2\,dd=L^2/2.
\]
内层时间积分至多 \(R_0^{-1}[a_{R_0}(1+\log_+(R_0/L))+b_{R_0}L/\sqrt2]\)。若 \(a_{R_0}=0\)，该分支为零。其余取 \(L=a_{R_0}/b_{R_0}>0\)，用 (3) 得
\[
 \boxed{\quad
 \mathcal A(W;\rho\ge R_0)\le
 C P_c(W)\frac{a_{R_0}}{R_0}
 \left(1+\log_+\frac{2\sqrt{E_{R_0}D_{z,R_0}}}{a_{R_0}}\right).
 \quad}
 \tag{5}
\]
左侧是原剩余边的绝对功积分。右侧只用实际窗内的质量和物理范数，统一于出生时刻、出生档、接收前缀系数及可取到的最短时差。

由于 \(a(1+\log_+(b/a))\) 在 \(a,b>0\) 上对两变量非减，(5) 可依次用 \(a_W,E_0,D_{z,0}\) 放宽。定义
\[
 L_W=a_W\left(1+\log_+\frac{2\sqrt{E_0D_{z,0}}}{a_W}\right),
 \qquad R_{\epsilon}(W)=C_*L_W/\epsilon .
 \tag{6}
\]
对任意预设 \(\epsilon>0\)，选通用 \(C_*\) 后，所有 \(\rho\ge R_\epsilon(W)\) 的 #343 剩余边合计可用 \(\epsilon P_c(W)\) 支付。若 \(a_W=0\)，原功为零。由物理耗散 \(a_W\to0\)，以及 \(a_W\log_+(b/a_W)\le 2\sqrt{a_W b}\) 和 \(b=2\sqrt{E_0D_{z,0}}\) 有界，(6) 随晚窗收缩至零。原接收内区上界 \(h_\delta(t)\) 仍先行使用。

例如在标量尺度 \(l\asymp a_W\asymp h\)、\(D(b,T)\asymp h\)、\(E_0\lesssim1\)、\(r=\rho\asymp h^{3/4}\) 及端点距离 \(O(h)\) 时，(6) 的半径至多 \(C_\epsilon h(1+|\log h|)\)，小于该接收半径。旧 \(\rho/l\) 核的整窗变差系数 \(a_W/l\) 仍可为常数，同时 #343 的端点距离条件可保留该边。若实际终端外的旋流耗散尾量在尺度检验中为 \(h\)，原 \(h_\delta(t)\) 可为 \(\sqrt h\) 量级，仍远大于本轮半径。这个检验区分的是上界与原空间条件的强弱。

## 4. 已近距离的端点也可有过大的累计径向漂移

先扣 §3 的接收半径外层。以下只在剩余边上的真实传播中，定义存活路径的
\[
 B^r_{s,t}=\int_s^t |b^r(v,R_v,Z_v)|\,dv,\qquad
 A(s,t)=d^{1/4}\sqrt{D(s,t)} .
\]
沿用 #343 §2 的指数矩。它由 \(L^6\to L^\infty\) Nash、三维 Sobolev 和有序 Markov 迭代得出，故次概率事件 \(B^r_{s,t}>q\) 的质量至多 \(Ce^{-c q/A(s,t)}\)。条件只作用于存活路径，证明时可对截轴停止积分。\(D=0\) 时实际累计漂移为零。

将该路径事件和原 \(E\) 的终端掩码相交。这个终点次测度由全转移测度支配，故仍有 \(C l^{-3}\) 的物理密度上界。用 #293 的弱 \(L^3\) 分层，得
\[
 \mathbb E_{s,x}\!\left[K_y(X_t)\mathbf1_E
                      \mathbf1_{\{B^r_{s,t}>q\}};\ {\rm 存活}\right]
 \le C\frac{\rho}{l}\exp(-c' q/A(s,t)).
 \tag{7}
\]
给定第二个预留系数 \(\epsilon_r>0\)，取
\[
 q_{\epsilon_r}(s,t)=\frac{A(s,t)}{c'}
                       \log\left(e+\frac{C_\# a_W}{\epsilon_r l}\right).
 \tag{8}
\]
在 \(D=0\) 时大漂移事件取空集。代入 (7) 得 \(C\epsilon_r\rho/(C_\#a_W)\)。按 #343 的原 coarea 将 \(\rho\) 放回接收变差，再对 \(W\) 求积得 \(\epsilon_r P_c(W)\)（选通用 \(C_\#\)）。即使径移的正负方向后来相抵，(7) 仍只读真实路径上的绝对漂移。补集保留相同的 \(\sigma_{xy},a_{I,J}\)、传播和原 \(E\)。当 \(l/a_W\) 很小时，(8) 小于使用 \(C_{\epsilon_r}\sqrt{a_WD(s,t)}\) 的统一尺度。对整个短滞后层，(8) 受 \(C_{\epsilon_r,\epsilon_{\rm lag}}\sqrt{a_WD(b,T)}\) 支配并随晚窗趋零，因为 \(\sqrt x\log(e+C/x)\) 在 \(0<x\le C_{\rm lag}/\epsilon_{\rm lag}\) 上有界。

## 5. 整窗余额与后续判据

记 \(R_{\rm tr}^{\rm near}\) 为从 #343 的 \(R_{\rm tr}^{\rm rem}\) 中先去掉 §3 的全部外层边、再仅在补集去掉 §4 的大漂移事件以后的精确有符号和。由两次不交切分，
\[
 R_{\rm tr}^{\rm rem}\le R_{\rm tr}^{\rm near}+(\epsilon+\epsilon_r)P_c(W).
\]
代入 #343 (7)。令 \(\alpha_{343}\) 为该式已经付掉的系数之和，则同一个 \(W\) 上
\[
 R_{\rm tr}^{\rm near}+R_{\rm near,nc}
 +\sum_{\rm low}\mathcal B_C
 +\sum_{\rm low,\ \Theta^{\rm time}>K}\mathcal E_C
 +\sum_{C\in\mathscr J_{\lambda,\gamma}}R_C
 \ge(1/256-\alpha_{343}-\epsilon-\epsilon_r)P_c(W)+1.
 \tag{9}
\]
旧份额固定为至多 \(1/512\) 时，新份额之和选至多 \(1/1024\) 即保留 \(P_c(W)/1024+1\)。若从一开始将九项的总份额选至多 \(1/512\)，(9) 可保留 \(P_c(W)/512+1\)。该 \(+1\) 属于 (9) 的整个有符号余额。

实质推进是用物理旋流预算支付了接收半径外层，无需有界的接收时钟。第二笔支付覆盖了部分会返回近处的高累计径向漂移路径。剩余 \(R_{\rm tr}^{\rm near}\) 的接收半径小于 (6)，出生半径至多 (6) 加上 #343 (3) 的距离尺度，累计径向漂移受 (8) 限制。三个物理尺度都缩小。除以 \(\sqrt d\) 后仍可发散。下一项在这个实际剩余层检验反号端点的正功，分别读取出生时已在接收中点有利侧的端点及输运中实际越过中点的路径，并将所需同域耗散接回原整窗预算。整份互补余额、\(P_c/256+C\) 和同族 Hall 开放。

证据为连续解析推导与 [625 组数值和 14,144 组精确算术复算](check.py)。圆环核与时间积分用数值检查。coarea、尾界及原符号分账用精确算术检查。连续部分待独立复核。BRK 的实时根契约和前沿同在 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，范围为归一化周期光滑瞬时场。本次同父窗口的解析估计独立于该形式验收范围。
