# 固定极内圈的轴向矩，入口、柱面、内部输运与旋流源

2026-12-26 · NS-01 · [判断](README.md) · [全历史反演](heat.md) · [时间尺度](renewal.md)

## 1. 沿用原时段和原接收

三维全空间、无外力、黏性一、有限能量、光滑轴对称不可压 NS 强解，无散初值属 \(H^m,\ m\ge3\)。固定正截点 \(a\)，只看非零旋流。记
\[
 {\bf u}=v e_r+f e_\theta+b e_z,\quad B=v e_r+b e_z,\quad
 \omega=v_z-b_r,\quad G=\omega/r,\quad U=v/r,\quad
 F=f^2,\quad P=F^2,\quad d\mu=r\,dr\,dz,\quad
 V=\int P\,d\mu,\quad Y=\int\omega^2d\mu .
\]
使用[原环量界 (4)](../ns01-maintenance-review-20261225/proof.md) \(F\le C_\Gamma(1+r^{-2})\) 和[前稿的覆盖条件](../annular-hodge-20261226/budget.md)。假想有限首次奇异时 \(X=X(T)=\int_a^T V^2dt\to\infty\)，\(\int_a^{T_*}Ydt<\infty\)。以下所有等式先在正则前缀内推导。

与上轮相同，固定充分高的 \(\lambda_0>V(a)\)，\(\lambda=2^j\lambda_0\)。在 \((a,T)\) 中 \(V>\lambda\) 的每个连通分量 \(J=(s,b_J)\) 上，\(V(s)=\lambda\)。写 \(B_J=J\cap\{2\lambda<V\le4\lambda\}\)，\(\ell_J=|B_J|>0\)，\(Z_J=\int_{B_J}V^2dt\)。沿用已选出的 \(u\in B_J\)，\(I=[s,u]\)，固定环带 \(D=\{d<r<R\}\)。由[原环带检验 (17)](../cylinder-balance-20261226/work.md)，
\[
 C=-\int_I\!\int_D U P\,d\mu dt,\quad
 \mathcal L_D=\int_I\!\int_D(P/r^2+3|\nabla F|^2/4)d\mu dt,\qquad
 C-\mathcal L_D\ge\lambda/8 .                                      \tag{1}
\]
这批分量漏掉的 \(Z_J\) 合计为 \(o(X)\)。以下分量合计只覆盖已选者。原外半径 \(R\) 随报告统一趋零。

取 \(u_*=\sup B_J\)，分别记
\[
 a_J=\lambda^{-1}\int_s^{u_*}\!\int_{r<R}P/r^2\,d\mu dt,\qquad
 q_J=(\lambda\ell_J)^{-1}\int_J Vdt .
\]
在 \(a_J\le A\) 的子族，\(A>0\) 固定，有
\[
 d^2\ge c_A\ell_J,\quad c_A=[4A(1+32A)^{3/2}]^{-1},\qquad
 q_J\ge2,\quad\sum Z_J q_J\le32X.                                  \tag{2}
\]
最后一式由 \(Z_J\le16\lambda^2\ell_J\) 及逐时刻 \(\sum_{J\ni t}\lambda\le2V(t)\) 得到，对全族也成立。未假定 \(a_J\le A\) 覆盖固定正比例 \(X\)。

## 2. 硬柱面的精确收支

用 \((\rho,\zeta)\) 表示源。取 \(\sigma=\eta_J d,\ 0<\eta_J\le\eta(T)\le1/2\)。在每个选定的 \(I\) 上 \(\sigma\) 固定。由[角涡量方程](../opposed-stretch-20261226/joint.md) 和 \(v_\rho+b_\zeta=-v/\rho\)，
\[
  \omega_t+\partial_\rho(v\omega)+\partial_\zeta(b\omega)
    =\partial_\rho(\omega_\rho+\omega/\rho)+\omega_{\zeta\zeta}
                                      +\partial_\zeta(F/\rho).
\]
定义
\[
 \begin{split}
 M_\sigma&=\int_0^\sigma\rho^2\omega\,d\rho,\qquad
 S_\sigma=\int_0^\sigma\rho F\,d\rho,\qquad
 N_\sigma=\int_0^\sigma\rho^2 b\omega\,d\rho,\\
 B_\sigma&=[\rho^2(\omega_\rho-v\omega)-\rho\omega]_{\rho=\sigma},
 \qquad J_\sigma=2\int_0^\sigma\rho v\omega\,d\rho .
 \end{split}
\]
则
\[
 \boxed{\quad (\partial_t-\partial_{\zeta\zeta})M_\sigma
        =B_\sigma+J_\sigma-\partial_\zeta N_\sigma
                               +\partial_\zeta S_\sigma .\quad}      \tag{3}
\]
径向黏性积分产生 \([\rho^2\omega_\rho-\rho\omega]_\sigma\)，轴端由 \(\omega=O(\rho)\) 消失。\(B_\sigma\) 已含矩权改变带来的边界修正。内部项 \(J_\sigma\) 必须保留。另有等价式
\[
 J_\sigma=\partial_\zeta\int_0^\sigma\rho(v^2-b^2)d\rho
                       -2\sigma v(\sigma,\zeta)b(\sigma,\zeta).     \tag{4}
\]
这是把 \(\omega=v_\zeta-b_\rho\) 展开并用 \((\rho v)_\rho=-\rho b_\zeta\) 得到的。改用 (4) 时，末项随即转入边界，不能在两种表示里各收一次。

