# Ξ v0.27：Hill 涡尾压缩与固定阈值比双初空分离

2026-11-29（Asia/Shanghai）。NS-01 / XI-UNIFORM-RATIO-DOUBLE-EMPTY-COMPETITION-01 的单条有限正规历史版本。

根据 v0.26 的交接，从旋流方程回查真正需要的有限时段输入。本文采用沿物质轨道的累计压缩和越阈时的局部压缩率。v0.26 补偿根集上的 \(D_*\) 比较是一个独立问题。本文给出手工解析证明，待独立复核和形式核验。

直接依据为 main d55d95c6ee5699fd5051691713cb425236ae25c1 中的 [v0.15 实际源／接收分区](radial-local-matched-balance-offdiagonal-separator-20261129.md)、[v0.20 三区 Hodge 裕量](separated-threshold-frozen-far-column-separator-20261129.md)、[v0.21 双初空弱间隙构造](double-initial-empty-weak-gap-crossing-separator-20261129.md)、[v0.26 大核转移](large-core-origin-trajectory-transfer-20261129.md) 和 [NS-154 §6–7](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)。外部公式核对见 [Hill 原文](https://doi.org/10.1098/rsta.1894.0006)、[Choi–Jeong 的 Hill 速度式 (2.5) 与轴线轨道 (4.1)](https://arxiv.org/pdf/2107.06035) 及 [Choi–Jeong §2.3 的光滑轴对称无旋流 Euler 理论](https://arxiv.org/pdf/2110.09079)。本文在固定有限时段内直接证明所需的外侧梯度收敛，相近文献的全面比较留待复核。

## 1. 命题

固定 \(\nu>0\)、\(0<k<\ell\) 和任意有限 \(L>0\)。存在一条 \([0,T]\) 上光滑、有限能量、轴对称的三维全空间无外力 NS 解，初速度可取 \(C_c^\infty\)。记实际旋流比为 \(F=u^\theta/r\)，子午速度为 \(b=(u^r,u^z)\)，\(H_j(F)=(F^2-j^2)_+\)。有固定离轴区域 \(A,B\) 和实际源标签 \(p\)，满足：

- \(\|F(0)\|_\infty<k\)，故两阈值在起点同时为空。观察窗内 \(B\) 有低阈值接收，其高阈值保持为空。
- 令 \(0\le p\le1\) 光滑紧支撑于 \(A\)。以真实 \(b\) 求解零初值的标签方程
  \[
  (\partial_t+b\cdot\nabla-\nu\mathcal L_5)\Omega_p
       =\partial_z(pH_\ell(F)).
  \]
  其终端到达满足 \(\int_A|\Omega_p(T)|\,dr\,dz>0\)。
- 令 \(q_A,q_B\) 为支撑分别落在 \(A,B\) 的接收截断，\(q_R=1-q_A-q_B\ge0\)。记 \(\langle\cdot,\cdot\rangle_2\) 为 \(r^2dr\,dz\) 配对，\(U_p=-\partial_z A_5^{-1}\Omega_p\)，\(A_5=-\mathcal L_5\)。若
  \[
  W_i=-\int_0^T\langle U_p,q_iH_k(F)\rangle_2\,dt,\qquad
  E_R=\int_0^T\langle |U_p|,q_R H_k(F)\rangle_2\,dt,
  \]
  则 \(W_A<0\) 且 \(W_B>|W_A|+E_R\)。特别地，同一行总功 \(W_p=W_A+W_B+W_R>0\)。
- \(\operatorname{dist}(A,B)>4L\sqrt{\nu T}\)。

这里 \(pH_\ell\) 和 \((1-p)H_\ell\) 是同一父解内的源密度分区。方程保留完整的 \(\partial_z(pH_\ell)\)，包括截断导数。结论覆盖任意预先指定的有限比值 \(\ell/k>1\)，包括精确的 \(\ell=2k\)。

## 2. 三区配对的显式容差

沿用 v0.20 的光滑离轴数据 \(p,a_A,\beta,\theta\)，其中 \(\beta\) 对应原文的远区截断 \(b\)，\(0<\theta<1\)，\(a_A=1\) 于 \(\operatorname{supp}p\) 的邻域，且 \(a_A,\beta\) 支撑分离。记 \(a=a_A+\theta\beta\)，\(K=-\partial_{zz}A_5^{-1}\)。固定

\[
S_A=\langle Kp,a_A\rangle_2>0,\qquad
B_0=-\langle Kp,\theta\beta\rangle_2>0,\qquad
\Delta=B_0-S_A>0 .
\]

对光滑紧支撑离轴的 \(g\) 写 \(v=A_5^{-1}g\)。按 \(z\) 积分分部并使用 v0.20 的加权形式，得到

\[
\begin{aligned}
\langle g,Kg\rangle_2
 &= \langle A_5v_z,v_z\rangle_2\\
 &=\int_{\mathbb H}\bigl(r^2|\nabla v_z|^2+\tfrac12|v_z|^2\bigr)\,dr\,dz
 \ \ge\ \|Kg\|_{L^2_2}^2 .
\end{aligned}
\]

边界项由轴正则和五维 Newton 尾消失。Cauchy–Schwarz 给 \(\|Kg\|_{L^2_2}\le\|g\|_{L^2_2}\)。于是对任意光滑因子 \(\gamma\)，用 \(p\gamma\) 代替 \(p\) 所产生的两个配对的误差绝对值之和至多为

\[
C_{\rm H}\|\gamma-1\|_{L^\infty(\operatorname{supp}p)},\qquad
C_{\rm H}=\|p\|_{L^2_2}\bigl(\|a_A\|_{L^2_2}+\theta\|\beta\|_{L^2_2}\bigr).
\]

因此可以固定

\[
m_{\rm H}=\min\{S_A,B_0,\Delta\},\qquad
\eta_{\rm birth}=\min\{1/4,\ m_{\rm H}/(4C_{\rm H})\}.
\tag{2.1}
\]

只要误差因子在此容差内，近区负功、远区正功、远区严格占优对应的三个正系数均至少为 \(3m_{\rm H}/4\)。这个容差控制源区的出生斜率形状。下文对完整历史中的阈值邻域和其余接收功另作直接估计。

## 3. 光滑 Euler 背景给出任意预设累计压缩

取半径 \(1\)、行进速度 \(c>0\) 的 Hill 涡。在实验室坐标记 \(\zeta=z-cs\)、\(\rho=(r^2+\zeta^2)^{1/2}\)，其五维流函数势为

\[
\phi_H(s,r,z)=
\begin{cases}
c(5-3\rho^2)/4,&\rho\le1,\\
c/(2\rho^3),&\rho\ge1 .
\end{cases}
\qquad
u_H^r=-r\partial_z\phi_H,\quad
u_H^z=2\phi_H+r\partial_r\phi_H .
\]

势及其一阶导在球面匹配，故速度全局 Lipschitz，且在无穷远为 \(O(\rho^{-3})\)。相对涡量 \(\Omega_H=-\mathcal L_5\phi_H=(15c/2)\mathbf1_{\{\rho<1\}}\)。球面上 \(\phi_H=c/2\)，\(u_H-ce_z\) 的法向分量为零。相对涡量由这条物质界面输运，故该场在分布意义下满足无外力 Euler。亦可在界面两侧使用普通涡量方程，再用连续速度和物质界面抵消界面项。

取位于球后方的轴上粒子，初始 \(\zeta=-1-d_0\)，\(d_0>0\)。令 \(d(s)=-1-\zeta(s)\)。直接代入外侧公式，

\[
d'=c\bigl[1-(1+d)^{-3}\bigr],\qquad
d_0\le d(s)\le d_0 e^{3cs},\qquad
\partial_z u_H^z(s,X_H(s))=\frac{3c}{(1+d(s))^4}.
\tag{3.1}
\]

对于固定 \(S\)，让 \(d_0\downarrow0\) 时，轴向导数在 \([0,S]\) 上一致趋于 \(3c\)。取 \(3cS=\log(\ell/k)+2\)，然后固定足够小的 \(d_0>0\)，使轴向导数的时间积分大于 \(\log(\ell/k)+1\)。整段轨道离涡量支撑至少 \(d_0\)。

下面把涡片替换成一个光滑 Euler 初值。取支撑在闭单位球内、在球内趋于 \(\Omega_H(0)\) 的径向光滑非负相对涡量，保持一致 \(L^1\cap L^\infty\) 界。初速度由 Biot–Savart 恢复。实际三维涡量的 \(L^{6/5}\) 收敛给初速度的 \(L^2\) 收敛。记对应的全局光滑无旋流解为 \(v_\varepsilon\)。对 \(w=v_\varepsilon-u_H\) 用 Euler 差方程与 \(\nabla u_H\in L^\infty\) 得

\[
\sup_{0\le s\le S}\|w(s)\|_2
 \le e^{S\|\nabla u_H\|_\infty}\|w(0)\|_2 .
\tag{3.2}
\]

差速度属于 \(H^1\)，可以直接作 \(L^2\) 能量估计，压力在散度自由配对中消去。相对涡量的 \(L^1,L^\infty\) 由输运守恒。若 \(R_\varepsilon(s)\) 为涡量支撑外半径与 \(1\) 的最大值，实际涡量的 \(L^1+L^\infty\) 至多 \(C R_\varepsilon(s)\)。Biot–Savart 的近远分解给 \(\|v_\varepsilon\|_\infty\le C R_\varepsilon(s)\)，随轨道积分即得有限时段一致支撑界。于是三维涡量也有一致 \(L^1\cap L^\infty\) 界，Biot–Savart 给一致的空间连续模量。对球平均应用 (3.2) 再缩小球半径，得到速度在整个有限时段上一致收敛。

用 Hill 速度的 Lipschitz 常数比较流映射，得到 \(\Phi_\varepsilon\to\Phi_H\) 一致。其初始涡量支撑在闭单位球，故光滑解涡量保持在 \(\Phi_H(s,\overline B_1)\) 的小邻域。轴线粒子 \(X_\varepsilon(s)\) 附近遂有一致半径的无涡量球，其中差速度各分量调和。内部梯度估计用 (3.2) 控制 \(\nabla(v_\varepsilon-u_H)\)，加上外侧 Hill 速度的光滑性，给出

\[
\partial_z v_\varepsilon^z(s,X_\varepsilon(s))
 \ \longrightarrow\ \partial_z u_H^z(s,X_H(s))
\quad\text{于 }[0,S]\text{ 一致}.
\]

因此可固定一个光滑背景 \(v\) 和它的轴线轨道 \(X(s)\)，使

\[
\lambda(s)=\tfrac12\partial_z v^z(s,X(s))
          =-\bigl(v^r/r\bigr)(s,X(s))>0,\qquad
2\int_0^S \lambda(s)\,ds>\log(\ell/k)+\tfrac12 .
\tag{3.3}
\]

等式来自轴端散度条件。还可以使该 Euler 初速度紧支撑。光滑紧支撑相对涡量产生的势在第 \(j\) 阶为 \(O(|x|^{-3-j})\)。在半径 \(D\) 截断势再重建散度自由速度，所得初值在任意固定高阶 \(H^q\) 收敛。Euler 的有限时段连续依赖及轴线流映射连续性保持 (3.3) 的严格余量。此后把该紧支撑初值对应的光滑解记作 \(v\)，并固定它到 \(S+1\)。

## 4. 反向准备终端旋流比

令 \(R>0\) 大，定义同一个光滑 Euler 背景的空间放大

\[
b_E(s,x)=R\,v(s,x/R+X(S)),\qquad
X_R(s)=R(X(s)-X(S)),\qquad
\lambda_R(s,x)=-b_E^r(s,x)/r .
\]

这里 \(X(S)\) 是固定轴向平移，\(X_R\) 是 \(b_E\) 的轴线轨道，且 \(X_R(S)=0\)。从任意固定终端紧集 \(G\) 向后追踪到 \(s\in[0,S]\)，轨道离 \(X_R(s)\) 的距离至多 \(e^{S\|\nabla v\|_\infty}\sup_G|x|\)。轴正则使 \(v^r/r\) 在这条轨道邻域具有有界空间导数，故在整个反向物质管上

\[
|\lambda_R(s,x)-\lambda(s)|\le C_G/R .
\tag{4.1}
\]

取离轴截止 \(\chi\) 在 \(\operatorname{supp}a\) 的邻域恒为 \(1\)，取 \(G\) 为其三维旋转体支撑。定义 \(C=\ell^2-k^2>0\)，指定终端剖面

\[
F_*(r,z)=\chi(r,z)\sqrt{k^2+C a(r,z)} .
\]

则 \(H_k(F_*)=Ca\)、\(H_\ell(F_*)=0\) 且 \(F_*=\ell\) 于 \(\operatorname{supp}p\) 的邻域。选择有正距离分离的有界离轴 \(A,B\)，包含 \(a_A,\beta\) 支撑，并取 \(q_A,q_B\) 分别在这两支撑邻域恒为 \(1\)，分别支撑在 \(A,B\)。在 \(\overline B\) 上 \(F_*^2\le k^2+\theta C<\ell^2\)。

用真实 \(b_E\) 的特征线反解

\[
(\partial_s+b_E\cdot\nabla)F^{(0)}=2\lambda_R F^{(0)},\qquad F^{(0)}(S)=F_* .
\tag{4.2}
\]

终端点 \(x\) 的反向轨道 \(x(s)\) 上，

\[
F^{(0)}(s,x(s))
    =F_*(x)\exp\!\left(-2\int_s^S\lambda_R(u,x(u))\,du\right).
\]

取 \(R\) 足够大，使反向物质管上 \(\lambda_R\) 有严格正下界、压缩积分严格超过 \(\log(\ell/k)\)，并使

\[
\|\gamma-1\|_{L^\infty(\operatorname{supp}p)}\le\eta_{\rm birth},
\qquad \gamma(x)=\lambda_R(S,x)/\lambda(S) .
\tag{4.3}
\]

这些都由 (3.3)、(4.1) 实现，至此固定 \(R\)。于是 \(F^{(0)}(0)\) 全局严格低于 \(k\)，且在每个 \(s<S\) 全局严格低于 \(\ell\)。零值沿特征保持。紧支撑与轴的不变性使整个旋流剖面在固定有限时段保持在有正离轴距离的有界物质管。向前用 (4.2) 延拓至 \(S+1\)。

## 5. 出生后短窗的实际标签极限

本节用光滑背景 \(b_E\) 与 \(F^{(0)}\) 定义零黏性的标签 \(\omega_0\)，初值为零，源为 \(\partial_z(pH_\ell(F^{(0)}))\)。由上节，\(\omega_0=0\) 于 \([0,S]\)。设 \(c_*=4\ell^2\lambda(S)>0\)。在 \(\operatorname{supp}p\) 的邻域，\(F_*\) 是平坦平台，所以对小 \(\tau\ge0\)，出生密度满足

\[
p H_\ell(F^{(0)}(S+\tau))=\tau c_* p\gamma + O_{C^1}(\tau^2).
\tag{5.1}
\]

具体地 \(\partial_s (F^{(0)})^2(S)=4\lambda_R(S,\cdot)\ell^2>0\) 于该支撑，因此在正时间可选同一个正部支路。对有界光滑的五维提升漂移使用特征线公式，得到

\[
\omega_0(S+\tau)=\tfrac12c_*\tau^2\partial_z(p\gamma)+O_{L^2(\mathbb R^5)}(\tau^3).
\tag{5.2}
\]

这里把轴对称标量 \(g(r,z)\) 写为 \(g(|Y|,z)\)，\(Y\in\mathbb R^4\)。提升的漂移是 \((b_E^rY/r,b_E^z)\)。在 (5.2) 中，传播子作用于固定光滑函数 \(\partial_z(p\gamma)\) 时，离恒等算子的 \(L^2\) 误差为 \(O(\tau)\)，其余项由 (5.1) 积分得到。五维算子 \(\mathcal T=-\partial_z(-\Delta_5)^{-1}\) 从 \(L^2\) 到 \(L^{10/3}\) 有界，因为 \(\|\nabla \mathcal T g\|_2\le\|g\|_2\)，再用齐次 Sobolev 嵌入。于任意固定离轴紧集，\(r^2dr\,dz\) 与提升的径向测度 \(r^3dr\,dz\) 等价，故在该紧集的 \(L^2_2\) 内，

\[
\mathcal T\omega_0(S+\tau)=\tfrac12c_*\tau^2 K(p\gamma)+O(\tau^3).
\]

短窗内 \(H_k(F^{(0)}(S+\tau))=Ca+O_{L^2_2}(\tau)\)，共同支撑在离轴紧集内。若 \(\mathcal W_i^0\) 是归一化参考历史 \([0,S+h]\) 的功，\(E_R^0\) 是其余列的绝对功，则

\[
\begin{aligned}
\mathcal W_A^0&=-\frac{C c_*h^3}{6}\langle K(p\gamma),a_A\rangle_2+O(h^4),\\
\mathcal W_B^0&=-\frac{C c_*h^3}{6}\langle K(p\gamma),\theta\beta\rangle_2+O(h^4),\\
E_R^0&=O(h^4).
\end{aligned}
\tag{5.3}
\]

第三式使用 \(q_Ra=0\) 以及 \(\|\mathcal T\omega_0\|_{L^2_2}=O(\tau^2)\) 的局部界，因而控制绝对功。由 (2.1)、(4.3)，取足够小的固定 \(h\in(0,1)\)，同时得到 \(\mathcal W_A^0<0\)、\(\mathcal W_B^0>|\mathcal W_A^0|+E_R^0\)。因为 \(p\gamma\) 非零且紧支撑于 \(A\)，\(\partial_z(p\gamma)\) 在 \(A\) 非零，(5.2) 给出严格终端到达。减小 \(h\) 还可保持远区域在高阈值以下，并在 \(\beta>0\) 的某个开子集上保留低阈值接收。远区域在 \([0,S]\) 上也有统一的高阈值间隙，这是其在 \(S\) 的严格间隙与此前全局严格低于 \(\ell\) 的连续性推论。

## 6. 转移到同一条全空间有黏 NS 解

令 \(\alpha\to\infty\)。归一化速度 \(v_\alpha\) 是黏性 \(\mu=\nu/\alpha\) 的无外力 NS 解，初值取

\[
v_\alpha(0)=b_E(0)+\alpha^{-1}r F^{(0)}(0)e_\theta .
\]

固定高阶 \(q\ge6\)。差方程含黏性强迫 \(\mu\Delta b_E\)，初值误差为 \(O_{H^q}(\alpha^{-1})\)。在 \(\|v_\alpha-b_E\|_{H^q}\le1\) 的区间作散度自由高阶能量估计，得到 \(\partial_s\|v_\alpha-b_E\|_{H^q}\le C\|v_\alpha-b_E\|_{H^q}+\mu\|b_E\|_{H^{q+2}}\)。Gronwall 及强解延拓给 \([0,S+h]\) 上 \(O_{H^q}(\alpha^{-1})\) 一致误差和光滑解。此处 \(R,h,b_E\) 已固定。实际物理解为 \(u_\alpha(t,x)=\alpha v_\alpha(\alpha t,x)\)，黏性恰为 \(\nu\)。

记归一化的子午漂移 \(b_\alpha=(v_\alpha^r,v_\alpha^z)\)，以及 \(F_\alpha(s,x)=\alpha v_\alpha^\theta(s,x)/r\)，后者等于物理解在 \(t=s/\alpha\) 的实际旋流比。其精确方程为

\[
(\partial_s+b_\alpha\cdot\nabla-\mu\mathcal L_5)F_\alpha
       =-2(b_\alpha^r/r)F_\alpha .
\]

轴正则将速度 \(C_b^2\) 误差转成 \(b_\alpha\) 提升及 \(b_\alpha^r/r\) 的 \(C_b^1\) 误差。例如在半平面上 \(v_\alpha^r/r=\int_0^1\partial_r v_\alpha^r(\sigma r,z)\,d\sigma\)。在五维写 \(F_\alpha-F^{(0)}\) 的方程，初差为零，强迫由漂移和势的差及 \(\mu\Delta_5 F^{(0)}\) 给出，为 \(O_{C_b^1}(\alpha^{-1})\)。对差及其空间导数作最大值估计和 Gronwall，得

\[
\sup_{s\le S+h}\|F_\alpha-F^{(0)}\|_{C_b^1}=O(\alpha^{-1}).
\tag{6.1}
\]

其中一阶导方程是有界系数的线性系统，可对梯度模长使用标量最大值估计。尤其对充分大 \(\alpha\)，所有 \(H_{k/2}(F_\alpha)\)、\(H_k(F_\alpha)\)、\(H_\ell(F_\alpha)\) 的支撑都落在一个固定离轴紧集，且远区严格阈值余量保留。初始旋流比精确为 \(F^{(0)}(0)\)。

实际标签归一化为 \(\omega_\alpha(s)=\alpha\Omega_p(s/\alpha)\)。它以 \(b_\alpha\)、\(\mu\) 为系数，从零初值接受 \(G_\alpha=\partial_z(pH_\ell(F_\alpha))\)。由 (6.1) 与正部的弱链式法则，\(G_\alpha\) 在 \(L^1_s L^2(\mathbb R^5)\) 收敛到参考强迫 \(G_0\)。在阈值等值集上 \(\partial_z F^{(0)}=0\) 几乎处处，故可对阈值导数应用支配收敛。

记五维提升漂移为 \(\widetilde b_\alpha,\widetilde b_E\)，其散度一致有界。用光滑紧支撑的 \(G_n\) 在 \(L^1_sL^2\) 逼近 \(G_0\)，并令 \(\omega_n\) 是以 \(G_n\) 为强迫的参考输运解。差 \(\omega_\alpha-\omega_n\) 的强迫为

\[
G_\alpha-G_n+(\widetilde b_E-\widetilde b_\alpha)\cdot\nabla\omega_n+\mu\Delta_5\omega_n .
\]

固定 \(n\) 时，后两项的 \(L^1_sL^2\) 范数趋于零。用漂移散度界及黏性耗散，零初值解的 \(C_sL^2\) 范数由这一强迫的 \(L^1_sL^2\) 范数一致控制。对参考解也有相同能量界。先令 \(\alpha\to\infty\) 再令 \(n\to\infty\)，得到

\[
\omega_\alpha\longrightarrow\omega_0
\quad\text{于 }C([0,S+h];L^2(\mathbb R^5)).
\tag{6.2}
\]

由 \(\mathcal T:L^2\to L^{10/3}\)、共同离轴支撑及 (6.1)，归一化三列功和其余列绝对功分别收敛到 (5.3) 中的量。终端 \(A\) 上的 \(L^1(dr\,dz)\) 到达也收敛。恢复物理量时，功和绝对功乘 \(\alpha^{-2}\)，到达乘 \(\alpha^{-1}\)，故所有严格符号与比较成立。转移覆盖从 \(0\) 到 \(S+h\) 的整条历史，包括观察窗之前的实际 NS 漂移及可能的提前出生。取 \(\alpha\) 更大使 \(T=(S+h)/\alpha\) 满足给定的抛物分离。至此证明命题。

## 7. 与 NS-154 §7 的界面及下一项

在这族构造中，固定阈值下的 \(w_{k/2}=(|F_\alpha|-k/2)_+\) 具有共同离轴紧支撑和一致 Lipschitz 界。故整窗

\[
P_{k/2}
 =\nu\int_0^{(S+h)/\alpha}\int_{\mathbb H}
       (r^2|\nabla w_{k/2}|^2+w_{k/2}^2/2)\,dr\,dz\,dt
 =O(\alpha^{-1}).
\]

充分大 \(\alpha\) 时，它严格小于 NS-154 §6 的固定年龄 \(\delta=\nu^2/(96\sqrt2)\)。任意出生时间与任意查询时间的耗散龄都小于 \(\delta\)，长龄功恰为零。此族还有 \(W_p=O(\alpha^{-2})\) 和 \(P_c\gtrsim\alpha^{-1}\)，后一个下界取自参考旋流非零的固定时空子集上的质量项。因此 \(W_p/P_c\to0\)。

此处 \(P_c\) 有限。对任一固定 \(\alpha\)，若 \(f=rF_\alpha\)，\(r\ge1\) 时有 \(r^2|\nabla(f/r)|^2+(f/r)^2/2\le C(|\nabla f|^2+f^2)\)，可用三维物理能量范数。\(r<1\) 时，将旋流向量的第二个分量在 \((r,0,z)\) 写成自轴开始的径向导数积分，便以该向量的至多二阶导数控制 \(F_\alpha,\nabla F_\alpha\)。这些导数在 \(L^\infty_{x_\perp}L^2_z\) 的范数由三维 \(H^4\) 控制，足以积分 \(0<r<1\)。这一计算也给 \(P_c=O(\alpha^{-1})\)，因为旋流向量是 \(\alpha v_\alpha\) 关于子午平面反射的反对称部分，而 \(\alpha(v_\alpha-b_E)\) 在高阶 \(H^q\) 一致有界。

物理能量中的背景部分为 \(\alpha^2R^5\|v(0)\|_2^2/2\)，按普通三维 \(L^2\) 规范计。若仅固定阈值比，可以再用标准 NS 缩放 \(u_\Lambda(t,x)=\Lambda u(\Lambda^2t,\Lambda x)\)，并同步将 \((k,\ell)\) 乘 \(\Lambda^2\)、空间截断按 \(x\mapsto\Lambda x\) 回拉。能量乘 \(\Lambda^{-1}\)，到达量乘 \(\Lambda\)，而 \(P_c,P_{k/2},W_i,E_R\) 和抛物分离比不变。这允许预先限定能量上界并提高绝对到达量，同时仍有长龄功为零和小 \(W_p/P_c\)。此推论的数值阈值随 \(\Lambda\) 改变。

固定阈值比、双初空、同一实际行的正到达和正功已能共存于真实的非对角有限事件。NS-154 §7 另有余终同父、长龄功至少为 \((1/2-o(1))P_c\)、终端到达 \(\ge5\nu/72\) 等输入。下一项应直接检验长龄功与这项终端需求能否在同一局部源标签上耦合，并测量相对于 \(P_c\) 的近区正功比例。AH first-hit、Gate P 和同父 Ξ 主桥保留各自原有的待证条件。

BRK 复读使用 NS_INTERACTION_DEV_V01，契约 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9。范围为规范化周期瞬时场，consumers、payments、verified_results 为空。历史兼容仅为抽象有限模型，预算映射未建立，consumer-control 无迁移证书边。相关债务文本检索未命中。本地 brk_intuition 入口无模块，推导及上述核对为手工记录。在线根义务以该契约的验收前沿为准。
