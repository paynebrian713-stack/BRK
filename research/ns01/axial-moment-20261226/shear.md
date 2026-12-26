# 任意纯轴向剪切能否解释这份功

2026-12-26 · NS-01 · [判断](README.md) · [近期作用 (14)–(19)](renewal.md)

## 1. 把不随轴向位置变化的速度放进参考演化

保持真实 \(G,G^p,H\)、真实 \(B\) 与接收核 \(D_Q\)。在 (14) 的最后一段，用给定的轴向剪切 \(c(\rho,w)e_z\) 代替零漂移作传播，差额全部保留。\(c\) 可依半径和时间变化，不依赖 \(\zeta\)。先取正则前缀上的光滑有界径向剖面，在轴上光滑延拓。无需对不同报告的剪切振幅设统一上界。以下可事后按每个分量和每种滞后方案分别选择 \(c\)。

置 \(\tau=t-w\)，令 \(\Psi^c(t,w)\) 解
\[
    \partial_\tau\Psi^c=\Delta_5\Psi^c+
                     c(\rho,t-\tau)\partial_\zeta\Psi^c,\qquad
    \Psi^c(t,t)=D_Q(t).
\]
这是对 \(\partial_w-\Delta_5+c\partial_\zeta\) 的反向传播。与 (14) 相同的分部积分给出新等式，所有 \(\Psi_Q\) 换成 \(\Psi^c\)，并把显式输运项换成
\[
 \mathcal T_Q^c(t,w)
    =\int H(w)\big[v(\partial_\rho+2/\rho)\Psi^c
                   +(b-c)\partial_\zeta\Psi^c\big]d\nu .             \tag{20}
\]
因为 \(\partial_\zeta c=0\)，没有新的散度修正。这里不把 \(c\) 当成实际 NS 解。

## 2. 与剪切振幅无关的估计

