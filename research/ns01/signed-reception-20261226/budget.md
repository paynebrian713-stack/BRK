# 旧源和真实接收同时按轴向区间配对

2026-12-26 · NS-01 · [摘要](README.md) · [首达分解](crossing.md) · [形变费用](action.md) · [前缀上界](prefix.md)

## 1. 保持原报告与接收

基准 [4ee90690e9f4ce9dd8b9d4646d600ec741eb36cb](https://github.com/paynebrian713-stack/BRK/commit/4ee90690e9f4ce9dd8b9d4646d600ec741eb36cb)。取三维全空间、无外力、黏性一、光滑有限能量轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)。固定 \(0<a<T<T_*<\infty\)，\(T_*\) 为假想首次奇异时刻，取非零旋流分支。用[上次的历史](../axial-cancellation-20261226/history.md) 和[原四次增长 (23)](../meridional-pressure-20261226/axial.md)，
\[
 B=(v,b)=(u^r,u^z),\quad f=u^\theta,\quad F=f^2,\quad
 J=F/r^2,\quad V(t)=\int F^2d\mu,\quad W=F/\sqrt V,\quad d\mu=r\,dr\,dz,
\]
\[
 \mathcal A=\int W^2/r^2d\mu,\quad
 \mathcal D_i=\int|\partial_i W|^2d\mu,\quad
 \mathcal D=\mathcal D_r+\mathcal D_z,\quad S=\log((T_*-a)/(T_*-T)).
\]
写 \(\mathcal S(t,s)\) 为真实漂移下 \(\partial_t+B\cdot\nabla-\Delta_5\) 的无源演化，\(\Delta_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)。实际 \(G=(v_z-b_r)/r\) 的源是 \(\partial_z J\)，\(\mathcal U=\partial_z(-\Delta_5)^{-1}\)，\(\mathcal U G=-v/r\)。必要报告满足
\[
 \int_a^T\left[\int W^2\mathcal U G\,d\mu-\mathcal A-3\mathcal D/4\right]dt
       =\tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S .
\]

令 \(h_j=2^{-j}(T_*-a),\ t_j=T_*-h_j,\ I_j=[t_j,t_{j+1}),\ c_j=t_{j+1}+h_j/8\)。对 \(s\in I_j\)，只在 \(t\ge t_{j+2}\) 称为旧源。沿用
\[
 e_j=\int_{I_j}\int(J+|f_z|^2)d\mu ds,\quad
 d_j=\int_{t_j}^{c_j}\int (|\nabla v|+|\nabla b|+|v|/r)^2d\mu du,\quad
 b_j=\sqrt{h_j}+d_j,\quad \ell_j=C_\varphi e_j/\delta .
\]
\(\varphi\) 是上次的非负轴向光滑平均核，积分为一，\(C_\varphi=\max(1,\|\varphi'\|_1)\)，\(\delta=\delta_*/4\)，常数见[轴向稿 (29)–(31)](../meridional-pressure-20261226/axial.md)。记 \(L_\ell=\partial_z(1-\varphi_\ell*_z)\)。尺度使用整段数据，是事后检验。

## 2. 重新分配旧输入，防止重复支付

令 \(\lambda>0\) 充分小且固定。在 \(s\in I_j\) 取
\[
 L_j=\lambda/(b_j e_j),\qquad
 F_H=\mathbf1_{\{b_j V(s)>\lambda\}}(F-L_j)_+,\qquad F_L=F-F_H .
\]
零耗散段不产生源。用下标 \(i,o\) 表示对半径 \(r<\ell_j,\ r\ge\ell_j\) 截取。新的旧源正部截断只在[上次两道门槛 (20)](../axial-cancellation-20261226/selection.md) 内有值。它把超过阈值的部分保留，避免硬切 \(F\mathbf1_{F>L_j}\) 形成跳跃。重从原式拆分
\[
 \partial_z J=
    \underbrace{\partial_z (F_H/r^2)_i}_{\text{本次保留}}
   +\underbrace{L_{\ell_j}(F_L/r^2)_i}_{\text{小输入}}
   +\underbrace{\partial_z[J_o+\varphi_{\ell_j}*_z(F_L/r^2)_i]}_{\text{外部与平均}} .
                                                                    \tag{1}
\]
对新的旧源不再减去一次平均。相应地，最右项只对 \(F_L\) 取内侧平均。对近期仍用原来的 \(L_{\ell_j}J_i\) 和 \(\partial_z[J_o+\varphi_{\ell_j}*_z J_i]\)。任何一段在同一接收时刻只用其中一种拆分。

最右项与近期的对应项各自在本段的时空一范数均至多为 \(\delta\)，因为 \(0\le F_L\le F\)。对给定 \(t\in I_n\)，当段和上一段用[轴向稿 (26)–(28)](../meridional-pressure-20261226/axial.md) 的 \(12\delta\mathcal D(t)\)，其余各段合计用 \(2C_H\delta/(T_*-t)\)。初始场仍为 \(O_a(1)\)。分区虽依接收段改变，这两个费用没有重叠。

对 (1) 的中项需重复核对[上次 (19)–(22)](../axial-cancellation-20261226/selection.md)。把其中的 \(F\) 换为 \(F_L\)，这通过出生权 \(F_L/F\) 实现，在零点取零。参考解、漂移和接收均固定。整场条件未过时仍有 \(V\le\lambda/b_j\)。通过时用 \(F_L^2\le L_j F\)，令 \(h=h_j\)，得
\[
 \int_{\rho\le\sqrt h} F_L^2d\mu ds\le h\lambda/b_j,\quad
 \int_{\rho>\sqrt h} F_L^2/\rho^4d\mu ds\le\lambda/(hb_j),\quad
 \int F_L^2/\rho^2d\mu ds\le\lambda/b_j
\]
（此处只积通过整场条件的时刻）。上次 (19) 的证明对加权输入用其实际平方范数即可，误差项也用 \(\int (F_L/\rho)K_jd\mu ds\)。所以两类时刻合计仍至多花 \(C\sqrt\lambda(S+\sqrt{S\int_a^T\mathcal A dt})\)。预先缩小 \(\lambda\) 即可在 \(S\) 和 \(\int\mathcal A\) 各花 \(1/64\)。这是从原预算重新核算的一个版本，不能与上次的费用相加。

对 \(t\in I_{n(t)}\)，记近期反差的实际有符号功为
\[
 \mathcal R_T=\int_a^T\!\int W^2(t)\,
    \mathcal U\left(\sum_{\substack{j=n(t)-1,n(t)\\j\ge0}}
      \int_{I_j\cap[a,t]}\!\mathcal S(t,s)L_{\ell_j}
               \big(\mathbf1_{\{r<\ell_j\}}J(s)\big)ds\right)d\mu\,dt .
\]
令 \(P_H(T)\) 为 (1) 第一项经同一真实漂移、反演、原 \(W^2\) 读取的全部旧功。沿原必要增长的同一列终点 \(T\uparrow T_*\) 仍得
\[
 \boxed{\qquad
 \mathcal R_T+P_H(T)-\int_a^T(63\mathcal A/64+9\mathcal D/16)dt
        \ge(5/64-o(1))S .
 \qquad}                                                         \tag{2}
\]

## 3. 一个有效的区间对

出生测度在 \(I_j,\ \rho<\ell_j,\ b_j V(s)>\lambda,\ k>L_j\) 上取 \(F(s,\rho,\cdot)>k\) 的所有连通区间 \(I=(z_L,z_R)\)，对区间用计数测度，
\[
                 d\beta_j=ds\,\frac{d\rho}{\rho}\,dk\,\#(dI),
                 \qquad M_j=\int d\beta_j .
\]
每个区间产生物理测度下的一对点源 \(\delta_{(\rho,z_L)}-\delta_{(\rho,z_R)}\)。由层析和一维 coarea，
\(M_j=\tfrac12\int_{\rm gates}|\partial_z J|d\mu ds\)，其中包含两道门槛和半径条件。每个正规段有限，不预设全前缀统一有界。

在每个接收时刻 \(t\)，取 \(W(t,r,\cdot)>q\) 的轴向区间 \(J'=(y_L,y_R)\)，用
\[
 d\gamma_t=2q\,r\,dr\,dq\,\#(dJ'),\qquad
 \int d\gamma_t=\int W|W_z|d\mu\le\sqrt{\mathcal D_z},\qquad
 \int r^{-1}d\gamma_t\le\sqrt{\mathcal A\mathcal D_z}.              \tag{3}
\]
积分 \(W^2\partial_z\Phi\) 后得到 \(\Phi(r,y_R)-\Phi(r,y_L)\)。这两个端点来自真实同一连通区间，不能独立选择。对几乎每个正层高，端点有定义，区间有界，可按包含的首个有理数枚举。端点符号与出生端相反。

记 \(\mathfrak p\) 为这一对点源在这对端点的读数。则
\[
 P_H(T)=\sum_{j:t_{j+2}<T}\int_{t_{j+2}}^T
                   \int d\gamma_t\int d\beta_j\,\mathfrak p\,dt . \tag{4}
\]
这是原输入和原接收的积分重排。正时间间隔及[首达稿中的核界](crossing.md) 保证每个有限前缀绝对可积。对点源按测度归一化，故 \(d\beta_j\) 中已有全部半径权。
