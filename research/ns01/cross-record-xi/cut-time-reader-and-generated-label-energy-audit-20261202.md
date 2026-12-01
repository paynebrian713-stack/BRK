# 截断时刻的联合读数与真实生成标签的能量审查

2026-12-02（Asia/Shanghai），NS-01。解析基准：2648379db8a4e4cc4f60dd84afe744b66c9ddcff；整合基准：8235a73bc1a264203282197c1e54abb40dedcfbd。

本稿承接[原出生间隙内的终点层支付](terminal-gap-log-strip-payment-20261202.md)、[热参考与早期源支付](weighted-heat-endpoint-and-old-source-payment-20261202.md)、[固定远距输运支付](long-lag-terminal-transport-reduction-20261201.md)及[Ξ v0.54](xi-v054-long-lag-signed-endpoints-transport-20261201.md)。精确结论是：未付热端点与此前输运的合计等于一个实际生成标签在截断时刻的热读数。另构造同一真实正规 NS 历史上的平方源标签，证明源停止后速度能量仍可严格增长。后者审查一种通用简化，不是否定原固定档差查询的反例。本轮没有新增已付的 \(P_c\) 份额。

## 1. 保持的对象、量词与已有费用

沿用三维全空间、黏性一、无外力、有限能量且环量有界的严格轴对称强父解，以及每个正规前缀 \(0<a\le T<T_*<\infty\)。实际子午速度为 \(b\)，\(F=u^\theta/r\)，\(\Omega_b=\omega_b^\theta/r\)，物理测度和三维内积用 \(d\bar x=dx/(2\pi)=r\,dr\,dz\)。设
\[
 G_0=\partial_zF^2,\qquad L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz},\qquad
 (\partial_v+b\cdot\nabla-L_5)\Omega_b=G_0.
\tag{C.1}
\]
原峰值始终是 \(m(t)=\max\{a^{-1/2},\sup_{0\le s\le t}\|u(s)\|_\infty\}\)。保留原固定 \(J\ge1\)、阈值 \(\ell\ge k>0\)、原长滞后、耗散龄及滚动峰值时间条件。对固定接收时刻 \(t\)，原出生门为 \(\chi_t(s)=\mathbf1_{S(t)}(s)\)；每个原源档内仍是一个区间或空集。不引入出生位置掩码或路径事件。终端保持 \(\phi_t=wH_k\)、\(H_k=(F^2-k^2)_+\)，\(0\le w\le1\)，包括原全空间 \(w=1\)。本稿预算用完整原 \(P_c\)：
\[
 D_c(t)=\int_{r>0}\bigl(r^2|\nabla F|^2+F^2/2\bigr)\,dr\,dz,
 \quad P_c(a,T)=\int_a^TD_c(t)\,dt,\quad
 N_\phi(t)=\int r\phi_t\,d\bar x.
\tag{C.2}
\]
固定早期截点 \(a<\sigma<T_*\)，取 \(\lambda_t(s)=\chi_t(s)\mathbf1_{s>\sigma}\)。也可先对完整 \(\chi_t\) 使用以下恒等式。由此前一次低源修正与固定早期源支付，
\[
 W_{\rm long}^{\ell,w}(a,T)=\mathcal H[\lambda](a,T)+\mathcal R[\lambda](a,T)+O_{\sigma}(1).
\tag{C.3}
\]
常数可依赖父历史的既定数据、阈值及固定原参数，对 \(T\uparrow T_*\) 一致。\(O_\sigma(1)\) 已包含整份低源修正一次，不能再按源档或接收时刻重复计费。\(\mathcal H\) 与 \(\mathcal R\) 是 v0.54 的共同零轴向参考，
\[
 \begin{split}
 V_t^0(v)&=-e^{(t-v)\Delta_3}\mathbb P(\phi_te_r),\\
 \Omega_{\lambda,t}(v)&=\int_a^vS_b(v,s)\lambda_t(s)G_0(s)\,ds,\\
 Y_t(v)&=r\bigl(\Omega_{\lambda,t}(v)-\lambda_t(v)\Omega_b(v)\bigr)e_\theta,\\
 \mathcal R[\lambda]&=\int_a^T\int_a^t\langle b(v)\times Y_t(v),V_t^0(v)\rangle_3\,dv\,dt .
 \end{split}
\tag{C.4}
\]
尤其保留一次当前涡量扣除和全段实际父漂移。

