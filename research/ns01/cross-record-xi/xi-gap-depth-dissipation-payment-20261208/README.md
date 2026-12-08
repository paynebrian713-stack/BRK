# 原同层空隙的振幅深度与物理耗散支付

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 778ffacdbd79eaea667452b8f92f4689c2119729。承接 [#312 完整水平集与有序空隙](../xi-ordered-source-gaps-20261208/README.md)、[#310 原接收宽度](../xi-pair-width-receiver-gate-20261208/README.md) 和 [#308 同父超额窗](../xi-fresh-signed-work-windows-20261208/README.md)。

本步把一部分有序空隙的上界转成有限的实际轴向旋流耗散。在一个空隙内，相对水平的下降要求旋流穿过一段振幅带。同一梯度点随水平变动的重复计入受对数因子控制。对接收侧则先保留同一出生的总读取权，再将它在支付条件中抵消。

## 1. 原整层读数及一次接收权

沿用同一三维全空间、无外力、黏性一、有限能量、环量有界的严格轴对称强父解，正规时间 \(a\le s<t<T_*\)。令 \(f=u^\theta\)、\(F=f/r\)、\(d\mu=r\,dr\,dz\)。保留 #312 的 \(\mathcal R_0\)、原 \(B,\eta_t(s),H,E,h_\delta(t),\ell,k\)、原 #287 前缀档及整层分账。以下所删减的是 #312 (7) 的非负上界，原有符号四端功及实际漂移照同一父史积分。

固定 \(s,t,r,\rho,h,h',J\)，令 \(a_h=\sqrt{\ell^2+h}>0\)，\(c\) 为 \(J\) 中点。在两条从 \(c\) 向外的半线上，将 \(\Omega=\{z:|F(s,r,z)|>a_h\}\) 的分量按近到远排列。每条半线上，令 \(g\) 为相邻分量之间的空隙，另计 \(c\) 至首分量的空隙，省略零长度及末分量外的无限半线。用
\[
 b_g=\min(1,M_j|g|),\qquad
 \omega_g=1-\frac{\inf_{\bar g}|F(s,r,\cdot)|}{a_h},\qquad
 \chi_j(r)=\min(1,M_j^2r^2)
\]
记空隙的最大补充量、相对振幅深度和原轴存活权。每个正长度 \(g\) 至少有一端达水平 \(a_h\)，内部 \(|F|\le a_h\)，故 \(0\le\omega_g\le1\)。这些对象只在原实测水平和区间上定义。

用 [#310 (1)](../xi-pair-width-receiver-gate-20261208/README.md) 原 \(V(t,L)\) 定义同一出生的全接收读取权
\[
  \mathscr L(s)=\int_s^{T_*}
       \eta_t(s)\frac{V(t,\sqrt{t-s})}{2\sqrt{t-s}}\,dt .
 \tag{1}
\]
它沿用原径向接收内区、接收集 \(B\) 和完整父史的 \(\eta_t(s)\)。由原最短滞后 \(t-s\ge c_b M_j^{-2}\) 和 \(V\le A_B\le D_\theta\)，有
\(\mathscr L(s)\le C M_j\int_s^{T_*}\eta_t(s)A_B(t)\,dt<\infty\)。
\(\mathscr L(s)=0\) 时，这个出生的上界读数为零。工件内的窗口及额外限制均使用这个同一 \(\mathscr L\)。

#312 的正权
\(dm=\eta_t(s)H\beta_J\,d\nu_\ell^0d\nu_k\) 中，\(\beta_J=\min(1,|J|/\sqrt{t-s})\)。两端环量与测度直接约去，留下
\[
 dm=\frac{\eta_t(s)\beta_J}{4\sqrt{t-s}}\,
    \chi_j(r)\, r\,dr\,ds\,dh\,\rho^2\,d\rho\,dt\,dh' .
 \tag{2}
\]
其中还计原接收区间 \(J\) 并保留 \(\mathcal R_0\) 的完整筛选。仅在估计非负空隙上界时，才放宽到 (1) 对应的接收域。对任何出生时段 \(X\)，记实际物理轴向旋流耗散为
\[
 \mathscr D_z(X)=\int_X\|\partial_z f(s)\|_{2,\mu}^2\,ds .
\]
它是该父解三维能量平衡中实际耗散的一部分，在不交出生时段上可加，且 \(\mathscr D_z([a,T_*))<\infty\)。[#289 (5) 的物理旋流耗散](../xi-whole-gate-axial-sign-20261206/README.md)

## 2. 一个空隙的实际梯度下界和水平复用

固定 \(0<\vartheta<1\)。若 \(\omega_g\ge1-\vartheta\)，则从 \(g\) 中的低点到达到水平的端点，\(f/r\) 的绝对值至少跨越 \((\vartheta a_h,a_h)\)。在 \(z\) 上作振幅截断并用 Cauchy–Schwarz，得到
\[
 \int_{g\cap\{\vartheta a_h<|F|<a_h\}}|\partial_z f|^2\,dz
       \ge \frac{r^2(1-\vartheta)^2a_h^2}{|g|}.
 \tag{3}
\]
开头的空隙已有一个达到水平的端点，故同一论证也适用。中部空隙的另一个端点无需再计一次。

定义
\[
 \Pi_g=\mathscr L(s)\,\frac{\chi_j(r)}{r^2}|g|\,b_g .
 \tag{4}
\]
先取固定 \(\Lambda>0\)，在 \(\omega_g\ge1-\vartheta,\ \Pi_g\le\Lambda\) 上，由 (3) 得
\[
 \chi_j(r)b_g\le
   \frac{\Lambda}{\mathscr L(s)(1-\vartheta)^2a_h^2}
       \int_{g\cap\{\vartheta a_h<|F|<a_h\}}
                    |\partial_z f|^2\,dz .
 \tag{5}
\]
固定 \(h\) 时，各个 \(g\) 在轴线上互不重叠。随后对 \(h\) 积分，用 \(dh=2a_h\,da_h\)。每个 \(|F(s,r,z)|>0\) 对应的可能 \(a_h\) 位于 \((|F|,|F|/\vartheta)\)，故 \(dh/a_h^2\) 所见的总量至多 \(2\log(1/\vartheta)\)。零振幅没有贡献。于是
\[
 \int_0^\infty\chi_j(r)\sum_{\substack{\omega_g\ge1-\vartheta\\\Pi_g\le\Lambda}}b_g\,dh
 \le \frac{2\Lambda\log(1/\vartheta)}
         {\mathscr L(s)(1-\vartheta)^2}\int_{\mathbb R}|\partial_z f|^2\,dz .
 \tag{6}
\]
这个上界与接收中点 \(c\) 无关。将其用于 (2)，再对原接收侧求和，(1) 消去 \(\mathscr L(s)^{-1}\)。对任一额外时间域内的所有出生 \(s\in X\)，所得费用满足
\[
 \boxed{\quad
 \int_{\{s\in X\}}\sum_{\substack{\omega_g\ge1-\vartheta\\\Pi_g\le\Lambda}} b_g\,dm
 \le C\,\Lambda\frac{\log(1/\vartheta)}{(1-\vartheta)^2}\,\mathscr D_z(X).
 \quad}
 \tag{7}
\]
先用振幅带限制水平复用，再用全接收权控制不同 \(J\) 对同一出生梯度的复用，因而 (7) 可在不交出生窗上累加。

## 3. 深度随空隙变化时的支付

固定 \(\sigma>0,\Lambda>0\)。满足下列判据的空隙可由上述有限物理量支付。
\[
             \omega_g>0,\qquad
             \Pi_g\le\Lambda\,\omega_g^{1+\sigma}.
 \tag{8}
\]
分带 \(2^{-m-1}<\omega_g\le2^{-m}\)，\(m\ge0\)。在每带取
\(\vartheta_m=1-2^{-m-1}\)、\(\Lambda_m=\Lambda\,2^{-m(1+\sigma)}\)。
有 \(\log(1/\vartheta_m)/(1-\vartheta_m)^2\le C2^m\)。因此 (7) 可按 \(m\) 求和。
\[
     \int_{\{s\in X\}}\sum_{g\ \mathrm{满足}\ (8)} b_g\,dm
        \le \frac{C\Lambda}{1-2^{-\sigma}}\,\mathscr D_z(X).
 \tag{9}
\]
这允许深度趋零，同时要求几何读取费用相应变小。任意固定相对深度以及 \(\Pi_g\) 一致有界的整族，也可直接使用 (7)。

同一证明给出加权后的全量估计。在 (5) 左侧用 \(\chi_j b_g\omega_g^{1+\sigma}/\Pi_g\) 时，分带内 \(\Lambda_m\) 可换成 \(2^{-m(1+\sigma)}\)，因为 \(\omega_g\le2^{-m}\)。水平及接收侧积分如前，得到
\[
 \int_{\{s\in X\}}\sum_{\omega_g>0}
          \frac{\omega_g^{1+\sigma}}{\Pi_g}\,b_g\,dm
       \le \frac{C}{1-2^{-\sigma}}\,\mathscr D_z(X).
 \tag{9a}
\]
只在有读取权的正长度空隙使用该分式。上述不等式对每个出生时段 \(X\) 成立，故也可以在 (8) 中使用依赖出生时间的 \(\Lambda(s)\)，以 \(\int_X\Lambda(s)\|\partial_z f(s)\|_{2,\mu}^2ds\) 支配全部费用。由物理耗散有限，可在同一父史上取 \(\Lambda(s)\uparrow\infty\) 并使该积分仍有限。例如令 \(\Lambda(s)=\Lambda_0(1+\sum_m\mathbf1_{s\ge s_m})\)，选择 \(s_m\uparrow T_*\) 使相应的耗散尾至多 \(2^{-m}\mathscr D_z([a,T_*))\)。这种阈值取法与原接收读取权一样是事后估计。

## 4. 保留其余空隙的顺序并回到同父超额窗

在 #312 (4) 的两侧递推内，仅将满足 (8) 的空隙增量置零，保留其余增量、所有占据区间及原顺序。记新读数为 \(G^{\rm rem}\)。以 \(p,Q\) 记递推在某位置的可用状态和累积消耗。完整递推的 \(p,Q\) 均不小于删减版。在仍保留的空隙，\(p\mapsto\min(1,p+M_j|g|)\) 为单调的 \(1\)-Lipschitz 映射，故两者 \(Q+p\) 的差不增加。在置零的空隙，该差至多增加 \(b_g\)。在占据区间，\(Q+p\) 保持。因此
\[
     0\le G_{M_j}-G^{\rm rem}\le\sum_{g\ \mathrm{满足}\ (8)}b_g .
 \tag{10}
\]
这条不等式只用于改进上界。原项的负贡献保留。

记 \(A_0^{\rm rem}(W)=\int\min(S,G^{\rm rem}+E_0)\,dm\)，仍按 #312 在窗 \(W\) 和时差 \(d<\tau_0\) 上，\(S,E_0,\mathcal M_0,D_0\) 沿用原定义。由 #312 (8)、(9) 和 (10)，
\[
 \mathcal R_0(W;d<\tau_0)\le
 C\left(A_0^{\rm rem}(W)+\mathcal M_0(W)^{5/6}D_0(W)^{1/6}\right)
 + \frac{C\Lambda}{1-2^{-\sigma}}\mathscr D_z(W).
 \tag{11}
\]
这里最后一项在不交的实际出生窗上总额有限。也可使用上面的递增阈值及其可积的加权耗散。若原 #204 预算失败，则从 #312 的同一父史重新取足够晚的 #308 超额窗。固定 \(0<\epsilon<1/256\)，用 #310 的 \(\tau_0\) 支付长滞后。由于最后一项的尾趋零，(11) 在这些窗上强迫
\[
 C\left(A_0^{\rm rem}(W)+\mathcal M_0(W)^{5/6}D_0(W)^{1/6}\right)
 \ge (1/256-\epsilon)P_c(W)+\tfrac12 .
 \tag{12}
\]
即使在同一源时间读到许多接收中点，(9) 仍只使用一次原物理时空耗散的上界。(12) 的反射与提前触达量仍是原条件上界，此处的物理支付只对应 (7) 或 (8) 的空隙增量。

## 5. 未付范围与实质推进

当 \(r\asymp M_j^{-1}\)、\(|g|\asymp M_j^{-1}\)、\(\mathscr L(s)\asymp1\) 时，\(\Pi_g\asymp M_j\)。即使相对深度维持常数，此尺度也会越过任何固定 \(\Lambda\)。在 [#310 §4](../xi-pair-width-receiver-gate-20261208/README.md#4-严格收益和边界) 的标量档位模型，固定档差 \(n-j\) 并选 \(d\asymp M_j^{-2}\)，可同时保持接收读取权为常数量级及晚段物理耗散可和。给出生侧安排径向尺度 \(M_j^{-1}\)、振幅 \(|F|\asymp M_j^2\) 的有界环量光滑剖面时，轴向梯度在物理体积 \(M_j^{-3}\) 上有 \(|\partial_z f|\asymp M_j^2\)，每个 \(M_j^{-2}\) 量级时窗的轴向耗散为 \(O(M_j^{-1})\)。这是标量时序与缩放切片的边界检验，尚无这些切片属于同一个满足原门的父解的结论。

实质推进是证明了 (9) 这种可加总的物理支付，并从原超额检验中去掉对应的有序增量。使用递增阈值时，任何深度有固定正下界的晚期残留空隙都要求 \(\Pi_g\) 增大。原全 \(P_c/256+C\) 与首次奇异同族 Hall 仍待证。接下来在 (12) 的真实超额窗中检验未付空隙能否实际产生足够同侧正功，优先核对出生尺度空隙与未触达终端之间的符号。

证据为内部解析与 [34034 组有理复算](check.py)，另核对原预算分数。连续证明待独立复核。BRK 服务端未公开此解析前沿，尚无形式证书。