在轴向作 Fourier 变换，频率记 \(\xi\)。剪切给出纯虚势 \(i\xi c\)。将变换后的函数记为 \(g\)，对 \(\sqrt{|g|^2+\delta^2}\) 作抛物链式法则，虚势对实部无贡献，梯度项非正。扣去常数 \(\delta\) 并令 \(\delta\downarrow0\) 后用热比较得
\[
 |\widehat{\Psi^c}(t,w;x',\xi)|
       \le e^{-\tau\xi^2}
             e^{\tau\Delta_4}|\widehat{D_Q}(t;\cdot,\xi)|(x').       \tag{21}
\]
可先平滑数据再取极限。由 Plancherel、Minkowski，(11)–(13) 的混合范数估计及 (18) 中晚段旧数据的 \(C d^{-4}\sigma^4 h^{-1}\sqrt V\) 界原样成立。由 \(\|\widehat D_Q\|_{L^1_{x'}}\le C\|D_Q\|_{1,\nu}\) 得
\(\|\Psi^c\|_{2,\nu}\le C\tau^{-5/4}\|D_Q\|_{1,\nu}\)。限制到 \(\rho>R_T\) 可再乘 \(\exp(-(R_T-\sigma)^2/(8\tau))\)，这给出旧数据尾部估计。齐次场 \(G^p\) 的比较用剪切传播保持上确界，因而 (10) 仍有效。

特别地，对任意这样的 \(c\)，(16) 的全空间输运结论仍成立。对 (18) 去掉 \(\mathcal P_{Q,J}\) 的径向限制而使用完整 (20) 时也成立。例外估计的常数与剪切选择无关。未声称任意剧烈剪切下的径向梯度有自由热核同样的逐点界。

## 3. 在近期小柱内消掉轴向平均速度

对 [近期稿](renewal.md) 的任一方案，取其中最大滞后 \(H_0=2l\) 或 \(H_0=\theta\ell_J\)，记
\[
 R_c=2\sigma+16\sqrt{H_0\log(e/H_0)} .
\]
固定一个光滑非负紧支撑的轴向权 \(\varphi\)，\(\int\varphi=1\)。其中心可任取，以下常数只需统一的二范数界。定义
\[
 \bar b(\rho,w)=\int\varphi(y)b(\rho,y,w)dy,\qquad
 c(\rho,w)=\chi(\rho/R_c)\bar b(\rho,w),
\]
其中 \(\chi=1\) 于 \([0,1/2]\)，\(0\le\chi\le1\)，在 \([3/4,\infty)\) 为零。物理动能给出 \(\|\bar b(w)\|_{L^2(\rho d\rho)}\le\|\varphi\|_2\|{\bf u}(a)\|_2\)。

先证明 \(\rho\ge R_c\) 的显式残差可删。从 (21) 用 Fourier 反演和轴向高斯积分得
\[
 \|\Psi^c(\rho,\cdot)\|_\infty
 \le C\tau^{-5/2}\exp[-(\rho-\sigma)_+^2/(4\tau)]\|D_Q\|_{1,\nu}.
\]
在 \(\rho\ge R_c,\ 0<\tau\le H_0\) 处，取空间半径 \(\sqrt\tau/8\)、向前回看热时间 \(\tau/64\) 的内柱。该内柱完全避开剪切支撑，满足普通热方程。内部梯度至多为柱内上确界的 \(C/\sqrt\tau\) 倍。可直接将柱缩放到单位，取在中心邻域为一、初面及侧边为零的光滑截断，用热核表示截断后的解。乘积交叉项写成截断梯度乘解的散度及截断拉普拉斯乘解，所有截断导数远离中心，热核导数积分有限。缩放回去即得所用估计。邻域内到初始支撑的径向距离至少为 \(3(\rho-\sigma)/4\)。故
\[
  |\nabla\Psi^c|\le C\tau^{-3}\exp[-(\rho-\sigma)^2/(8\tau)]\|D_Q\|_{1,\nu}.
\]
这恢复 (17) 在所需外部的估计。由 (20) 外部 \(c=0\)，相同的积分论证给 \(o(\lambda)\) 误差。

还需处理柱内 \(R_c/2<\rho<R_c\) 的 \((1-\chi)\bar b\)。从 (21) 对 \(\xi\) 乘 \(|\xi|\) 后取二范数，得
\[
 \|\partial_\zeta\Psi^c(\rho,\cdot)\|_{L^2_\zeta}
   \le C\tau^{-11/4}e^{-(\rho-\sigma)^2/(4\tau)}\|D_Q\|_{1,\nu}
   \le C H_0\|D_Q\|_{1,\nu}
\]
于该过渡区。这里 \(\rho-\sigma\ge8\sqrt{H_0\log(e/H_0)}\)。先在 \(\zeta\) 上对 \(H\) 和测试导数取二范数，再对 \(\rho\) 用 \(\bar b\) 的上述二范数界。因 \(R_c<1\) 于晚报告成立，\(G\) 和 \(G^p\) 所需的额外 \(\rho,\rho^2\) 因子均至多一。过渡误差至多 \(C_{p,\varphi} H_0\|D_Q(t)\|_{1,\nu}(1+\sqrt{Y(w)})\)，积分后为 \(o(\lambda)\)。

## 4. 可直接使用的径向检验

由不可压条件 \(b_\zeta=-v_\rho-v/\rho\)，有
\[
 b(\rho,\zeta,w)-\bar b(\rho,w)=
 -\int \varphi(y)\int_y^\zeta(v_\rho+v/\rho)(\rho,z,w)\,dz\,dy .
\]
所以 (16) 和 (18) 的局部输运积分都可将被积量替换为
\[
 \boxed{\quad
 \int_{\rho<R_c} H(w)\left[
 v(\partial_\rho+2/\rho)\Psi^c
 -( \partial_\zeta\Psi^c)
   \int\varphi(y)\int_y^\zeta(v_\rho+v/\rho)(\rho,z,w)\,dz\,dy
 \right]d\nu .
 \quad}                                                            \tag{22}
\]
误差仍在原有 \(o(\lambda)\) 或 \(o(X)\) 内。于是纯轴向平移，甚至任意只依半径和时间的轴向剪切，单独都不足以解释所需近期项。若受测时间窗的整个小柱内始终 \(v=0\)，(22) 为零。这里并未证明 \(v\) 必须变号或来自新的源。原有径向结构持续起作用仍是允许的。\(H\) 和反向测试仍含真实历史的信息，不能当成只给一个径向瞬时场就能预测全程的公式。
