# 反向检验｜一族短时真解可由中间环带持续提供正功

本节检验[主稿 (14)–(16)](proof.md)的解释范围。采用真实总涡量 \(G\) 和真实四次接收，未要求从生产纪录、零入口生成的标签等于它。每个参数使用自己的光滑初值与正规时间区间。不能把这族解拼成同一条解的晚期历史。参数 \(\lambda\) 按几何比例指定，不宣称它等于某个全前缀的 \(\kappa\)。

## 1. 同一速度场内的接收区和涡量环

固定长度单位，令 \(0<\lambda\ll1\)，
\[
 R=\lambda^2,\qquad M=(\lambda R)^{-1},\qquad
 H=R\lambda^{1/8},\qquad d=\sqrt{(r-R)^2+z^2}.
\]
取光滑非增截断 \(\phi\)，在 \([0,1/2]\) 等于一，\([1,\infty)\) 为零。另取光滑截断 \(\psi\) 在 \([0,1/8]\) 等于一，\([1/4,\infty)\) 为零。用流函数
\[
  \Psi=RMz\,\phi(d/H),\qquad
  u^r_0=-\partial_z\Psi/r,\qquad u^z_0=\partial_r\Psi/r,
  \qquad f_0=R^{-1}\psi(d/H).
\]
场支撑远离轴，光滑紧支撑，无散，\(\|u_0\|_\infty\asymp M\)，\(\|rf_0\|_\infty\le C\)，且动能 \(O(M^2 R H^2)=O(\lambda^{1/4})\)。在 \(d\le H/2\) 内 \(u^r_0=-RM/r,\ u^z_0=0\)，故 \(\omega^\theta_0=0\)。整份 \(G_0\) 都在 \(H/2\le d\le H\)。

取接收核心 \(D=\{d\le H/8\}\)，固定 \(A>0,\ 0<\delta\le1/128\)。对每个核心点，从该点到 \(G_0\) 支撑的子午面距离在 \([3H/8,9H/8]\) 内。因 \(MH=\lambda^{-7/8}\)，\(H/R\to0\)，有
\[
              N_{A/M}[G_0]=0,\qquad N_{\delta r}[G_0]=U_0(0)
              \quad\text{于 }D .
              \tag{E1}
\]
符号沿用主稿 \(U_0(t)=u^r(t)/r\)。同样可把 \(A/M\) 改为 \(r\sqrt\lambda/\log(e/\lambda)\)。两处读数相减，整个中间环带在接收点给向内功。

## 2. 让真实方程运行许多速度时间

在整个三维空间取 \(X=x/H,\ \tau=tM/H,\ U=u/M\)。放大方程的黏性为 \(\nu=(MH)^{-1}=\lambda^{7/8}\)，原方程黏性仍为一。写 \(U_m,U_\theta\) 为子午及旋流向量，\(V_\theta=U_\theta/\lambda\)。初始支撑在这些坐标中体积为 \(O(R/H)=O(\lambda^{-1/8})\)，任意固定阶空间导数在支撑内一致有界，故
\[
       \|U(0)\|_{H^5}+\|V_\theta(0)\|_{H^4}\le C\lambda^{-1/16}.
\]
对 \(U\) 用黏性一致的局部 Sobolev 能量估计
\[
         \frac{d}{d\tau}\|U\|_{H^5}\le C\|U\|_{H^5}^2 .
\]
可将方程逐阶空间微分并与该阶速度配对，压强由无散性消失，最高阶纯输运项积分为零，余下的乘积由 Sobolev 嵌入估计，黏性项非正。结合局部存在及延拓，可保证在 \(0\le\tau\le\lambda^{1/4}\) 上 \(\|U\|_{H^5}\le C'\lambda^{-1/16}\)。方法可对照 [Tao 的局部适定性讲义](https://terrytao.wordpress.com/2018/10/09/254a-notes-3-local-well-posedness-for-the-euler-equations/)。

仅有这条界仍不能控制较小的旋流。用[原时间稿 §B 的反射分解](../joint-compression-action-20261225/variation.md)，将 \(U\) 与其子午面反射解相减，并除以 \(2\lambda\)，得到
\[
 \partial_\tau V_\theta-\nu\Delta V_\theta
   =-\mathbb P\big((U_m\cdot\nabla)V_\theta+(V_\theta\cdot\nabla)U_m\big).
\]
\(H^4\) 能量法对第一项用无散消去纯输运，第二项容许 \(U_m\) 多一阶导数，故范数的增长率至多 \(C\|U\|_{H^5}\)。由 Gronwall 得 \(\|V_\theta\|_{H^4}\le C\lambda^{-1/16}\)。两份方程给
\[
 \|\partial_\tau U\|_{H^2}+\|\partial_\tau V_\theta\|_{H^2}
      \le C\lambda^{-1/8}.
\]
积分再用三维 \(H^2\subset L^\infty\)，在整个指定区间有
\[
   \|U(\tau)-U(0)\|_\infty+
   \|V_\theta(\tau)-V_\theta(0)\|_\infty\le C\lambda^{1/8}.
   \tag{E2}
\]

## 3. 保留接收概率和耗散后的效果

对每个核心点，两次截断所需的局部盒内 \(r'\asymp R\)。(E2) 和[上稿 (H2)](../outer-return-rigidity-20261225/hodge.md) 应用于 \(G(t)-G_0\)，可将 (E1) 保留至 \(O(\lambda^{1/8}M/R)\) 误差。因此在整个时间区间、整个核心
\[
 -U_0(t)\asymp M/R,\quad
 -\left(N_{\delta r}[G(t)]-N_{A/M}[G(t)]\right)
          =-U_0(t)+O(\lambda^{1/8}M/R).
 \tag{E3}
\]
高频内截断可以使用第 1 节给出的另一半径。这里用的是同一当下涡量，正负号由原核决定。

由 (E2) 核心内 \(|f|\ge1/(2R)\)，全场上 \(\|f\|_\infty\le C/R\)。\(V_\theta\) 的 \(H^4\) 界及缩放给
\[
 \int f^2d\mu\le C H^2/R,\qquad
 \int(|\nabla f|^2+f^2/r^2)d\mu\le C/R .
\]
第二式中角向项来自三维旋流向量的梯度。于是
\[
 V(t)\asymp H^2/R^3,\qquad \pi_t(D)\ge c,\qquad
 \int\left(|\nabla W|^2+W^2/r^2\right)d\mu\le C/H^2
       =O(\lambda^{3/4}M/R).
 \tag{E4}
\]
下界由核心体积给出。故在同一核心、同一时间，取真实向内率和中间环带向内率的较小值，用 \(\pi_t\) 读取，甚至扣全空间的四次梯度与角向费用后仍至少为 \(c'M/R\)。未读取核心外的速度功，故没有给全空间净增长下界。

物理持续时间为 \(T_\lambda=(H/M)\lambda^{1/4}\)，于是
\[
        M^2 T_\lambda=\lambda^{-5/8}\longrightarrow\infty,\qquad
        (M/R) T_\lambda=\lambda^{3/8}\longrightarrow0.
\]
这个例子同时展示了许多速度时间和很少的累计压缩。每次都可选中心附近同一小轴段，核心在该时段仍有固定接收质量。例子没有实现生产纪录标签、同一首次奇异历史、原高低层入选程序或 \(B\) 量级的全前缀需求。不能用它反驳[主稿 (10)–(13)](proof.md)，也不能由许多短间隔的局部稳定推断长期供给已经成立。
