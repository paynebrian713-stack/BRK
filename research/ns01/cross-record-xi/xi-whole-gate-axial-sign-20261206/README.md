# 原整门的双端轴向符号与接收变差预算

2026-12-06（Asia/Shanghai），NS-01。推导基准 main 19dc0d96b8f770c668da14b7b8dcebc2a15dbfe6。直接承接 [#287 接收前缀](../xi-receiver-prefix-and-curvature-20261206/README.md)、[#204 真实漂移](../true-terminal-drift-and-circulation-defect-20261204.md) 和 [v0.62 同壳两侧配对](../xi-v062-ultralong-signed-arrival-pairing-20261202.md)。本稿把 v0.62 的偶核用在 #204 的全径向、无空间掩码、原固定时间门上。整个原积分有一个实际双端符号恒等式。结合 #287 的接收前缀，可用实际接收轴向变差改进整门单侧上界。在共同反射和轴向单调的范围内，整个原门有非正号。

## 1. 原父解、原门和原接收集合

三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解，所有正规前缀 \(a\le T<T_*<\infty\)。固定 #204 的全部参数和原峰值档 \(\mathcal I_j=[t_j,t_{j+1})\)、\(M_j=2^jm(a)\)。记 \(f=u^\theta\)、\(F=f/r\)、\(Q=F^2\)、\(H_t=(Q(t)-k^2)_+\)，以及
\[
 G_0(s)=\partial_z Q(s),\quad G_k(t)=\partial_z H_t,\quad d\mu=r\,dr\,dz.
\]
\(\eta_t(s)\) 用 #204 (2) 的原剩余出生门。\(B\) 用 #204 (3)–(4) 以真实传播定义的接收集合。记 \(T_{s,t}=S_b(t,s)^*\) 为同一真实全段漂移的物理对偶。原单对和整门读数为
\[
 w(s,t)=\langle G_0(s),T_{s,t}q[H_t]\rangle_\mu,\qquad
 \mathcal C^{\rm act}[\eta](a,T)=\int_{a\le s<t\le T}\eta_t(s)w(s,t)\,ds\,dt .
\tag{1}
\]
原低阈源修正已由 #204 的既有加性常数支付。真实 \(B\) 以外的正功已有统一 \(C_k\) 界，以下在 \(B\) 内控制原积分。所有等式也适用于不带 \(B\) 的整门。

## 2. 把终端轴向导数放回接收场

对标量 \(h\)，定义正核算子
\[
 (\mathscr P h)(r,z)
 =\int K(r,\rho,z-\zeta)\,h(\rho,\zeta)\,d\mu(\rho,\zeta),\quad
 K(r,\rho,\xi)=\tfrac12 r\left\langle
 \frac{\cos\vartheta}{\sqrt{r^2+\rho^2-2r\rho\cos\vartheta+\xi^2}}
 \right\rangle_\vartheta .
\tag{2}
\]
物理旋向 Newton 势在 \(x=(r,0,z)\) 的旋向投影给出 (2)。括号为圆周平均，\(1/2=2\pi/(4\pi)\) 来自三维 Newton 核和原 \(d\mu\) 归一化。在相反角配对后，正余弦一侧分母较小。因此 \(K\ge0\)、关于 \(\xi\) 偶对称，并在 \(|\xi|>0\) 随 \(|\xi|\) 递减。配对后的余弦项是
\(u[R_-^{-1/2}-R_+^{-1/2}]\)，其中 \(u=\cos\vartheta\ge0\)、\(R_\pm=r^2+\rho^2+\xi^2\pm 2r\rho u\)。随 \(\xi^2\) 增大，差的导数非正。重合圆环的零测点可用任意代表值。

由于 Newton 逆与轴向导数交换，原终端恰是
\[
 q[H_t]=-\mathscr P G_k(t).
\tag{3}
\]
这里的导数仅在固定终端时刻移动，实际传播仍在整个 \(T_{s,t}\) 中。无轴向空间掩码，故没有切口或输运交换项。对平滑紧支撑终端先逐核分部积分，再用轴向弱链式法则和正规的范数逼近。固定正规前缀上，下面的带 \(r\) 一阶变差和 Nash 界给时间对的绝对可积性，因而符号拆分与极限保留原配对。

写 \(G_i^+=(G_i)_+\)、\(G_i^-=(-G_i)_+\)。由于实际 \(T_{s,t}\) 正而 \(\mathscr P\) 亦正，
\[
 L_{\sigma\tau}(s,t)=
 \langle G_0^\sigma(s),T_{s,t}\mathscr P G_k^\tau(t)\rangle_\mu
 \quad(\sigma,\tau\in\{+,-\})
\]
非负。由 (3) 有
\[
 w=L_{+-}+L_{-+}-L_{++}-L_{--}.
\tag{4}
\]
令 \(L_\mathrm{all}\) 为四项的和，定义
\(\omega(s,t)=[L_{+-}+L_{-+}-L_{++}-L_{--}]_+/L_\mathrm{all}\)，零分母取零。则 \([w]_+=\omega L_\mathrm{all}\)，\(0\le\omega\le1\)。正功要求以这一实际正核和真实传播计量的反号项多于同号项。符号在每个原时间对内已合并。若按 (1) 直接求和，还可以保留不同时间对之间的负功。

## 3. 同一个时间对同时使用质量和轴向变差

定义
\[
 N(t)=\int rH_t\,d\mu,\quad A_k(t)=\int r|G_k(t)|\,d\mu,\quad A_0(s)=\int r|G_0(s)|\,d\mu,\quad
 D_j^*(s)=\min\{D_c(s),M_j A_0(s)\}.
\tag{5}
\]
对 \(i=0,k\)，轴向弱链式法则给 \(r|G_i|\le 2|F\,\partial_z f|\le F^2+|\partial_z f|^2\)。因此 \(A_i(v)\le D_\theta(v)\)，其中 \(D_\theta=\|\nabla(f e_\theta)\|_{2,\mu}^2\) 是原物理旋流耗散。[Shahmurov，命题 6.6](https://arxiv.org/html/2610.24142v1)

先界 \(\mathscr P\) 的正势。若 \(r\le 2\rho\)，直接在 (2) 中取绝对值得 \(C\rho\langle|X-Y_\vartheta|^{-1}\rangle\)。若 \(r>2\rho\)，相反角配对给 \(C r^2\rho/(r^2+\rho^2+\xi^2)^{3/2}\)，亦低于同一个角平均上界。故对 \(h\ge0\)，\(\mathscr P h\) 由三维二阶 Riesz 势作用于 \(\rho h\) 支配。若 \(A=\int \rho h\,d\mu\)，则 \(\mu\{\mathscr P h>u\}\le C(A/u)^3\)。直接证明是把三维 \(|X-Y|^{-1}\) 核在半径 \(C A/u\) 分开。远端不超过 \(u/2\)，近端核的 \(L^1\) 量为 \(O((A/u)^2)\)，再用 Chebyshev 即得。

原 \(T_{s,t}\) 的物理 Nash 界 \(L^1\to L^\infty\) 为 \(C(t-s)^{-3/2}\)，次概率质量至多一。按上述分布函数分层，在 \(u=A/\sqrt{t-s}\) 分割，得
\[
  \|T_{s,t}\mathscr P h\|_\infty\le C A/\sqrt{t-s}.
\tag{6}
\]
这一推导适用在同一实际截轴核上，常数不依赖截轴。[真实核估计](../xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) · [v0.62 正偶核矩](../xi-v062-ultralong-signed-arrival-pairing-20261202.md#L65-L88)

在原选定出生 \(s\in\mathcal I_j\) 的短窗，先像 #287 一样留出 \(c_1M_j^{-2}\le(t-s)/4\)，在短窗末端用 (6)，再用实际轴存活率推出出生因子 \(\chi_j(r)=\min(1,M_j^2r^2)\)。于是
\[
 0\le T_{s,t}\mathscr P|G_k(t)|
 \le C\chi_j(r) A_k(t)/\sqrt{t-s}.
\]
出生端 \(\int |G_0|\chi_j\,d\mu\le C D_j^*\)，由 \(\|G_0\|_{1,\mu}\le\sqrt2 D_c\) 和 \(\chi_j\le M_jr\) 同时取得。另从 #287 有 \(|T_{s,t}q[H_t]|\le C\chi_j(r)N(t)/(t-s)\)。用两条独立上界及 (4)，得到
\[
 [w(s,t)]_+
 \le C D_j^*(s)\min\!\left\{
 \frac{N(t)}{t-s},
 \frac{\omega(s,t)A_k(t)}{\sqrt{t-s}}\right\}.
\tag{7}
\]
第一项的适用对象是已带符号的原终端。\(L_\mathrm{all}\) 使用第二项所依赖的变差估计，(4) 的 \(\omega\) 只乘在这条估计上。式 (7) 适用于原大峰值差下的每个有效时间对及整个 \(\eta_t(s)\)。

## 4. 接回 #287 的接收前缀和原预算

仍用 #287 的 \(B_n,Q_n(t),d_{jn}(t)\)，其中 \(B_n=\int_{\mathcal I_n}N(t)dt\)，\(Q_n(t)=\int_{\mathcal I_n\cap[a,t]}N(v)dv\)，且 \(d_{jn}(t)=\max(c_bM_j^{-2},t-t_{j+1})\) 是原有效时间对的滞后下界。令
\[
 U_{jn}=\{t\in \mathcal I_n\cap B:
 d_{jn}(t)^2<A_{\rm rec}^2\,4^{n-j}B_n Q_n(t)\},\qquad
 R^{\,z}_{jn}(T)=\int_{U_{jn}\cap[a,T]}
       \min\!\left\{\frac{N(t)}{d_{jn}(t)},\frac{A_k(t)}{\sqrt{d_{jn}(t)}}\right\}dt .
\]
\(U_{jn}\) 是原门在接收端的必要条件，与 #287 一致。写 \(P_j^*(T)=\int_{\mathcal I_j\cap[a,T]}D_j^*(s)ds\)。逐前缀有
\[
 \boxed{\displaystyle
 \mathcal C^{\rm act}[\eta](a,T)
 \le C_k + C\sum_j P_j^*(T)\sum_{n\ge j+J} R^{\,z}_{jn}(T).
 }\tag{8}
\]
可用 (7) 在原时刻对上保留 \(\omega(s,t)\) 获得更细的正功上界。式 (8) 与 #287 方向相同，额外受 \(A_k(t)\) 和实际 \(B\) 约束。对给定 \(t\) 而言，\(N(t)/A_k(t)\) 是阈值场质量与轴向总变差的长度比。在该比值远大于 \(\sqrt{t-s}\) 时，仅按及时接收质量估计会放大该读数。

一个实际的充分条件是
\[
 \int_a^{T_*}\mathbf1_B(t)m(t)A_k(t)\,dt<\infty .
\tag{9}
\]
这是量纲临界的加权轴向变差。原物理能量已给的是较弱的 \(\int A_k<\infty\)。证明是
\[
 \sum_{n\ge j+J}R^{\,z}_{jn}(T)
 \le c_b^{-1/2} M_j\int_{t_{j+J}}^{T}\mathbf1_B A_k\,dt
 \le c_b^{-1/2}2^{-J}\int_{t_{j+J}}^{T_*}\mathbf1_B m A_k\,dt ,
\]
同时 \(\sum_jP_j^*(T)\le P_c(a,T)\)。晚档尾量在 (9) 下趋零。有限个早档由 \(\int A_k<\infty\) 和其正规出生预算统一支付，故对每个 \(\epsilon>0\) 有 \(\mathcal C^{\rm act}[\eta]\le\epsilon P_c+C_\epsilon\)。另在首次奇异假设下，若 \(\beta=\limsup_n M_n\int_{\mathcal I_n\cap B}A_k\,dt<\infty\)，由 \(\sum_{g\ge J}2^{-g}=2^{1-J}\) 得
\[
 \limsup_{T\uparrow T_*}
 \frac{\mathcal C^{\rm act}[\eta](a,T)}{P_c(a,T)}
 \le C\,c_b^{-1/2}2^{1-J}\beta .
\tag{10}
\]
对于固定原 \(J\)，当 (10) 的右端严格低于 \(1/192\) 时，该估计支付原目标。等价地，若原目标失败，则 \(\beta\ge c_b^{1/2}2^{J-1}/(192 C)\)，包括 \(\beta=+\infty\) 的情形。仍须由实际 NS 进一步约束这些量。

若原余项在整条首次奇异父史上无统一上界，则在原失败前缀序列 \(T_i\) 上，对每个固定早档截点 \(j_0\)，(8) 的 \(j\ge j_0\) 双和除以 \(P_c(a,T_i)\) 的下极限至少为 \(1/(192 C)\)。早期部分有界，因而这同时限制同一真实 \(B\) 上的接收前缀及时质量和轴向变差。原预算仍用 #204 (2)。不再计入终点负自配对或末段份额。

## 5. 两项检验

**共同对称面上的整门符号。** 若同一实际子午漂移在平面 \(z=z_0\) 下对称，即 \(b^r\) 偶、\(b^z\) 奇，则 \(T_{s,t}\) 保持奇函数，在上半域对奇初始读数是保持正性的 Dirichlet 传播。若对原时间对的两个实际切片，\(Q(s)\) 和 \(H_t\) 都关于该平面偶对称且在 \(z>z_0\) 非增，则 \(G_0,G_k\) 在上半域非正。对 \(z,\zeta>z_0\)，\(K(r,\rho,z-\zeta)-K(r,\rho,z+\zeta-2z_0)\ge0\)，所以 \(\mathscr P G_k\le0\) 于上半域。由 (3) 和实际传播，\(p_t(s)\ge0\) 于上半域且是奇函数，进而 \(w(s,t)\le0\)。若这些条件覆盖原门，原整门至多零。NS 的反射对称性可以由初值与唯一性保持；轴向单调性是另一个条件，本稿未从一般 NS 导出。这个论证与单接收曲率可为正的 #287 见证相容，因为它使用了出生端和接收端的共同轴向符号。

**相同能量口径下，质量与变差可以分开。** 选离轴紧支撑光滑剖面 \(F_\star(r,z)=\alpha(r)\varphi(z)\)，使真实阈值接收非零且轴向变差非零。固定 \(k>0\)，取 \(F_L(r,z)=F_\star(r/R,z/L)\)，\(L\ge1,\ R=L^{-1/4}\)。各个 \(r F_L e_\theta\) 都是光滑紧支撑无散度的实际纯旋流初值，局部唯一强解给相应真实终端切片。直接换元给
\[
 E_\theta(L)=R^4 L E_\theta(1)=E_\theta(1),\quad
 \|\Gamma_L\|_\infty=R^2\|\Gamma_\star\|_\infty,\quad
 N_L=R^3 L N_1,\quad A_k(L)=R^3 A_k(1).
\]
所以在相同能量和环量上界内，\(A_k/N\) 可按 \(L^{-1}\) 变小，尽管 \(N\) 变大。这些是分别生成的正规父解的实际切片，未构成一个原大峰值差或首次奇异历史。该构造只证明 (7) 的两个终端数据确实有不同信息。

## 6. 实质进展与接续

- v0.62 的同壳偶核现在与 #204 原无空间掩码的整门绑定。(4) 证明了产生正功所需的实际双端符号，使用全段真实漂移和原出生门。
- (8) 把原失败要求从及时质量进一步收紧到同一实际接收集合上的轴向变差。整个门的条件支付 (9) 和共同反射单调条件已证明，原一般父史新增无条件支付为零。仍须从实际首次奇异动力学导出 (9) 或足以应用 (10) 的小性。
- [精确复算](check.py) 核对 576 个角配对与反射顺序、6561 个四项符号恒等式、19683 个双上界、432 个有限档几何和及 100 个初值缩放。连续部分是内部解析推导，待独立数学复核。实时 BRK 根契约仍限归一化周期瞬时场，本稿的证据级别为手工解析与有限复算。
- 接续可先检查原实际 \(B\) 在相邻高峰值档中是否被迫携带足够大的轴向变差和反号耦合。一个实质判据是用真实方程证出 (9) 或 (10) 的小性，或控制 (7) 的 \(\omega\)；仅由总量可积性给出尾趋零无法完成这一点。