## 2. 同一父历史上的生成速度标签

固定 \(t\)，在 \([a,t]\) 解线性方程
\[
 \begin{split}
 (\partial_v-\Delta_3)B_{\lambda,t}
 &=\mathbb P\bigl[b(v)\times\operatorname{curl}B_{\lambda,t}\bigr]
       +\lambda_t(v)\mathbb P(rF(v)^2e_r),\\
 B_{\lambda,t}(a)&=0,\qquad \operatorname{div}B_{\lambda,t}=0.
 \end{split}
\tag{C.5}
\]
在每个固定正规前缀，系数及其所需空间导数有界。力 \(rF^2e_r=(x_1,x_2,0)F^2\) 在轴上光滑；其有限能量由 \(rF^2=u^\theta F\) 及正规前缀的 \(F\) 有界性给出。线性抛物能量、Galerkin 或 mild 迭代给唯一 \(C_vL^2_3\cap L^2_vH^1_3\) 解；用力的空间正则性可得此处所需的 \(H^1_3\) 时间迹。这些只是各正规前缀上的存在界，未声明终端一致的物理预算。

轴对称与子午对称性保持。由
\[
 (b\cdot\nabla)B+(\nabla b)^{\mathsf T}B
 =\nabla(b\cdot B)-b\times\operatorname{curl}B,\qquad
 \operatorname{curl}(rF^2e_r)=rG_0e_\theta,
\tag{C.6}
\]
取旋度再除以 \(r\)，得到与 (C.1) 同一个实际传播。因此
\[
 \operatorname{curl}B_{\lambda,t}=r\Omega_{\lambda,t}e_\theta .
\tag{C.7}
\]
轴正则性给旋向涡量为 \(O(r)\)。三维全空间有限能量 Hodge 唯一性排除额外调和速度。这里没有把父 NS 解重置，也没有将真实输运替换为自由热流。

以 [v0.49](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md) 的真实终端伴随与 (C.5) 配对，或逐出生区间 Duhamel，可得全源查询的精确恒等式
\[
 \mathcal H[\lambda]+\mathcal R[\lambda]
 =-\int_a^T\langle B_{\lambda,t}(t),\phi_te_r\rangle_3\,dt.
\tag{C.8}
\]
负号来自原读数 \(-B^r\phi\)，并未改变原有符号功。\(B_{\lambda,t}\) 随终端 \(t\) 改变；它不是所有接收时刻共用的一条固定标签历史。

## 3. 原出生间隙内截断：热端点与此前输运精确合并

沿用终点层稿的固定 \(0<\varepsilon\le\min(1,c_0)\)、固定 \(\rho>0\)，设 \(E_0=\|u_0\|_2^2/2\)，
\[
 \begin{split}
 \mathfrak r(t)&=m(t)^2N_\phi(t)/D_c(t),\\
 \mathcal L(t)&=1+\log(e+2E_0m(t))+\log(1+\mathfrak r(t)),\\
 \delta(t)&=\frac{\varepsilon4^J}{m(t)^2(1+\mathfrak r(t))\mathcal L(t)},\qquad
 \bar\delta(t)=\min\{\rho,\delta(t)\},\qquad
 \tau(t)=\max\{a,t-\bar\delta(t)\} .
 \end{split}
\tag{C.9}
\]
在 \(D_c=0\) 处按旧约定取 \(\mathfrak r=0\)；这时 \(\phi=0\)，读数为零。原幅值档差的出生间隙满足 \(t-s\ge g_J(t)=c_04^J/m(t)^2\)，且 \(\delta(t)\le g_J(t)/2\)。因此若出生集合非空，其全部出生都严格早于 \(\tau(t)\)，\(\lambda_t(v)=0\) 于 \([\tau(t),t]\) 几乎处处。在该末段 (C.5) 无源，且 \(Y_t=\operatorname{curl}B_{\lambda,t}\)。若出生门为空，标签及读数均零。

