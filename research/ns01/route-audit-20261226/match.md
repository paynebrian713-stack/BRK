# 固定比例截断的振幅与原低层余额的匹配

2026-12-26 · NS-01 · [总复盘](README.md) · [原量与分解](coverage.md) · [有限核对](check.py)

解析候选，待独立复核。依赖上游好配对的刚性、选点和标签估计。本页只论同一父解、同一报告、固定外带、固定截断，不以任意核的绝对值替换截断后的实际读数。

## 1. 结论和前件

使用[分解稿 (1)–(4a)](coverage.md) 的记号。取 \(\kappa\to0\)、固定外带承担 \(d_0 B\) 的报告列和由此选出的[好配对](../intermediate-ring-bound-20261225/proof.md)。固定 \(0<\delta\le1/128\)，\(h=\delta r\)。取这些好配对的任意可测子族 \(\mathcal D\)，\(\chi\) 指这个子族的覆盖密度。则对某个固定 \(c>0\)，
\[
 \boxed{\qquad
 L(\mathcal D)\ \ge\ Y\ \ge\ c L(\mathcal D)-o(B).
 \qquad}                                                    \tag{M1}
\]
误差对子族一致，常数不要求接近一。特别在[外伸稿 (1)](../outward-source-return-20261225/proof.md) 的附加删源前件和原选择下，\(\mathcal D=\mathcal P_*\) 有 \(L(\mathcal D)\ge c_\beta B\)，于是 \(Y\ge c'_\beta B\)。这里 \(Y\) 是冻结报告权以后两场取小、扣角向项并截到零的原正功下降，已按比例扣去低层区间余项。该结论没有把 \(Y\) 指派给任何单一路径行。

证明分两步。第一次访问本身保证报告权出现。还要证明删源读数不会把全部质量移到该权缺席的时段。以下 \(P=[z_-,z_+]\) 表示空间段，\(V_{ij}\) 为其两次访问及间隔合成的时间段。写
\[
 d\gamma=r\,dr\,dz_-dz_+/|P|^2
\]
并包含对组和配对的求和，故 \(\int m_P\,d\gamma=O(Z)\)。在每对上 \(M_i r\asymp\kappa^{-1},\ |P|\le C/M_i,\ |V_{ij}|\le C/M_i^2,\ \|u(t)\|_\infty\le C M_i\) 对整个时间段成立。

## 2. 原报告权在每对上的下界

固定一对。由[第一次访问的定义和 (8)–(10)](../fixed-interval-returns-20261225/proof.md) 与[访问时长 (4)](../outer-return-rigidity-20261225/proof.md)，第一次访问的时刻集 \(\mathcal T_i\) 至少长 \(a_0/M_i^2\)。在几乎处处这样的 \(t\)，原低层区间 \(I\) 可随 \(t\) 改变，但两端属于它的同一选点族，且 \(P\subset I\)。原稿的 \(A_I=T_I,\ p_0=\ell P_U,\ R_i=1/(M_i\sqrt\kappa)\)，于是
\[
 \Delta_I\ge \sigma p_0/R_i^2,\quad
 Q_I\le K p_0/R_i^2,\quad
 \int_{A_I\cap P}q\Lambda_Q\,dz\ge3\sigma p_0/(8R_i^2),
 \qquad m_P\le p_0 .
\]
最后一条积分下界用原稿 (9)，原区间余项非负。故 \(\alpha_I\ge\sigma/K\)。用 \(q\le K/R_i^2,\ \Pi_t\ge\Lambda_Q\)，仅在 \(A_I\cap P\cap\{q>0\}\) 上就有
\[
 \int_P\rho\Pi_t\,dz\ge \frac{3\sigma^2}{8K^2}m_P .
\]
再由好配对上的 \(\Pi_t\le C m_P/|P|\)，得到
\[
 H_\rho:=\int_{V_{ij}}\int_P \rho\Pi_t\,dz\,dt
 \ \ge\ c_1m_P/M_i^2,\qquad
 H_1:=\int_{V_{ij}}\int_P \Pi_t\,dz\,dt\le C_1m_P/M_i^2.         \tag{M2}
\]
这里 \(\rho\) 是[分解稿 (1)](coverage.md) 的报告权。上面只用了该权的低层部分 \(\rho_{\rm lo}\)。因而在整个证明中把 \(\rho\) 换成 \(\rho_{\rm lo}\)，相应地将 \(d\) 换成 \(\min(\rho_{\rm lo},\chi)\)，仍得 (M1) 的低层版本。两种口径不相加。只用第一次访问便够。不能将 (M2) 直接乘一个随时间和位置变化的函数。

## 3. 固定比例截断中的精确空间平均

令 \(G=\omega^\theta/r\) 为完整物理场，\(g_n\) 为高源标签。对于固定 \(\delta\)，存在与接收点及时间无关的三维向量函数 \(\Psi_\delta\in L^1(\mathbb R^3)\)，使
\[
 r N_{\delta r}[G]\,(t,r,z)=u^r(t,r,z)+
 \int_{\mathbb R^3}\Psi_\delta(y)\cdot u(t,r y_1,r y_2,z+r y_3)\,dy . \tag{M3}
\]
该式保留曲率修正。若仅引用[空间稿 (K5)](../intermediate-ring-bound-20261225/ring.md) 的绝对误差，固定 \(\delta\) 时不能直接得到下面的振幅小量。

为证 (M3)，在该稿证明里先取 \(r=1,z=0\)，以 \((a,b)\) 表示源点半径和轴坐标，截断函数写作 \(\zeta\)，\(D_*^2=(a-1)^2+b^2\)。将
\[
 J=\zeta(D_*/\delta)(K-K_2)/a
\]
与 \(\partial_b u^r-\partial_a u^z\) 配对。按 (K2) 在中心挖小圆分部积分，边界趋零，所得系数 \((-\partial_b J,\partial_a J)\) 可积。余下的二维主项由 (K5) 证明中的精确等式给出
\[
 U_0(1,0)-\mathcal A_\delta U_0(1,0)+
     3\int U_0(a,b)\partial_a(\Phi_\delta/a)\,da\,db,\qquad U_0=u^r/a .
\]
首项是点值。平均项的平面密度是 \(-\zeta'(D_*/\delta)/(2\pi\delta D_*)\)，末项用 \(\Phi_\delta,\nabla\Phi_\delta\in L^1\)。所有其余项都是与速度的 \(L^1(da\,db)\) 配对，支撑在 \(a\) 远离零的固定圆盘上。将两个系数分别乘 \(e_r,e_z\)，除以 \(2\pi a\) 后作方位积分，得三维 \(L^1\) 核。最后对固定时刻的空间场作平移缩放 \(y\mapsto r y+z e_z\)，速度不乘幅度。旋度除半径的变换产生 \(r^2\)，五维一阶逆算子产生 \(1/r\)，即得 (M3)。不涉及跟随时间变化的半径。

## 4. 两次访问之间的振幅

先估 (M3) 的积分项。任取 \(\varepsilon>0\)，用 \(\varphi\in C^\infty_c(\mathbb R^3;\mathbb R^3)\) 在 \(L^1\) 中逼近 \(\Psi_\delta\) 至误差 \(\varepsilon\)，在整段上的读数误差至多 \(C\varepsilon M_i\)。原坐标的测试函数为 \(\varphi_{r,z}(x)=r^{-3}\varphi((x-ze_z)/r)\)。用全空间无外力 NS 方程和 Leray 投影 \(\mathbb P\)，
\[
 \left|\frac{d}{dt}\int u\cdot\varphi_{r,z}\,dx\right|
 \le \|u\|_\infty r^{-2}\|\Delta\varphi\|_1+
      \|u\|_\infty^2 r^{-1}\|\nabla\mathbb P\varphi\|_1 .
\]
这里在强解上先按 \(L^2\) 进行投影和配对，黏性项用无散性。导数后的投影核可积，因为在紧集内光滑，在支撑外足够远处由牛顿核三阶导数得到 \(O(|x|^{-4})\)。无需投影在 \(L^1\) 上有界。将 \(z\) 换成 \(z'\) 的空间误差至多 \(CM_i|z-z'|\|\partial_3\varphi\|_1/r\)。故整段任意两读数之差除以 \(M_i\) 至多
\[
 C\varepsilon+C_\varphi\big[(rM_i)^{-1}+(rM_i)^{-2}\big].
\]
固定逼近后令 \(\kappa\to0\)，再令 \(\varepsilon\to0\)。这只用于固定 \(\delta\)。

对 (M3) 的点值项，在同一方位使用[外带刚性 (6)](../outer-return-rigidity-20261225/proof.md)。固定任意 \(\eta>0\)，除 \(\int m_Pd\gamma=o(Z)\) 的配对外，整段上 \(u^r/M_i\) 振幅小于 \(\eta\)。原稿给每组一致 \(o(m)\) 及至多 \(CZ/m\) 组，故可如此合计。取
\[
 b_h=(-N_{\delta r}[G])_+,\qquad
 d_\gamma=\frac r{M_i}\operatorname{osc}_{V_{ij}\times P} b_h .
\]
由 (M3) 得 \(d_\gamma\le C_\delta\) 且对每个固定 \(\eta>0\)，\(\int_{\{d_\gamma>\eta\}}m_P\,d\gamma=o(Z)\)。分两部分积分，再令 \(\eta\downarrow0\)，得
\[
 \int H_1\operatorname{osc}_{V_{ij}\times P}b_h\,d\gamma
 \le C\kappa\int d_\gamma m_P\,d\gamma=o(B).                    \tag{M4}
\]
用了 \(1/(rM_i)\le C\kappa\) 及 \(\kappa Z\le B\)。这里 \(d_\gamma\) 为数，\(d\gamma\) 为测度。

## 5. 回到同一份删源损失

原读数 \(l_h=(U_g-U-N_h[g_n])_+\)。由[空间截断 (K4)](../intermediate-ring-bound-20261225/ring.md) 和[标签误差 (H1)](../outer-return-rigidity-20261225/hodge.md)，
\[
 |l_h-b_h|\le C\|U_g-U\|_\infty,\qquad
 \int\chi(1+\rho)|l_h-b_h|\,d\nu=o(S).
\]
这一步用物理点的有界覆盖，未假定标签逐时逼近。对每一对将 \(b_h\) 降至整对下确界，按 (M2) 有
\[
 \int_{V_{ij}}\int_P \rho\Pi_t b_h\,dz\,dt
 \ge \frac{c_1}{C_1}
 \left(\int_{V_{ij}}\int_P\Pi_t b_h\,dz\,dt
                  -H_1\operatorname{osc}_{V_{ij}\times P}b_h\right).
\]
对任意原子族合计，(M4) 控制全部误差。两边换回 \(l_h\)，得
\[
 J_{\rm match}\ge (c_1/C_1)L(\mathcal D)-o(B).
\]
代入[分解稿 (4a)](coverage.md) 即得 (M1)。结合该稿 (5) 还能将 \(Y\) 的合计读回真实入口。全程无须为不同路径重选正部。

**适用界限。** (M1) 仅在固定外带的这批好配对上消除“删源有大损失，但与按比例分配的原低层余额几乎完全错开”的可能。截断尺度随报告缩小时，(M3) 所用的固定核逼近不再自动一致。没有证明 \(L\) 必大、\(Y\) 覆盖全部 \(X\)、某一限额行占固定比例，或累计净功违反延拓判据。