## 3. 配回原接收的两侧差

用[上轮有符号核 (2)、(6)](../annular-hodge-20261226/kernel.md) 的
\(K_*(r,\tau)=3\tau/[4(r^2+\tau^2)^{5/2}]\)。定义
\[
 D_*(t,\zeta)=\int_d^R\!\int_0^\infty K_*(r,\tau)
       [P(t,r,\zeta-\tau)-P(t,r,\zeta+\tau)]\,d\tau\,rdr.
\]
则矩主项的向内功为 \(C_*=\int_I\int M_\sigma D_*\,d\zeta dt\)。令
\(\psi(w)=\int_w^u e^{(t-w)\partial_{\zeta\zeta}}D_*(t)dt\)，
\(-\psi_w-\psi_{\zeta\zeta}=D_*,\ \psi(u)=0\)。由 (3)
\[
 \boxed{\quad
 C_*=\langle M_\sigma(s),\psi(s)\rangle
       +\int_I\big(\langle B_\sigma+J_\sigma,\psi\rangle
          +\langle N_\sigma,\psi_\zeta\rangle
          -\langle S_\sigma,\psi_\zeta\rangle\big)dw .
 \quad}                                                            \tag{5}
\]
内积按轴向取。固定正则前缀可用轴向截断后放宽，所需迹在离轴的固定柱面由光滑性和平方可积导数保证。式 (5) 对主项精确，尚未把它等同于极内圈的全部功。

## 4. 柱内显式旋流源能承担多少

记 (5) 的最后一项为 \(C_{*,S}\)。有
\[
  \int_I\|S_\sigma\|_{2,\zeta}^2dt
        \le \tfrac14\sigma^4\int_I\!\int_{\rho<\sigma}P/\rho^2\,d\mu dt
        \le\tfrac14\sigma^4 a_J\lambda .
\]
第一步用 Cauchy–Schwarz 和 \(\int_0^\sigma \rho^3d\rho=\sigma^4/4\)。由 \(\|\partial_\tau K_*(r,\cdot)\|_1\le C r^{-4}\) 及一维热收缩，
\[
 \|\psi_\zeta(w)\|_2
   \le C\int_w^u\!\int_d^R r^{-4}\|P(t,r,\cdot)\|_2 r dr dt
   \le C_a d^{-5}\int_w^u\sqrt{V(t)}dt .
\]
最后用 \(P\le2C_\Gamma F/r^2\) 和 \(\int_d^\infty r^{-11}dr=d^{-10}/10\)。因此
\[
 |C_{*,S}|\le C_a\sigma^2\sqrt{a_J\lambda}\,d^{-5}|I|
                      \left(\int_I Vdt\right)^{1/2}
           \le C_A'\lambda\,\eta_J^2 q_J^{3/2}\qquad(a_J\le A).     \tag{6}
\]
用了 \(|I|\le q_J\ell_J\) 和 (2)。当 \(\eta\to0\)，去掉 \(q_J>\eta^{-1}\) 的分量只失去至多 \(32\eta X\) 的权重，剩下的显式项至多 \(C_A'\sqrt\eta\,\lambda\)。

因此若 \(C_*\ge\gamma\lambda\) 且 \(\gamma>0\) 固定，入口、柱面及内部输运三部分合计必须给出至少 \((\gamma-o(1))\lambda\)。这里没有分别断言它们为正。由 [上轮 (6)](../annular-hodge-20261226/kernel.md)，若真实极内圈功 \(C_0\ge\gamma\lambda\) 而 \(C_*<\gamma\lambda/2\)，则
\[
 \int_I\!\int_{\rho<\sigma}\omega^2d\mu dt
             \ge c_{A,\gamma}\frac{\lambda\ell_J}{\eta_J^8 q_J}.     \tag{7}
\]
后两页直接处理完整 \(C_0\)，即使 (7) 的分支存在也不丢掉。