对每个固定 \(t\) 在此末段作 Duhamel，与同一个实际终端配对。定义
\[
 \mathcal C_\tau[\lambda](a,T)
 =-\int_a^T\left\langle e^{(t-\tau(t))\Delta_3}
           B_{\lambda,t}(\tau(t)),\phi_te_r\right\rangle_3\,dt .
\tag{C.10}
\]
由 (C.8)，
\[
 \boxed{\mathcal H[\lambda]+\mathcal R_{\{a\le v<\tau(t)\}}[\lambda]
       =\mathcal C_\tau[\lambda].}
\tag{C.11}
\]
证明仅在固定终端上取线性方程的两个时间迹，再按 \(t\) 积分。没有对 \(\tau(t)\) 微分，故不产生 \(\tau'\)；不要求截点随 \(t\) 单调。可测性由原可测门、线性传播及时间迹保证。每个正规前缀内先有有限能量配对，故此操作不以所求终端一致估计为前提。

记 \(\mathcal R_{\rm end}\) 为 \(\tau(t)<v<t\)，\(\mathcal R_{\rm far}\) 为 \(t-v\ge\rho\)，\(\mathcal R_{\rm mid}\) 为 \(\bar\delta(t)\le t-v<\rho\)，都保留 \(a\le v<t\) 的原限制。端点集合零测。因此
\[
 \mathcal H+\mathcal R_{\rm mid}=\mathcal C_\tau-\mathcal R_{\rm far},
 \qquad
 W_{\rm long}^{\ell,w}=\mathcal C_\tau+\mathcal R_{\rm end}+O_\sigma(1).
\tag{C.12}
\]
第二个等号不需要再加入一个远距费用。第一个等号结合已证 \(|\mathcal R_{\rm far}|\le C_\rho\)，说明此前选定的未付验收式 \(\mathcal H+\mathcal R_{\rm mid}\le P_c/96+C\)，与
\[
 \boxed{\mathcal C_\tau[\lambda](a,T)\le P_c(a,T)/96+C_{\sigma,\rho,J,\varepsilon}}
\tag{C.13}
\]
在允许相应加性常数后等价，量词仍是所有原正规前缀。它不是声称 (C.13) 为原总目标的必要条件。终点层已有
\[
 |\mathcal R_{\rm end}|\le C2^{-J}\varepsilon(1+\log(1/\varepsilon))P_c .
\tag{C.14}
\]
先固定 \(\varepsilon\) 使其不超过 \(P_c/96\)，若再证明 (C.13)，则得到原长滞后 \(P_c/48+C\)，加此前原短出生滞后的 \(P_c/48\) 才回到 \(P_c/24+C\)。已有终点层份额保持；(C.13) 的另一份 \(P_c/96\) 尚未支付。

## 4. 为什么不能自动用标签速度能量支付该读数

对 (C.5) 在源停止后的齐次段，与 \(B=B_{\lambda,t}\) 自配对，三维全空间分部积分给
\[
 \frac12\frac d{dv}\|B(v)\|_2^2+\|\nabla B(v)\|_2^2
 =-\int B_iB_j\,\partial_jb_i\,d\bar x.
\tag{C.15}
\]
压力投影不改配对，\(b\cdot\nabla\) 的能量积分为零；转置梯度留下有符号应变。它不受同一标量 \(\Omega_B=\operatorname{curl}B/r\) 的 \(L^\infty\) 收缩直接控制。下一节证明，(C.15) 的正增长可由真实平方源生成，不能仅以“齐次段已开始”去掉它。已有 v0.49 §5 是实际阈值终端的反向伴随增长；此处检查正向且零初始、由实际平方源生成的标签。

## 5. 真实 NS 平方源生成、关源后能量增长的有限见证

**命题。** 存在光滑紧支撑、无散、有限能量、环量有界的轴对称初值，其真实无外力局部强解含一个正规 \(a>0\)。对所有足够小 \(h>0\)，在同一实际 \(b\) 下从 \(a\) 零初始、仅在 \([a,a+h]\) 使用实际力 \(\mathbb P(rF^2e_r)\) 生成的速度标签 \(B_h\)，满足
\[
 \left.\frac d{dv}\|B_h(v)\|_2^2\right|_{v=a+h+}>0.
\tag{C.16}
\]
命题不附加原固定 \(J\) 幅值选择器、余终首次奇异或同族条件。因此它只排除通用标签能量单调性，未否定 (C.13)。

**证明，第一步：可由平方源产生的水平主导 Leray 场。** 取非零实函数 \(g\in C_c^\infty((r_0,r_1))\)、\(h_0\in C_c^\infty(\mathbb R)\)，其中 \(r_0>0\)。记 \(H=h_0^2\)，取压缩参数 \(L\)，令
\[
 \psi_L(r,z)=g(r)^2H(Lz),\quad Q_L=\mathbb P(\psi_Le_r),\quad
 F_0(r,z)=g(r)h_0(Lz)/\sqrt r .
\tag{C.17}
\]
于是 \(rF_0^2=\psi_L\) 精确成立。\(F_0\) 支撑离轴，延零后光滑；\(rF_0e_\theta\) 是真实光滑紧支撑旋流场。

设 \(A(x_\perp)=g(r)^2e_r\)。这是二维无旋径向场，其傅里叶向量平行于 \(\xi_\perp\)。写 \(\kappa=|\xi_\perp|\)、\(q=\xi_z\)，投影后的水平、竖直平方乘子分别为
\[
 \frac{q^4}{(\kappa^2+q^2)^2},\qquad
 \frac{\kappa^2q^2}{(\kappa^2+q^2)^2}.
\tag{C.18}
\]
其差 \(\|Q_\perp\|^2-2\|Q_z\|^2\) 的乘子
\(q^2(q^2-2\kappa^2)/(\kappa^2+q^2)^2\) 有界于 \([-1/3,1]\)。以酉傅里叶归一化，将 \(q=L\zeta\)，支配收敛给
\[
 \begin{split}
 L\|Q_L\|_2^2&\longrightarrow c_A>0,\qquad
 L\|(Q_L)_z\|_2^2\longrightarrow0,\\
 L\bigl(\|(Q_L)_\perp\|_2^2-2\|(Q_L)_z\|_2^2\bigr)&\longrightarrow c_A,
 \qquad c_A=\|A\|_{L^2(\mathbb R^2)}^2\|H\|_{L^2(\mathbb R)}^2/(2\pi).
 \end{split}
\tag{C.19}
\]
这里 \(1/(2\pi)\) 来自本稿 \(d\bar x\)，而输入傅里叶 Plancherel 使用通常 Lebesgue 范数。\(\zeta=0\) 为零测集，所有乘子由常数支配。不需要振荡取负的力。选一个有限 \(L\) 使
\(\kappa_Q=\|Q_\perp\|_2^2-2\|Q_z\|_2^2>0\)，以下 \(Q=Q_L\)、\(F_0\) 均固定，且 \(Q\in H^1_3\)。

**第二步：把有利应变实现为真实有限能量父初值。** 取光滑 \(\eta\) 在 \([0,1]\) 为一、支撑于 \([0,4)\)，置
\[
 y_0=\Lambda z\eta((r^2+z^2)/R^2),\qquad
 b_0^r=-r\partial_zy_0,\quad b_0^z=2y_0+r\partial_ry_0.
\tag{C.20}
\]
该场无散、轴正则且紧支撑；在 \(B_R\) 上为 \(\Lambda(-x_1,-x_2,2z)\)，全空间 \(\|\nabla b_0\|_\infty\le C_\eta\Lambda\)，常数不依赖 \(R\)。先选有限 \(R\) 使 \(Q\) 的外部平方尾小于 \(\kappa_Q/[2(C_\eta+2)]\)，得到
\[
 -\int Q_iQ_j\partial_j(b_0)_i\,d\bar x\ge\Lambda\kappa_Q/2.
\tag{C.21}
\]
再选有限 \(\Lambda>2\|\nabla Q\|_2^2/\kappa_Q\)，即有
\[
 \mathcal G(Q,b_0):=-\|\nabla Q\|_2^2
             -\int Q_iQ_j\partial_j(b_0)_i\,d\bar x>0.
\tag{C.22}
\]
真实初值 \(u_0=b_0+rF_0e_\theta\) 光滑紧支撑、无散、轴对称且 \(ru_0^\theta\) 有界。由局部强解存在唯一性得实际无外力 NS 历史；对称性由唯一性保持。这里仿射应变只在初值的大球中使用，不在一段有限时间上把它冻结为假父解。

**第三步：确实由该历史的平方源生成。** 光滑解在初时的强 Sobolev 连续性，以及轴对称 Hardy 控制，给 \(Q_a:=\mathbb P(rF(a)^2e_r)\to Q\) 于 \(H^1_3\)，且 \(\nabla b(a)\to\nabla b_0\) 于 \(L^\infty\)。例如 \(rF^2=u^\theta F\)，光滑轴对称场的 \(F=u^\theta/r\) 由横向一阶导数的径向平均控制；其一阶导数由二阶导数控制。足够高的 Sobolev 连续性同时给这些一致界和 \(u^\theta\) 的 \(H^1\) 收敛，故乘积在 \(H^1\) 收敛。于是可选固定正规 \(a>0\)，保持 \(\mathcal G(Q_a,b(a))>0\)。

令 \(B_h\) 解 (C.5)，门恰为 \(\mathbf1_{[a,a+h]}\)。固定这条实际历史，再取 \(h\downarrow0\)，抛物时间迹与真实力的连续性给
\[
 B_h(a+h)=hQ_a+o_{H^1_3}(h).
\tag{C.23}
\]
这是从零开始的源积分，不是任意指定标签初值。关源后用 (C.15) 的右导数及 \(\nabla b(a+h)\to\nabla b(a)\)，得
\[
 \left.\frac12\frac d{dv}\|B_h(v)\|_2^2\right|_{a+h+}
 =h^2\mathcal G(Q_a,b(a))+o(h^2)>0.
\tag{C.24}
\]
各参数 \(L,R,\Lambda,a\) 先固定，再取 \(h\) 小，局部存在时间可以依赖它们。此构造不声称不同见证的能量一致。\(\Omega_{B_h}\) 在关源后仍由真实齐次标量传播，满足此前 \(L^\infty\) 收缩；与 (C.24) 无矛盾。证毕。

## 6. 自审、文献关系与证据范围

本轮按以下具体风险复核。

1. **符号与标签身份。** (C.6) 用 \(\nabla(b\cdot B)\) 后才消去投影梯度，能量右侧是负应变。内区 \(\nabla b_0=\Lambda\operatorname{diag}(-1,-1,2)\)，所以水平主导场的能量可增。不能令标签等于父场 \(b\) 后沿用此结论；见证使用零初始的实际源生成。
2. **轴和远场。** 初值力离轴，真正演化的力在轴上为 \((x_1,x_2,0)F^2\)，无额外轴边界；\(Q\) 非紧支撑，其外部平方尾在选 \(R\) 时明确支付。Hodge 恢复限定全空间有限能量类。
3. **尺度。** 在原 NS 缩放下，\(B\) 有速度尺度、\(rF^2\) 有速度/时间尺度、\(\tau,\delta\) 有时间尺度，\(\mathcal C_\tau\) 与 \(P_c\) 同为缩放不变量；(C.15) 两侧按同一一次幂缩放。原阈值随缩放按 \(F\) 的平方速度尺度运输，未固定错误的物理单位。
4. **截点与重复读取。** (C.11) 不含移动截点导数；同时它不删除不同 \(t\) 对相同过去标签的重复读取。单一生成标签的有限能量，尚不能支付整族 \(\mathcal C_\tau\)。自由热半群对已经生成的 \(B(\tau)\) 的收缩依然成立，但此前真实生成传播的速度能量单调性一般失败。
5. **反例作用域。** (C.24) 是真实有限 NS 生成机制，强于仅任意外加漂移的例子；它未核对原远幅值选择器。因此不排除原选择器提供额外可用结构，也不反驳任何已证终点层、标量收缩或普遍的其他标签估计。
6. **并发方法边界。** [Ξ v0.59](xi-v059-ultralong-radial-strain-and-axial-tail-20261202.md)处理真实伴随的低时钟与大轴向位移路径；整合前已回读新增 [v0.60 的双端同壳旋流耗散](xi-v060-ultralong-two-endpoint-shell-dissipation-20261202.md)，其剩余范围要求两端归一化物理费用同时较大，轴向共载和净功仍开放。本稿仅对原时间门取恒等式；路径事件或出生空间权不能直接代入 (C.5)，须先建立其自己的有符号组合及界面项。没有把两条路线的已付份额重复相加。

文献对照只使用以下原始材料。

- [Constantin，An Eulerian–Lagrangian approach to the Navier–Stokes equations，命题 3、式 (29)](https://web.math.princeton.edu/~const/xlnsF.pdf)：余切方程的经典背景。其命题采用周期设置，本稿全空间投影恒等式与标签构造由 (C.5)–(C.7) 直接推导，不以该命题替代范围迁移。
- [Koch–Nadirashvili–Seregin–Šverák，Liouville theorems for the Navier–Stokes equations and applications，§4、命题 4.1](https://arxiv.org/html/0709.3599v1)：有界初值的局部 mild 唯一性与平滑背景。这里为光滑紧支撑有限能量初值，只在实际局部解中用初始强连续性；没有引用其中的 Liouville 结论证明本稿目标。
- 仓库 v0.49 §5 已有反向实际终端伴随能量增长。本稿正向平方源生成版本复用水平主导投影与截断仿射应变机制，新增范围是 (C.23)–(C.24) 的实际生成约束及其对联合读数的限制。Duhamel 重组、投影代数及局部强解机制均不作为已确认原创性主张。

证据为内部解析与[精确代数及有限线性诊断](cut-reader-label-energy-20261202/exact-cut-reader-label-checks.json)，方法见[诊断程序](cut-reader-label-energy-20261202/exact-cut-reader-label-checks.py)。有限模型只检验端点合并、截断符号及求和，未数值模拟真实 NS；分析极限、局部解和连续性由正文论证，不由这些算例认证。来源与哈希见[证据绑定](cut-reader-label-energy-20261202/evidence-binding.json)，逐项风险见[复核说明](cut-reader-label-energy-20261202/review-verification.json)。未运行新 Lean，无独立同行评审或完整形式认证。

## 7. 本轮结束后的精确下一项

唯一尚需支付的本支验收式是 (C.13)：在原固定 \(J\)、原终端与全部原正规前缀上，控制实际生成标签的截点有符号热读数至 \(P_c/96+C\)。下一步直接将 \(B_{\lambda,t}(\tau(t))\) 的同父源分解代入 (C.10)，保留生成传播与终端的联合符号，检查实际应变贡献和同一耗散元的读取总权。不得仅以标签关源、标量收缩或热传播收缩宣布物理支付；若采用原选择器才能成立的能量界，必须在同一实际标签族上证明它。

并发 Ξ v0.60 主轨、BL-01 与 BRK 节点恢复及交接结果保持。本稿不改动三类静态 minimax、原量词、非统一能量范围、NS-127 旧形式证书及 Gaussian 失败与后续接受历史。在线 NS_INTERACTION_DEV_V01 的 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9、契约 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5 仍限规范化周期光滑瞬时场，没有导入本稿全空间历史；五根义务、首次奇异共同载体及生产消费者绑定未结清。历史建议仅供核查消费者，没有替代本稿证明或产生验收。
